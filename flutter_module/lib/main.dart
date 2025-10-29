import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_module/database/databasetestpage.dart';
import 'package:flutter_module/provider/providerTest.dart';
import 'package:flutter_module/animation/animation_demo_page.dart';
import 'package:provider/provider.dart';
import 'renderCustomBox.dart';

import 'network/ApiClient.dart';
import 'notification/EventBus.dart';
import 'package:hello_platform/hello_platform.dart';
import 'dart:developer' as developer;

// void main() => runApp(const MyApp());
void main() => runApp(const MyGenerateRouterApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // Try running your application with "flutter run". You'll see the
        // application has a blue toolbar. Then, without quitting the app, try
        // changing the primarySwatch below to Colors.green and then invoke
        // "hot reload" (press "r" in the console where you ran "flutter run",
        // or press Run > Flutter Hot Reload in a Flutter IDE). Notice that the
        // counter didn't reset back to zero; the application is not restarted.
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) =>
            const MyHomePage(title: 'Flutter Demo Home Page TEst'),
        '/second': (context) => const SecondPage(),
      },
    );
  }
}

class MyGenerateRouterApp extends StatelessWidget {
  const MyGenerateRouterApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // Try running your application with "flutter run". You'll see the
        // application has a blue toolbar. Then, without quitting the app, try
        // changing the primarySwatch below to Colors.green and then invoke
        // "hot reload" (press "r" in the console where you ran "flutter run",
        // or press Run > Flutter Hot Reload in a Flutter IDE). Notice that the
        // counter didn't reset back to zero; the application is not restarted.
        primarySwatch: Colors.blue,
      ),
      onGenerateRoute: (RouteSettings settings) {
        if (settings.name == '/second') {
          final args = settings.arguments as Map?;
          return PageRouteBuilder(
            pageBuilder: (constext, animation, secondaryAnimation) {
              return MultiProvider(providers: [
                ChangeNotifierProvider(create: (context) => UserModel()),
                ChangeNotifierProvider(create: (context) => CounterModel()),
              ], child: const SecondPage());
            },
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                  opacity:
                      CurvedAnimation(parent: animation, curve: Curves.easeIn),
                  child: child);
            },
            transitionDuration: const Duration(milliseconds: 350),
            settings: RouteSettings(
              arguments: args,
            ),
          );
        } else if (settings.name == '/eventBus') {
          return MaterialPageRoute(
            builder: (_) => const EventBusTestPage(),
            settings: settings,
          );
        // } else if (settings.name == '/database') {
        //   return MaterialPageRoute(
        //     builder: (_) => const DatabaseTestPage(),
        //     settings: settings,
        //   );
        } else if (settings.name == "/animation") {
          return MaterialPageRoute(
              builder: (_) => const ScaleAnimationExample(),
              settings: settings);
        }
        // assert(false, 'Need to implement ${settings.name}');
        return MaterialPageRoute(
          builder: (_) => const MyHomePage(title: 'Flutter Demo Home Page'),
        );
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  late MethodChannel methodChannel =
      const MethodChannel("com.flutter_to_native");
  late BasicMessageChannel<String> basicMessageChannel =
      const BasicMessageChannel<String>(
          "com.flutter_to_native_basic", StringCodec());
  String _platformVersion = "Unknown";

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  void initState() {
    super.initState();
    methodChannel.setMethodCallHandler((call) async {
      if (call.method == "setCounter") {
        int counter = call.arguments["counter"];
        setState(() {
          _counter = counter;
        });
      }
    });
    basicMessageChannel.setMessageHandler((message) async {
      if (message != null) {
        print("receive message from native : $message");
        return "hello from flutter";
      }
      return "hello from flutter";
    });

    HelloPlatform.getPlatformVersion().then((version) {
      setState(() {
        _platformVersion = version ?? "Unknown";
      });
    });
  }

  Future<String?> sendStringMessage(String message) async {
    try {
      final String? reply = await basicMessageChannel.send(message);
      print("原生响应： $reply");
      return reply;
    } on PlatformException catch (e) {
      print("send message error : $e");
      return "error";
    }
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Invoke "debug painting" (press "p" in the console, choose the
          // "Toggle Debug Paint" action from the Flutter Inspector in Android
          // Studio, or the "Toggle Debug Paint" command in Visual Studio Code)
          // to see the wireframe for each widget.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the 我们 this so world many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            // CustomBox 使用示例
            const SizedBox(height: 20),
            const Text(
              'CustomBox 示例:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),

            // 基本用法 - 默认蓝色盒子
            const CustomBox(
              width: 100,
              height: 50,
            ),
            const SizedBox(height: 10),

            // 自定义颜色
            const CustomBox(
              color: Colors.yellow,
              width: 120,
              height: 70,
            ),
            const SizedBox(height: 10),

            // 绿色盒子
            const CustomBox(
              color: Colors.black,
              width: 200,
              height: 60,
            ),
            const SizedBox(height: 10),

            // 自适应大小的盒子
            const SizedBox(
              width: 150,
              height: 30,
              child: CustomBox(
                color: Colors.orange,
              ),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: () {
                  methodChannel.invokeMethod(
                      "setNativeCount", {"count": "0"}).then((value) {
                    print("invoke success");
                    if (value != null && value is Map) {
                      (value).forEach((key, value) {
                        print("key = $key , value = $value");
                      });
                    }
                  }, onError: (e) => print("invoke error $e"));
                },
                child: const Text("click me")),
            ElevatedButton(
                onPressed: () {
                  sendStringMessage("hello from flutter");
                },
                child: const Text("send message to native")),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/second',
                      arguments: {"from": "Init Home holidy"});
                },
                child: const Text("go to second page")),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/eventBus');
                },
                child: const Text("go to EventBus test page")),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/database');
                },
                child: const Text("go to Database test page")),
            Text("Platform Version: $_platformVersion"),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/animation");
                },
                child: const Text('跳转到动画页面'))
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    String value = "no data";

    if (args != null && args.containsKey("from")) {
      // ignore: prefer_typing_uninitialized_variables
      value = args["from"];
    }

    final count = context.watch<CounterModel>().count;
    final name = context.watch<UserModel>().name;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Second Page"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text("This is second page,comfrom $value"),
          ),
          Text("count = $count"),
          ElevatedButton(
              onPressed: () {
                context.read<CounterModel>().increment();
              },
              child: const Text("increment")),
          Text("user name = $name"),
          ElevatedButton(
              onPressed: () {
                context.read<UserModel>().changeName("张三");
              },
              child: const Text("modify user name")),
          ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("close current page")),
          ElevatedButton(
              onPressed: () {
                // 网络请求测试
                final userRepository = UserRepository();
                userRepository.fetchUsers().then((users) {
                  print(users);
                }).catchError((error) {
                  print("Error fetching users: $error");
                });
              },
              child: const Text("请求网络")),
        ],
      ),
    );
  }

}
