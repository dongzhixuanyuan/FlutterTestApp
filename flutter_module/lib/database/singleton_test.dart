import 'package:flutter_module/database/database.dart';

/// 测试单例模式是否正常工作
void testSingletonPattern() {
  print('=== 测试 AppDatabase 单例模式 ===');
  
  // 创建第一个实例
  final database1 = AppDatabase();
  print('创建第一个实例: ${database1.hashCode}');
  
  // 创建第二个实例
  final database2 = AppDatabase();
  print('创建第二个实例: ${database2.hashCode}');
  
  // 验证两个实例是否相同
  if (database1 == database2) {
    print('✅ 单例模式测试通过：两个实例是同一个对象');
  } else {
    print('❌ 单例模式测试失败：两个实例不是同一个对象');
  }
  
  // 验证哈希码是否相同
  if (database1.hashCode == database2.hashCode) {
    print('✅ 哈希码验证通过：两个实例的哈希码相同');
  } else {
    print('❌ 哈希码验证失败：两个实例的哈希码不同');
  }
  
  print('=== 测试完成 ===');
}
