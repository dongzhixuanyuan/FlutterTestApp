import 'package:flutter/material.dart';

class ScaleAnimationExample extends StatefulWidget {
  const ScaleAnimationExample({super.key});

  @override
  State<StatefulWidget> createState() {
    // return _ScaleAnimationExampleState();
    // return AnimationBuilderState();
    // return _ImplicitAnimationExampleState();
    return _AnimatedContainerDemoState();
  }
}

class _ScaleAnimationExampleState extends State<ScaleAnimationExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _animation = Tween<double>(begin: 0.5, end: 1.0).animate(_controller);

    _animation.addListener(() {
      setState(() {});
    });

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("动画效果展示")),
      body: Center(
        child: Transform.scale(
          scale: _animation.value,
          child: Container(
            width: 100,
            height: 100,
            color: Colors.blue,
          ),
        ),
      ),
    );
  }
}

class AnimationBuilderState extends State<ScaleAnimationExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _animation = Tween<double>(begin: 0.5, end: 1.0).animate(_controller);

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Animation Builder Solution"),
      ),
      body: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Transform.scale(
            scale: _animation.value,
            child: child,
          );
        },
        child: Center(
          child: Container(
            width: 100,
            height: 100,
            color: Colors.blue,
          ),
        ),
      ),
    );
  }
}

class _ImplicitAnimationExampleState extends State<ScaleAnimationExample> {
    bool _visible = true;

    @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: const Text('ImplicitAnimation'),
        ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedOpacity(
              opacity: _visible ? 1.0 : 0.0,
              duration: const Duration(seconds: 1),
              child: Container(
                width: 100,
                height: 100,
                color: Colors.green,
              ),
            ),
            ElevatedButton(
                onPressed: () {
                    setState(() {
                      _visible = !_visible;
                    });
                }, 
                child: const Text('toggle'))
        
          ],
        ),
      ),
    );
  }
}

class _AnimatedContainerDemoState extends State<ScaleAnimationExample>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = true;
  late AnimationController _rotationController;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * 3.14159, // 360度
    ).animate(CurvedAnimation(
      parent: _rotationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedContainer 示例')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
            if (_isExpanded) {
              _rotationController.reverse();
            } else {
              _rotationController.forward();
            }
          },
          child: AnimatedOpacity(
            opacity: _isExpanded ? 1.0 : 0.2,
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
            child: AnimatedBuilder(
              animation: _rotationAnimation,
              builder: (context, child) {
                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..rotateX(_rotationAnimation.value)  // X轴旋转
                    ..rotateY(_rotationAnimation.value), // Y轴旋转
                  child: AnimatedContainer(
                    width: _isExpanded ? 200 : 100,
                    height: _isExpanded ? 200 : 100,
                    decoration: BoxDecoration(
                      color: _isExpanded ? Colors.blue : Colors.red,
                      borderRadius: BorderRadius.circular(_isExpanded ? 30 : 10),
                    ),
                    duration: const Duration(seconds: 1),
                    curve: Curves.easeInOut, // 可选：添加缓动效果
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
