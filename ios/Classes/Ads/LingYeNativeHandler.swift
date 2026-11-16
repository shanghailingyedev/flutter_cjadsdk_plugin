import Foundation
import Flutter
import CJMobileAd

class LingYeNativeHandler: NSObject {

    static let shared: LingYeNativeHandler = LingYeNativeHandler()
    
    var initParams: [String: Any] = [:]
    
    var nativeAd: CJNativeAd?

    func handleMethodCall(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        initParams = call.arguments as? [String: Any] ?? [:]
        if call.method == LingYeAdSdkMethodNames.initSDKFun {
            loadAndShowNativeAd()
            result(true)
        }
        result(nil)
    }
    
    func loadAndShowNativeAd() {
        var width = initParams["width"] as? Int ?? 0
        if width == 0 {
            width = Int(UIScreen.main.bounds.size.width)
        }
        nativeAd = CJNativeAd(slotId: initParams["adId"] as? String ?? "", size: CGSizeMake(CGFloat(width), 0), rootViewController: LingYeTools.shared.currentViewController() ?? UIViewController())
        nativeAd?.delegate = self
        nativeAd?.loadData(1)
    }
    
}

extension LingYeNativeHandler: CJNativeAdDelegate {
    func nativeExpressAdDidLoad(_ nativeExpressAd: Any, views nativeExpressViews: [Any]) {
        
    }
    
    func nativeExpressAd(onShow nativeExpressView: Any) {
    }
    
    func nativeExpressAdLoadFailed(_ nativeExpressAd: Any, error: any Error) {
    }
    
    func nativeExpressAd(onClicked nativeExpressView: Any) {
    }
    
    func nativeExpressAd(onClosed nativeExpressView: Any) {
    }
}
