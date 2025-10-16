import 'package:flutter/material.dart';
import 'package:event_bus/event_bus.dart';
import 'dart:async';

class UserLoginEvent {
  final String username;
  final DateTime loginTime;

  UserLoginEvent(this.username, this.loginTime);
}

class UserLogoutEvent {
  final String username;
  final DateTime logoutTime;

  UserLogoutEvent(this.username, this.logoutTime);
}

class EventBusWrapper {
  EventBusWrapper._internalConstructor();
  static final _instance = EventBusWrapper._internalConstructor();
  factory EventBusWrapper() => _instance;
  final _eventBus = EventBus();

  static EventBus get instance => _instance._eventBus;
}


class EventBusTestPage extends StatefulWidget {
  const EventBusTestPage({super.key});

  @override
  State<EventBusTestPage> createState() => _EventBusTestPageState();
}

class _EventBusTestPageState extends State<EventBusTestPage> {

  late StreamSubscription _loginSubscription;
  late StreamSubscription _logoutSubscription;

  String _status = "未登录";

  @override
  void initState() {
    super.initState();

    // 监听登录事件
    _loginSubscription = EventBusWrapper.instance.on<UserLoginEvent>().listen((event) {
      setState(() {
        _status = "用户 ${event.username} 于 ${event.loginTime} 登录";
      });
    });

    // 监听登出事件
    _logoutSubscription = EventBusWrapper.instance.on<UserLogoutEvent>().listen((event) {
      setState(() {
        _status = "用户 ${event.username} 于 ${event.logoutTime} 登出";
      });
    });
  }

  @override
  void dispose() {
    _loginSubscription.cancel();
    _logoutSubscription.cancel();
    super.dispose();
  }

  void _simulateLogin() {
    final event = UserLoginEvent("test_user", DateTime.now());
    EventBusWrapper.instance.fire(event);
  }

  void _simulateLogout() {
    final event = UserLogoutEvent("test_user", DateTime.now());
    EventBusWrapper.instance.fire(event);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("EventBus 测试")),
      body: Expanded(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(_status, style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _simulateLogin,
                  child: const Text("模拟登录"),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _simulateLogout,
                  child: const Text("模拟登出"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
