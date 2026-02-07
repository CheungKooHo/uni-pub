import DCloudUTSFoundation
import Foundation
@objc(UTSSDKModulesUtsAnimationViewUtsAnimationViewComponent)
@objcMembers
public class UtsAnimationViewComponent : UTSComponent<LottieAnimationView> {
    public var path: String = ""
    public var autoplay: Bool = false
    public var loop: Bool = false
    public var hidden: Bool = false
    public var action: String = "stop"
    public override func created() {}
    public override func NVBeforeLoad() {}
    public override func NVLoad() -> LottieAnimationView {
        var animationView = LottieAnimationView()
        animationView.loopMode = LottieLoopMode.playOnce
        return animationView
    }
    public override func NVLoaded() {
        if (self.loop) {
            self.__$$el.loopMode = LottieLoopMode.loop
        }
        self.__$$el.isHidden = self.hidden
        if (self.autoplay) {
            self.playAnimation()
        }
    }
    public override func NVLayouted() {}
    public override func NVBeforeUnload() {}
    public override func NVUnloaded() {}
    public override func unmounted() {}
    public func setRepeatMode(_ repeatMode: String) {
        if (repeatMode == "RESTART") {
            if (self.loop) {
                self.__$$el.loopMode = LottieLoopMode.loop
            } else {
                self.__$$el.loopMode = LottieLoopMode.playOnce
            }
        } else if (repeatMode == "REVERSE") {
            if (self.loop) {
                self.__$$el.loopMode = LottieLoopMode.autoReverse
            } else {
                self.__$$el.loopMode = LottieLoopMode.repeatBackwards(1)
            }
        }
    }
    public func playAnimation() {
        var animationUrl: URL?
        if (self.path.hasPrefix("http")) {
            animationUrl = URL(string: self.path)
        } else {
            var filePath = UTSiOS.getResourcePath(self.path)
            animationUrl = URL(fileURLWithPath: filePath)
        }
        if (animationUrl != nil) {
            LottieAnimation.loadedFrom(url: animationUrl!, closure: {
            (animation: LottieAnimation?) -> Void in
            if (animation != nil) {
                self.__$$el.animation = animation
                self.__$$el.play(completion: {
                (isFinish: Bool) -> Void in
                if (isFinish) {
                    self.fireEvent("bindended")
                }
                })
            }
            })
        } else {
            console.log("url 构建失败，请检查 path 是否正确", " at uni_modules/uts-animation-view/utssdk/app-ios/index.vue:183")
        }
    }
    public static func wx_export_method_0() -> String {
        return "setRepeatMode:"
    }
    public override func __$$init() {
        self.__$$watch("path", {
        (__newValue, __oldValue) -> Void in
        var newValue = UTSiOS.convertString(__newValue)
        var oldValue = UTSiOS.convertString(__oldValue)
        if (self.autoplay) {
            self.playAnimation()
        }
        })
        self.__$$watch("loop", {
        (__newValue, __oldValue) -> Void in
        var newValue = UTSiOS.convertBool(__newValue)
        var oldValue = UTSiOS.convertBool(__oldValue)
        if (newValue) {
            self.__$$el.loopMode = LottieLoopMode.loop
        } else {
            self.__$$el.loopMode = LottieLoopMode.playOnce
        }
        })
        self.__$$watch("autoplay", {
        (__newValue, __oldValue) -> Void in
        var newValue = UTSiOS.convertBool(__newValue)
        var oldValue = UTSiOS.convertBool(__oldValue)
        if (newValue) {
            self.playAnimation()
        }
        })
        self.__$$watch("action", {
        (__newValue, __oldValue) -> Void in
        var newValue = UTSiOS.convertString(__newValue)
        var oldValue = UTSiOS.convertString(__oldValue)
        var action = newValue
        if (action == "play" || action == "pause" || action == "stop") {
            switch(action){
                case "play":
                    self.playAnimation()
                case "pause":
                    self.__$$el.pause()
                case "stop":
                    self.__$$el.stop()
                default:
                    break
            }
        }
        })
        self.__$$watch("hidden", {
        (__newValue, __oldValue) -> Void in
        var newValue = UTSiOS.convertBool(__newValue)
        var oldValue = UTSiOS.convertBool(__oldValue)
        self.__$$el.isHidden = self.hidden
        })
    }
}
public func checkHasLottieIntegration() -> Bool {
    return true
}
public func checkHasLottieIntegrationByJs() -> Bool {
    return checkHasLottieIntegration()
}
@objc(UTSSDKModulesUtsAnimationViewIndexSwift)
@objcMembers
public class UTSSDKModulesUtsAnimationViewIndexSwift : NSObject {
    public static func s_checkHasLottieIntegrationByJs() -> Bool {
        return checkHasLottieIntegrationByJs()
    }
}
