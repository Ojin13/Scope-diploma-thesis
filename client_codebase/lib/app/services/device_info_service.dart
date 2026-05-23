import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';

// Device and app metadata for bug reports.
@lazySingleton
class DeviceInfoService {
  final _deviceInfoPlugin = DeviceInfoPlugin();

  Future<DeviceMetadata> getDeviceMetadata() async {
    final packageInfo = await PackageInfo.fromPlatform();

    String osVersion;
    String deviceModel;

    if (Platform.isIOS) {
      final iosInfo = await _deviceInfoPlugin.iosInfo;
      osVersion = iosInfo.systemVersion;
      deviceModel = iosInfo.utsname.machine;
    } else if (Platform.isAndroid) {
      final androidInfo = await _deviceInfoPlugin.androidInfo;
      osVersion = 'Android ${androidInfo.version.release}';
      deviceModel = '${androidInfo.manufacturer} ${androidInfo.model}';
    } else {
      osVersion = Platform.operatingSystemVersion;
      deviceModel = 'Unknown';
    }

    return DeviceMetadata(
      appVersion: '${packageInfo.version}+${packageInfo.buildNumber}',
      platform: Platform.operatingSystem,
      osVersion: osVersion,
      deviceModel: deviceModel,
    );
  }
}

class DeviceMetadata {
  DeviceMetadata({
    required this.appVersion,
    required this.deviceModel,
    required this.osVersion,
    required this.platform,
  });

  final String appVersion;
  final String platform;
  final String osVersion;
  final String deviceModel;
}
