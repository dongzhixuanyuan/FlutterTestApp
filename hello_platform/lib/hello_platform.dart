
import 'hello_platform_platform_interface.dart';

class HelloPlatform {
 static Future<String?> getPlatformVersion() async {
    return HelloPlatformPlatform.instance.getPlatformVersion();
  }
}
