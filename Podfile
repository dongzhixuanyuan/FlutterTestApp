# Uncomment the next line to define a global platform for your project
platform :ios, '15.0'

# 2. 添加 Flutter 模块路径
flutter_application_path = './flutter_module'  # 相对路径指向 flutter_module
load File.join(flutter_application_path, '.ios', 'Flutter', 'podhelper.rb')

target 'FlutterTestApp' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for FlutterTestApp

  # 安装所有Flutter相关的pods
  install_all_flutter_pods(flutter_application_path)

  target 'FlutterTestAppTests' do
    inherit! :search_paths
    # Pods for testing
  end

  target 'FlutterTestAppUITests' do
    # Pods for testing
  end

end

# 添加Flutter post_install配置
post_install do |installer|
  flutter_post_install(installer)
end
