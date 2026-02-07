import DCloudUTSFoundation
import Foundation
import UIKit
@objc(UTSSDKModulesUtsScreenshotListenerOnUserCaptureScreenResult)
@objcMembers
public class OnUserCaptureScreenResult : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("OnUserCaptureScreenResult", "uni_modules/uts-screenshot-listener/utssdk/interface.uts", 1, 13)
    }
    public var errCode: NSNumber!
    public var errSubject: String!
    public var errMsg: String!
    public var image: String?
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "errCode":
                    self.errCode = try! utsSubscriptCheckValue(newValue)
                case "errSubject":
                    self.errSubject = try! utsSubscriptCheckValue(newValue)
                case "errMsg":
                    self.errMsg = try! utsSubscriptCheckValue(newValue)
                case "image":
                    self.image = try! utsSubscriptCheckValueIfPresent(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.errCode = obj["errCode"] as! NSNumber
        self.errSubject = obj["errSubject"] as! String
        self.errMsg = obj["errMsg"] as! String
        self.image = obj["image"] as! String?
    }
}
public typealias UserCaptureScreenCallback = (_ res: OnUserCaptureScreenResult) -> Void
public typealias OnUserCaptureScreen = (_ callback: UserCaptureScreenCallback?) -> Void
public typealias OffUserCaptureScreen = (_ callback: UserCaptureScreenCallback?) -> Void
@objc(UTSSDKModulesUtsScreenshotListenerCaptureScreenTool)
@objcMembers
public class CaptureScreenTool : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("CaptureScreenTool", "uni_modules/uts-screenshot-listener/utssdk/app-ios/index.uts", 7, 7)
    }
    public static var listener: UserCaptureScreenCallback?
    public static func listenCaptureScreen(_ callback: UserCaptureScreenCallback?) {
        self.listener = callback
        var method = Selector("userDidTakeScreenshot")
        NotificationCenter.default.addObserver(self, selector: method, name: UIApplication.userDidTakeScreenshotNotification, object: nil)
    }
    @objc
    public static func userDidTakeScreenshot() {
        var res = OnUserCaptureScreenResult(UTSJSONObject([
            "errCode": 0 as NSNumber,
            "errSubject": "uni-usercapturescreen",
            "errMsg": "onUserCaptureScreen:ok",
            "image": nil
        ]))
        self.listener?(res)
    }
    public static func removeListen(_ callback: UserCaptureScreenCallback?) {
        self.listener = nil
        NotificationCenter.default.removeObserver(self)
        var res = OnUserCaptureScreenResult(UTSJSONObject([
            "errCode": 0 as NSNumber,
            "errSubject": "uni-usercapturescreen",
            "errMsg": "offUserCaptureScreen:ok",
            "image": nil
        ]))
        callback?(res)
    }
}
public var onUserCaptureScreen: OnUserCaptureScreen = {
(_ callback: UserCaptureScreenCallback?) -> Void in
CaptureScreenTool.listenCaptureScreen(callback)
}
public var offUserCaptureScreen: OffUserCaptureScreen = {
(_ callback: UserCaptureScreenCallback?) -> Void in
CaptureScreenTool.removeListen(callback)
}
public func onUserCaptureScreenByJs(_ callback: UTSCallback?) -> Void {
    return onUserCaptureScreen({
    (res: OnUserCaptureScreenResult) -> Void in
    callback?(res)
    })
}
public func offUserCaptureScreenByJs(_ callback: UTSCallback?) -> Void {
    return offUserCaptureScreen({
    (res: OnUserCaptureScreenResult) -> Void in
    callback?(res)
    })
}
@objc(UTSSDKModulesUtsScreenshotListenerIndexSwift)
@objcMembers
public class UTSSDKModulesUtsScreenshotListenerIndexSwift : NSObject {
    public static func s_onUserCaptureScreenByJs(_ callback: UTSCallback?) -> Void {
        return onUserCaptureScreenByJs(callback)
    }
    public static func s_offUserCaptureScreenByJs(_ callback: UTSCallback?) -> Void {
        return offUserCaptureScreenByJs(callback)
    }
}
