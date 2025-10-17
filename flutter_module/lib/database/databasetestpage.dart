

import 'package:flutter/material.dart';
import 'package:flutter_module/database/database.dart';

class DatabaseTestPage extends StatefulWidget {
  const DatabaseTestPage({super.key});

  @override
  State<DatabaseTestPage> createState() => _DatabaseTestPageState();
}

class _DatabaseTestPageState extends State<DatabaseTestPage> {
  AppDatabase? _database;
  List<TodoItem> items = [];
  bool _isDatabaseInitialized = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeDatabase();
  }

  Future<void> _initializeDatabase() async {
    try {
      _database = AppDatabase();
      // 测试数据库连接是否正常
      await _database!.select(_database!.todoItems).get();
      setState(() {
        _isDatabaseInitialized = true;
        _errorMessage = null;
      });
    } catch (e) {
      setState(() {
        _errorMessage = '数据库初始化失败: $e';
        _isDatabaseInitialized = false;
      });
      print('数据库初始化错误: $e');
    }
  }


  @override
  Widget build(BuildContext context) {
    // 如果数据库初始化失败，显示错误信息
    if (_errorMessage != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("DatabaseTestPage"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 64),
              SizedBox(height: 16),
              Text(
                '数据库初始化错误',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.red),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: _initializeDatabase,
                child: const Text("重试初始化"),
              ),
            ],
          ),
        ),
      );
    }

    // 如果数据库正在初始化，显示加载状态
    if (!_isDatabaseInitialized) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("DatabaseTestPage"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('正在初始化数据库...'),
            ],
          ),
        ),
      );
    }

    // 数据库初始化成功，显示正常界面
    return Scaffold(
      appBar: AppBar(
        title: const Text("DatabaseTestPage"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [ 
            ElevatedButton(
              onPressed: () async {
                await _database!.into(_database!.todoItems).insert(TodoItemsCompanion.insert(
                  title: 'todo: finish drft setup', 
                  content: 'We can now write queries and define our own tables!'));
              },
              child: const Text("添加数据")),
            ElevatedButton(
              onPressed: () async {
                final allItems = await _database!.select(_database!.todoItems).get();
                setState(() {
                  items = allItems;
                });
              },
              child: const Text("查询数据")),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ListTile(
                    title: Text(item.title),
                    subtitle: Text(item.content),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
