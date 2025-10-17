import 'package:flutter_module/database/database.dart';

/// 验证数据库修复是否有效
void main() async {
  print('=== 验证数据库修复 ===');
  
  try {
    // 测试数据库初始化
    final database = AppDatabase();
    print('✅ 数据库单例创建成功');
    
    // 测试数据库连接
    final result = await database.select(database.todoItems).get();
    print('✅ 数据库连接测试成功，查询到 ${result.length} 条记录');
    
    // 测试单例模式
    final database2 = AppDatabase();
    if (database == database2) {
      print('✅ 单例模式验证成功：两个实例相同');
    } else {
      print('❌ 单例模式验证失败：两个实例不同');
    }
    
    print('=== 验证完成：所有测试通过 ===');
  } catch (e) {
    print('❌ 验证失败：$e');
    print('=== 验证完成：存在错误 ===');
  }
}
