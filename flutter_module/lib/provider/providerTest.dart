import 'package:flutter/foundation.dart';

class CounterModel extends ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }
}

class UserModel with ChangeNotifier {
  String _name = "初始值";

  String get name => _name;

  void changeName(String newName) {
    _name = newName;
    notifyListeners();
  }
}