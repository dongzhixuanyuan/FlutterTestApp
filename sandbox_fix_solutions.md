# Flutter iOS 沙盒权限错误解决方案

## 问题描述
在Xcode编译时出现沙盒权限错误：
```
Sandbox: rsync(37583) deny(1) file-read-data XXXX-abpbsubujfhllnedatlsqzacxsqj/Build/Products/Debug-iphoneos
```

## 解决方案

### 方案1: 禁用Xcode沙盒（推荐）
1. 打开Xcode项目
2. 选择项目target -> Build Settings
3. 搜索 "User Script Sandboxing"
4. 将其设置为 "NO"

### 方案2: 清理并重新构建
```bash
# 清理Xcode构建缓存
rm -rf ~/Library/Developer/Xcode/DerivedData/*

# 清理Flutter构建
cd ../flutter_module
flutter clean

# 回到iOS项目目录
cd ../iOS/FlutterTestApp

# 重新运行pod install
pod install
```

### 方案3: 检查Flutter模块构建状态
```bash
# 确保Flutter模块已正确构建
cd ../flutter_module
flutter build ios-framework --output=../iOS/FlutterTestApp/Flutter
```

### 方案4: 检查Xcode权限设置
1. 打开"系统设置" -> "隐私与安全性" -> "开发者工具"
2. 确保Xcode有权限访问开发工具

### 方案5: 重置Xcode权限
```bash
# 重置Xcode权限
sudo xcode-select --reset

# 清理Xcode缓存
rm -rf ~/Library/Caches/com.apple.dt.Xcode
```

### 方案6: 检查项目路径权限
确保项目路径没有特殊字符或空格，并且有适当的读写权限。

## 推荐操作顺序
1. 首先尝试方案1（禁用沙盒）
2. 如果问题仍然存在，执行方案2（清理重建）
3. 最后尝试方案5（重置权限）

## 注意事项
- 禁用沙盒可能会降低安全性，但通常对开发环境影响不大
- 确保Flutter和Xcode版本兼容
- 检查项目路径中是否包含中文或特殊字符
