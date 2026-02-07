import DCloudUTSFoundation
import Dispatch
import ToastSwiftFramework
public func showToast() -> Bool {
    DispatchQueue.main.async(execute: {
    () -> Void in
    UTSiOS.getCurrentViewController().view.makeToast("这是一条提示信息")
    })
    return true
}
public func showToastByJs() -> Bool {
    return showToast()
}
@objc(UTSSDKModulesUtsToastIndexSwift)
@objcMembers
public class UTSSDKModulesUtsToastIndexSwift : NSObject {
    public static func s_showToastByJs() -> Bool {
        return showToastByJs()
    }
}
