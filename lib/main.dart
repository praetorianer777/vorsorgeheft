import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/providers.dart';
import 'data/database_provider.dart';
import 'sync/install_marker.dart';
import 'sync/replicated_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = await openAppDatabase();
  final store = await ReplicatedStore.open(
    database,
    installMarker: await const PlatformInstallMarker().read(),
  );
  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(database),
        storeProvider.overrideWithValue(store),
      ],
      child: const VorsorgeheftApp(),
    ),
  );
}
