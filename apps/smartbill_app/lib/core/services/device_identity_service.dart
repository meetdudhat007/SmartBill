import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/config/app_config.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/database/database_provider.dart';
import 'package:uuid/uuid.dart';

class DeviceIdentity {
  const DeviceIdentity({
    required this.deviceUuid,
    required this.deviceName,
    required this.platform,
    required this.appVersion,
  });

  final String deviceUuid;
  final String deviceName;
  final String platform;
  final String appVersion;

  Map<String, dynamic> toApiJson() {
    return {
      'device_uuid': deviceUuid,
      'device_name': deviceName,
      'platform': platform,
      'app_version': appVersion,
    };
  }
}

class DeviceIdentityService {
  DeviceIdentityService(this._database, this._config);

  final AppDatabase _database;
  final AppConfig _config;
  static const Uuid _uuid = Uuid();

  Future<DeviceIdentity> getOrCreateIdentity() async {
    final existing = await _database.getDeviceInfo();
    final now = DateTime.now().toUtc();
    if (existing != null) {
      await _database.saveDeviceInfo(
        LocalDeviceInfosCompanion(
          id: Value(existing.id),
          deviceUuid: Value(existing.deviceUuid),
          deviceName: Value(existing.deviceName),
          platform: Value(existing.platform),
          appVersion: Value(_config.appVersion),
          createdAt: Value(existing.createdAt),
          lastSeenAt: Value(now),
        ),
      );
      return DeviceIdentity(
        deviceUuid: existing.deviceUuid,
        deviceName: existing.deviceName,
        platform: existing.platform,
        appVersion: _config.appVersion,
      );
    }

    final deviceUuid = _uuid.v4();
    final platform = _detectPlatform();
    final deviceName = _detectDeviceName(platform);

    await _database.saveDeviceInfo(
      LocalDeviceInfosCompanion.insert(
        id: deviceUuid,
        deviceUuid: deviceUuid,
        deviceName: deviceName,
        platform: platform,
        appVersion: _config.appVersion,
        createdAt: now,
        lastSeenAt: now,
      ),
    );

    return DeviceIdentity(
      deviceUuid: deviceUuid,
      deviceName: deviceName,
      platform: platform,
      appVersion: _config.appVersion,
    );
  }

  static String _detectPlatform() {
    if (Platform.isAndroid) return 'android';
    if (Platform.isWindows) return 'windows';
    return 'other';
  }

  static String _detectDeviceName(String platform) {
    try {
      final host = Platform.localHostname.trim();
      if (host.isNotEmpty) {
        return '$host ($platform)';
      }
    } catch (_) {
      // Fallback safely when hostname is unavailable on sandboxed platforms.
    }
    return 'SmartBill $platform device';
  }
}

final deviceIdentityServiceProvider = Provider<DeviceIdentityService>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final config = ref.watch(appConfigProvider);
  return DeviceIdentityService(db, config);
});
