//
//  ViewController.swift
//  FlutterTestApp
//
//  Created by Dong Liu on 2025/10/13.
//

import UIKit
import Flutter

class ViewController: UIViewController {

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
        present(flutterViewController, animated: true, completion: nil)
    }


}
