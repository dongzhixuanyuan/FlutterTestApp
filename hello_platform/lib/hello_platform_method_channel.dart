import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'hello_platform_platform_interface.dart';

/// An implementation of [HelloPlatformPlatform] that uses method channels.
class MethodChannelHelloPlatform extends HelloPlatformPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('hello_platform');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
