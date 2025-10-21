import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'hello_platform_method_channel.dart';

abstract class HelloPlatformPlatform extends PlatformInterface {
  /// Constructs a HelloPlatformPlatform.
  HelloPlatformPlatform() : super(token: _token);

  static final Object _token = Object();

  static HelloPlatformPlatform _instance = MethodChannelHelloPlatform();

  /// The default instance of [HelloPlatformPlatform] to use.
  ///
  /// Defaults to [MethodChannelHelloPlatform].
  static HelloPlatformPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [HelloPlatformPlatform] when
  /// they register themselves.
  static set instance(HelloPlatformPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
