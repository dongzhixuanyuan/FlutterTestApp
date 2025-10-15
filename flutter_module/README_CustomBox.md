# CustomBox 使用指南

CustomBox 是一个自定义的 Flutter 渲染组件，提供了基础的矩形绘制功能，支持自定义颜色和尺寸。

## 快速开始

### 1. 导入组件

```dart
import 'renderCustomBox.dart';
```

### 2. 基本用法

```dart
// 默认蓝色盒子
CustomBox()

// 指定尺寸
CustomBox(
  width: 100,
  height: 50,
)

// 自定义颜色
CustomBox(
  color: Colors.red,
  width: 120,
  height: 40,
)
```

## 属性说明

| 属性 | 类型 | 默认值 | 描述 |
|------|------|--------|------|
| `color` | `Color` | `Colors.blue` | 盒子的填充颜色 |
| `width` | `double?` | `null` | 盒子的宽度，如果为 null 则使用父容器的最大宽度 |
| `height` | `double?` | `null` | 盒子的高度，如果为 null 则使用父容器的最大高度 |
| `key` | `Key?` | `null` | Widget 的键 |

## 使用示例

### 示例 1：基本用法

```dart
Column(
  children: [
    // 默认蓝色盒子
    CustomBox(
      width: 100,
      height: 50,
    ),
    
    // 红色盒子
    CustomBox(
      color: Colors.red,
      width: 120,
      height: 40,
    ),
    
    // 绿色盒子
    CustomBox(
      color: Colors.green,
      width: 80,
      height: 60,
    ),
  ],
)
```

### 示例 2：自适应大小

```dart
Container(
  width: 150,
  height: 30,
  child: CustomBox(
    color: Colors.orange,
  ),
)
```

### 示例 3：在列表中使用

```dart
ListView(
  children: [
    CustomBox(color: Colors.blue, height: 40),
    CustomBox(color: Colors.red, height: 40),
    CustomBox(color: Colors.green, height: 40),
    CustomBox(color: Colors.orange, height: 40),
  ],
)
```

## 技术细节

### 组件结构

CustomBox 包含两个主要类：

1. **CustomBox** - Widget 类
   - 继承自 `LeafRenderObjectWidget`
   - 提供用户接口和属性配置

2. **RenderCustomBox** - 渲染对象类
   - 继承自 `RenderBox`
   - 处理布局和绘制逻辑

### 渲染特性

- 自动处理约束条件
- 支持热重载更新
- 添加了黑色边框增强视觉效果
- 高效的渲染性能

## 扩展建议

如果需要更多功能，可以考虑添加：

1. **边框属性** - 自定义边框颜色、宽度
2. **圆角** - 支持圆角矩形
3. **渐变** - 支持渐变填充
4. **阴影** - 添加阴影效果
5. **动画** - 支持颜色/尺寸动画

## 注意事项

- CustomBox 是一个叶子组件，不能包含子组件
- 尺寸属性会受父容器约束限制
- 颜色变化会自动触发重绘
- 尺寸变化会自动触发重新布局
