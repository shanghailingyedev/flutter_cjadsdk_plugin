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
        if nativeExpressViews.count > 0 {
            let nativeView = nativeExpressViews.first;
            if (LingYeTools.shared.nativeView?.view() != nil) && (nativeAd?.adView != nil) {
                LingYeBaseRegister.shared.sendToFlutter(method: LingYeAdSdkCallBackMethodNames.nativeAdLoadSuccess, arguments: ["code": 0, "message": "原生信息流加载成功"])
                LingYeTools.shared.nativeView?.view().addSubview(nativeAd?.adView ?? UIView())
                
                LingYeBaseRegister.shared.sendToFlutter(method: LingYeAdSdkCallBackMethodNames.nativeAdLoadUpdateSize, arguments: ["code": 0, "width": nativeAd?.adView.frame.size.width, "height": nativeAd?.adView.frame.size.height])
            }
        } else {
            LingYeBaseRegister.shared.sendToFlutter(method: LingYeAdSdkCallBackMethodNames.nativeAdLoadFailed, arguments: ["code": 0, "message": "发生内部错误-1"]);
        }
    }
    
    func nativeExpressAd(onShow nativeExpressView: Any) {
        LingYeBaseRegister.shared.sendToFlutter(method: LingYeAdSdkCallBackMethodNames.nativeAdLoadFailed, arguments: ["code": 0, "message": "信息流已经曝光"]);
    }
    
    func nativeExpressAdLoadFailed(_ nativeExpressAd: Any, error: any Error) {
        guard let errMsg = error.localizedDescription else {
            LingYeBaseRegister.shared.sendToFlutter(method: LingYeAdSdkCallBackMethodNames.nativeAdLoadFailed, arguments: ["code": 0, "message": "信息流加载失败,内部错误"]);
            return
        }
        LingYeBaseRegister.shared.sendToFlutter(method: LingYeAdSdkCallBackMethodNames.nativeAdLoadFailed, arguments: ["code": 0, "message": errMsg]);
    }
    
    func nativeExpressAd(onClicked nativeExpressView: Any) {
    }
    
    func nativeExpressAd(onClosed nativeExpressView: Any) {
    }
}
