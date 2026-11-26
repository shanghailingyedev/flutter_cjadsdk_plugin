//
//  LingYeNativeView.swift
//  flutter_cjadsdk_plugin
//
//  Created by 熊俊 on 2026/11/16.
//

import UIKit
import Flutter

class LingYeNativeView: NSObject, FlutterPlatformView {
    let nativeContentView = UIView()
    
    func view() -> UIView {
        return nativeContentView
    }

}

class LingYeNativeAdViewFactory: NSObject,FlutterPlatformViewFactory {
    
    func initWithMessage(messenger: FlutterBinaryMessenger) {
        
    }
    
    func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?) -> any FlutterPlatformView {
        if LingYeTools.shared.nativeView == nil {
            LingYeTools.shared.nativeView = LingYeNativeView();
        }
        return LingYeTools.shared.nativeView!;
    }
    
    
    
}
