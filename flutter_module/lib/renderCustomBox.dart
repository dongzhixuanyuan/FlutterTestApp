
import 'package:flutter/material.dart';

/// 自定义渲染盒子组件
class CustomBox extends LeafRenderObjectWidget {
  final Color color;
  final double? width;
  final double? height;

  const CustomBox({
    super.key,
    this.color = Colors.blue,
    this.width,
    this.height,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderCustomBox(
      color: color,
      width: width,
      height: height,
    );
  }

  @override
  void updateRenderObject(BuildContext context, RenderCustomBox renderObject) {
    renderObject
      ..color = color
      ..width = width
      ..height = height;
  }
}

/// 自定义渲染对象
class RenderCustomBox extends RenderBox {
  Color _color;
  double? _width;
  double? _height;

  RenderCustomBox({
    Color color = Colors.blue,
    double? width,
    double? height,
  })  : _color = color,
        _width = width,
        _height = height;

  Color get color => _color;
  set color(Color value) {
    if (_color != value) {
      _color = value;
      markNeedsPaint();
    }
  }

  double? get width => _width;
  set width(double? value) {
    if (_width != value) {
      _width = value;
      markNeedsLayout();
    }
  }

  double? get height => _height;
  set height(double? value) {
    if (_height != value) {
      _height = value;
      markNeedsLayout();
    }
  }

  @override
  void performLayout() {
    final BoxConstraints constraints = this.constraints;
    
    double desiredWidth = _width ?? constraints.maxWidth;
    double desiredHeight = _height ?? constraints.maxHeight;
    
    // 确保尺寸符合约束条件
    size = constraints.constrain(Size(desiredWidth, desiredHeight));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final Canvas canvas = context.canvas;
    final Paint paint = Paint()
      ..color = _color
      ..style = PaintingStyle.fill;
    
    // 绘制矩形
    canvas.drawRect(offset & size, paint);
    
    // 添加边框以增强视觉效果
    final Paint borderPaint = Paint()
      ..color = Colors.greenAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawRect(offset & size, borderPaint);
  }
}
