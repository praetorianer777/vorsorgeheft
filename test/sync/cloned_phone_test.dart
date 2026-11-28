import 'package:flutter_test/flutter_test.dart';
import 'package:vorsorgeheft/data/database.dart';
import 'package:vorsorgeheft/data/database_provider.dart';
import 'package:vorsorgeheft/domain/person.dart';
import 'package:vorsorgeheft/sync/overwrite_notice.dart';
import 'package:vorsorgeheft/sync/replicated_store.dart';
import 'package:vorsorgeheft/sync/sync_protocol.dart';
import 'package:vorsorgeheft/sync/sync_transport.dart';

import '../support/sync_devices.dart';

/// A phone set up from another one by device transfer starts with a copy of
/// its database, node id and private key included (#175).
void main() {
  final anna = Person(
    id: 'anna',
    name: 'Anna',
    dateOfBirth: DateTime.utc(2026, 1, 15),
  );

  group('opening a database', () {
    late AppDatabase db;

    setUp(() => db = openInMemoryDatabase());
    tearDown(() => db.close());

    Future<void> seedSyncState() async {
      await db.putPrivateKey(List.filled(32, 7));
      await db.putDeviceName("Mum's phone");
      await db.savePeer(
        Peer(nodeId: 'dad', deviceName: 'Dad', sharedKey: List.filled(32, 1)),
      );
    }

    test('keeps the identity while the install marker matches', () async {
      final first = await ReplicatedStore.open(db, installMarker: 'pixel');
      await seedSyncState();

      final again = await ReplicatedStore.open(db, installMarker: 'pixel');

      expect(again.nodeId, first.nodeId);
      expect(await db.privateKey(), isNotNull);
      expect(await db.allPeers(), hasLength(1));
    });

    test('keeps the identity of a database from before the marker', () async {
      final first = await ReplicatedStore.open(db);
      await seedSyncState();

      final upgraded = await ReplicatedStore.open(db, installMarker: 'pixel');

      expect(upgraded.nodeId, first.nodeId);
      expect(await db.allPeers(), hasLength(1));
      expect(
        await db.settingValue(ReplicatedStore.installMarkerSettingKey),
        'pixel',
      );
    });

    test('takes a new identity on another installation', () async {
      final original = await ReplicatedStore.open(db, installMarker: 'old');
      await original.savePerson(anna);
      await seedSyncState();
      await db.putSetting(
        ReplicatedStore.noticesSettingKey,
        OverwriteNotice.encodeList(const []),
      );

      final copy = await ReplicatedStore.open(db, installMarker: 'new');

      expect(copy.nodeId, isNot(original.nodeId));
      expect(
        await db.settingValue(ReplicatedStore.nodeIdSettingKey),
        copy.nodeId,
      );
      expect(await db.privateKey(), isNull);
      expect(await db.deviceName(), isNull);
      expect(await db.allPeers(), isEmpty);
      expect(await db.settingValue(ReplicatedStore.noticesSettingKey), isNull);
      expect((await db.allPersons()).single.name, 'Anna');

      final reopened = await ReplicatedStore.open(db, installMarker: 'new');
      expect(reopened.nodeId, copy.nodeId);
    });

    test('concludes nothing when the platform has no marker', () async {
      final first = await ReplicatedStore.open(db, installMarker: 'pixel');
      await seedSyncState();

      final again = await ReplicatedStore.open(db);

      expect(again.nodeId, first.nodeId);
      expect(await db.allPeers(), hasLength(1));
    });
  });

  group('a copy that went unnoticed', () {
    late LoopbackNetwork network;
    late Device original;
    late Device dad;
    late AppDatabase copyDb;
    late SyncEngine copy;

    setUp(() async {
      network = LoopbackNetwork();
      original = await Device.open('mum', network);
      dad = await Device.open('dad', network);
      await pair(original, dad);
      await dad.engine.syncWith('mum');

      // Not listening yet: on the loopback wire, two devices with one node id
      // would take each other's place.
      copyDb = openInMemoryDatabase();
      DateTime clock() => DateTime.utc(2026, 9, 20);
      copy = SyncEngine(
        store: await ReplicatedStore.open(copyDb, nodeId: 'mum', clock: clock),
        registry: copyDb,
        transport: LoopbackTransport(network),
        clock: clock,
      );
    });
    tearDown(() async {
      await copy.stop();
      await copyDb.close();
      await original.close();
      await dad.close();
    });

    test('scanning the original is told apart from a bad code', () async {
      final code = (await original.engine.pairingPayload()).encode();
      expect(
        () => copy.pairWith(code),
        throwsA(isA<OwnPairingCodeException>()),
      );
    });

    test(
      'pairs with the original once it has an identity of its own',
      () async {
        await copy.renewIdentity();
        await copy.start();
        expect(copy.nodeId, isNot('mum'));

        await copy.pairWith((await original.engine.pairingPayload()).encode());
        await original.store.savePerson(anna);
        await copy.syncWith('mum');

        expect((await copyDb.allPersons()).single.name, 'Anna');
        expect(await original.db.peer(copy.nodeId), isNotNull);
        expect(await original.db.peer('dad'), isNotNull);
      },
    );
  });

  test('renewing a listening phone listens under the new id', () async {
    final network = LoopbackNetwork();
    final phone = await Device.open('phone', network);
    addTearDown(phone.close);
    await phone.engine.pairingPayload();

    await phone.engine.renewIdentity();

    expect(network.isListening('phone'), isFalse);
    expect(network.isListening(phone.engine.nodeId), isTrue);
    expect(phone.engine.acceptsPairing, isFalse);
  });
}
