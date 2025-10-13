# FlutterPluginRegistrant 框架未找到问题解决方案

## 问题描述
在Xcode编译时出现错误：
```
Framework 'FlutterPluginRegistrant' not found
```

## 问题分析

### 根本原因
1. **Flutter模块未构建**: FlutterPluginRegistrant框架需要Flutter模块先构建才能生成
2. **Development Pods**: Flutter和FlutterPluginRegistrant作为development pods安装，需要源代码构建
3. **缺少预编译框架**: 没有预编译的Flutter框架文件

## 解决方案

### 方案1: 构建Flutter框架（推荐）
```bash
cd ../flutter_module
fvm flutter build ios-framework --output=../iOS/FlutterTestApp/Flutter
```

这个命令会：
- 构建Debug、Profile、Release版本的Flutter框架
- 生成App.framework和Flutter.framework
- 创建FlutterPluginRegistrant框架

### 方案2: 更新Podfile配置
如果方案1不起作用，可以修改Podfile使用预编译框架：

```ruby
# 在target 'FlutterTestApp' do块内替换install_all_flutter_pods调用
target 'FlutterTestApp' do
  use_frameworks!
  
  # 使用预编译框架而不是development pods
  pod 'Flutter', :path => 'Flutter/Release/Flutter'
  pod 'FlutterPluginRegistrant', :path => 'Flutter/Release/FlutterPluginRegistrant'
  
  # 其他pods...
end
```

### 方案3: 检查Xcode构建设置
1. 打开Xcode项目
2. 选择FlutterTestApp target
3. 进入Build Settings
4. 搜索"Framework Search Paths"
5. 确保包含Flutter框架路径

## 验证步骤

构建完成后，检查以下目录结构：
```
Flutter/
├── Debug/
│   ├── App.framework
│   ├── Flutter.framework
│   └── FlutterPluginRegistrant.framework
├── Profile/
│   ├── App.framework
│   ├── Flutter.framework
│   └── FlutterPluginRegistrant.framework
└── Release/
    ├── App.framework
    ├── Flutter.framework
    └── FlutterPluginRegistrant.framework
```

## 如果问题仍然存在

1. **清理构建缓存**:
```bash
rm -rf ~/Library/Developer/Xcode/DerivedData/*
cd ../flutter_module && fvm flutter clean
```

2. **重新运行pod install**:
```bash
pod install
```

3. **检查Xcode工作区**: 确保使用`.xcworkspace`文件而不是`.xcodeproj`

## 注意事项
- 确保使用FVM管理Flutter版本
- 构建过程可能需要较长时间（5-15分钟）
- 检查网络连接，因为需要下载iOS工具
