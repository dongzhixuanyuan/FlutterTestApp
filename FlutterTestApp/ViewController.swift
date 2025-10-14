//
//  ViewController.swift
//  FlutterTestApp
//
//  Created by Dong Liu on 2025/10/13.
//

import UIKit
import Flutter

class ViewController: UIViewController {
    var methodChannel:FlutterMethodChannel? = nil
    var stringChannel:FlutterBasicMessageChannel? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 创建红色背景视图
        let redView = UIView()
        redView.backgroundColor = .red
        redView.frame = CGRect(x: 50, y: 100, width: 200, height: 200)
        view.addSubview(redView)
        
        // 添加点击手势
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(openFlutterPage))
        redView.addGestureRecognizer(tapGesture)
        redView.isUserInteractionEnabled = true
    }
    
    @objc func openFlutterPage() {
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate,
              let flutterEngine = appDelegate.flutterEngine else {
            print("Flutter引擎未初始化")
            return
        }
        
        let flutterViewController = FlutterViewController(engine: flutterEngine, nibName: nil, bundle: nil)
        flutterViewController.modalPresentationStyle = .fullScreen
        methodChannel = FlutterMethodChannel(name:"com.flutter_to_native" , binaryMessenger:flutterViewController.binaryMessenger )
        guard (methodChannel != nil) else {
            return
        }
        methodChannel?.setMethodCallHandler { call, result  in
            switch call.method {
            case "setNativeCount":
                result(["result":1000])
            default:
                result(FlutterError(code: "INVALID_ARGUMENT",
                                                        message: "Message cannot be null",
                                                        details: nil))
            }
            
        }
        stringChannel = FlutterBasicMessageChannel(name: "com.flutter_to_native_basic", binaryMessenger: flutterViewController.binaryMessenger,codec: FlutterStringCodec.sharedInstance())
        
        stringChannel?.setMessageHandler({ [weak self] msg, result in
            guard let self else { return  }
            if let message = msg as? String {
                debugPrint("收到来自Flutter的字符串消息:\(message)")
                let response = "iOS已处理:\(message)"
                result(response)
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    self.stringChannel?.sendMessage("来自iOS的主动消息")
                }
            }
        })
        
        
        present(flutterViewController, animated: true, completion: nil)
        DispatchQueue.main.asyncAfter(deadline: .now() + 20) {
            self.methodChannel?.invokeMethod("setCounter", arguments: 1000)
        }
    }


}
