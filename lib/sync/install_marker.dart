import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart' as plugin;
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

/// Something that tells this installation apart from a copy of it on another
/// phone.
///
/// Setting up a new phone from the old one carries the database over, node id
/// and private key included, so the database alone cannot tell the two
/// apart. The marker is the one thing that stays behind.
abstract class InstallMarker {
  /// The marker of this installation, or null where the platform cannot say,
  /// in which case nothing is concluded from it.
  Future<String?> read();
}

class PlatformInstallMarker implements InstallMarker {
  const PlatformInstallMarker();

  /// Kept out of Android's device transfer by `data_extraction_rules.xml`,
  /// which carries everything else in the same directory over.
  static const androidFileName = 'install-id';

  @override
  Future<String?> read() async {
    try {
      return switch (defaultTargetPlatform) {
        TargetPlatform.android => await _androidFile(),
        // iOS copies every file to a new phone, the ones excluded from
        // backup too; the vendor identifier is the device's own.
        TargetPlatform.iOS =>
          (await plugin.DeviceInfoPlugin().iosInfo).identifierForVendor,
        _ => null,
      };
    } on Object {
      return null;
    }
  }

  Future<String> _androidFile() async {
    final dir = await getApplicationSupportDirectory();
    final file = File(p.join(dir.path, androidFileName));
    if (await file.exists()) {
      final stored = (await file.readAsString()).trim();
      if (stored.isNotEmpty) return stored;
    }
    final created = const Uuid().v4();
    await file.writeAsString(created, flush: true);
    return created;
  }
}
