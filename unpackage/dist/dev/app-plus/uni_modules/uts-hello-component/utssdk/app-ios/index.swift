import DCloudUTSFoundation
import UIKit
@objc(UTSSDKModulesUtsHelloComponentUtsHelloContainerComponent)
@objcMembers
public class UtsHelloContainerComponent : UTSContainer<UIView> {
    public override func NVLoad() -> UIView {
        var view = UIView()
        return view
    }
}
@objc(UTSSDKModulesUtsHelloComponentButtonClickListsner)
@objcMembers
public class ButtonClickListsner : NSObject {
    @objc
    public func buttonClick() {
        console.log("按钮被点击", " at uni_modules/uts-hello-component/utssdk/app-ios/index.vue:15")
    }
}
@objc(UTSSDKModulesUtsHelloComponentUtsHelloViewComponent)
@objcMembers
public class UtsHelloViewComponent : UTSComponent<UIButton> {
    public var buttonText: String = "点击触发"
    private var buttonClickListsner = ButtonClickListsner()
    public override func NVLoad() -> UIButton {
        var button = UIButton()
        button.setTitle(self.buttonText, for: UIControl.State.normal)
        var method = Selector("buttonClick")
        button.addTarget(self.buttonClickListsner, action: method, for: UIControl.Event.touchUpInside)
        return button
    }
    public func doSth(_ paramA: String) {
        console.log("paramA", " at uni_modules/uts-hello-component/utssdk/app-ios/index.vue:52")
    }
    public static func wx_export_method_0() -> String {
        return "doSth:"
    }
    public override func __$$init() {
        self.__$$watch("buttonText", {
        (__newButtonText, oldButtonText) -> Void in
        var newButtonText = UTSiOS.convertString(__newButtonText)
        self.__$$el.setTitle(newButtonText, for: UIControl.State.normal)
        })
    }
}
