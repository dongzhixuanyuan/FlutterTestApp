# Uncomment the next line to define a global platform for your project
platform :ios, '15.0'

# 2. 添加 Flutter 模块路径
flutter_application_path = './flutter_module'  # 相对路径指向 flutter_module
load File.join(flutter_application_path, '.ios', 'Flutter', 'podhelper.rb')

target 'FlutterTestApp' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for FlutterTestApp
#  如果pod install过程中出现Sqlite_3找不到的问题，可以先把这行注释放开，进行pod install，然后再注释掉就行
#  install_all_flutter_pods(flutter_application_path)


  # 手动安装Flutter引擎和插件，排除path_provider_foundation
  install_flutter_engine_pod(flutter_application_path)
  install_flutter_application_pod(flutter_application_path)
  
#   自动安装除path_provider_foundation外的所有插件
  plugins_dir = File.join(flutter_application_path, '.ios', '.symlinks', 'plugins')
  if Dir.exist?(plugins_dir)
    Dir.foreach(plugins_dir) do |plugin_name|
      next if plugin_name == '.' || plugin_name == '..'
      # 排除path_provider_foundation，使用本地源码版本
      unless plugin_name == 'path_provider_foundation' || plugin_name == 'hello_platform' 
        pod plugin_name, :path => File.join(plugins_dir, plugin_name, 'darwin')
      end
    end
  end
  
#   手动安装FlutterPluginRegistrant
  pod 'FlutterPluginRegistrant', :path => File.join(flutter_application_path, '.ios', 'Flutter', 'FlutterPluginRegistrant'), :inhibit_warnings => true
  
#   使用本地源码版本的path_provider_foundation
  pod 'path_provider_foundation', :path => './path_provider_foundation_2.4.2/packages/path_provider/path_provider_foundation/darwin'
  
#   Add podspec for local plugin
  pod 'hello_platform', :path => './hello_platform/ios'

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
