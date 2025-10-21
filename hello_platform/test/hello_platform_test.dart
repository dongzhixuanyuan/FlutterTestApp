import 'package:flutter_test/flutter_test.dart';
import 'package:hello_platform/hello_platform.dart';
import 'package:hello_platform/hello_platform_platform_interface.dart';
import 'package:hello_platform/hello_platform_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockHelloPlatformPlatform
    with MockPlatformInterfaceMixin
    implements HelloPlatformPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final HelloPlatformPlatform initialPlatform = HelloPlatformPlatform.instance;

  test('$MethodChannelHelloPlatform is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelHelloPlatform>());
  });

  test('getPlatformVersion', () async {
    HelloPlatform helloPlatformPlugin = HelloPlatform();
    MockHelloPlatformPlatform fakePlatform = MockHelloPlatformPlatform();
    HelloPlatformPlatform.instance = fakePlatform;

    expect(await helloPlatformPlugin.getPlatformVersion(), '42');
  });
}
