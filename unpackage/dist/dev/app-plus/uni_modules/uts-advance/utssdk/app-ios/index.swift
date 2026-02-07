import DCloudUTSFoundation
import Dispatch
import UIKit
public func addViewToDecorView() {}
public func removeViewToDecorView() {}
public func initAppLifecycle() {}
public func getLogoPath() {}
public func playAssetAudio() {}
@objc(UTSSDKModulesUtsAdvanceTimerOptions)
@objcMembers
public class TimerOptions : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TimerOptions", "uni_modules/uts-advance/utssdk/app-ios/index.uts", 12, 13)
    }
    public var start: ((_ res: String) -> Void)!
    public var work: ((_ res: String) -> Void)!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "start":
                    self.start = try! utsSubscriptCheckValue(newValue)
                case "work":
                    self.work = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.start = obj["start"] as! ((_ res: String) -> Void)
        self.work = obj["work"] as! ((_ res: String) -> Void)
    }
}
@objc(UTSSDKModulesUtsAdvanceTimerResult)
@objcMembers
public class TimerResult : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TimerResult", "uni_modules/uts-advance/utssdk/app-ios/index.uts", 24, 13)
    }
    public var name: String!
    public var taskId: NSNumber?
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "name":
                    self.name = try! utsSubscriptCheckValue(newValue)
                case "taskId":
                    self.taskId = try! utsSubscriptCheckValueIfPresent(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.name = obj["name"] as! String
        self.taskId = obj["taskId"] as! NSNumber?
    }
}
public func doTimerTask(_ opts: TimerOptions) -> TimerResult {
    opts.start("doTimerTask start")
    setTimeout({
    () -> Void in
    opts.work("doTimerTask work")
    }, 2000)
    var result = TimerResult(UTSJSONObject([
        "name": "doTimerTask"
    ]))
    return result
}
public func doIntervalTask(_ opts: TimerOptions) -> TimerResult {
    var taskRet = setInterval({
    () -> Void in
    opts.work("doIntervalTask work")
    }, 2000)
    opts.start("doIntervalTask start")
    var result = TimerResult(UTSJSONObject([
        "name": "doIntervalTask",
        "taskId": taskRet
    ]))
    return result
}
public func clearIntervalTask(_ taskId: NSNumber) -> TimerResult {
    clearInterval(taskId)
    var result = TimerResult(UTSJSONObject([
        "name": "clearIntervalTask"
    ]))
    return result
}
@objc(UTSSDKModulesUtsAdvanceAdvanceModuleGloabInfo)
@objcMembers
public class AdvanceModuleGloabInfo : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("AdvanceModuleGloabInfo", "uni_modules/uts-advance/utssdk/app-ios/index.uts", 68, 7)
    }
    public static var imageView: UIImageView? = nil
}
public func getResourcePath(_ path: String) {
    var imagePath = UTSiOS.getResourcePath(path)
    console.log(imagePath, " at uni_modules/uts-advance/utssdk/app-ios/index.uts:94")
    if (AdvanceModuleGloabInfo.imageView == nil) {
        var vc = UTSiOS.getCurrentViewController()
        DispatchQueue.main.async(execute: {
        () -> Void in
        var imageView = UIImageView()
        var image = UIImage(contentsOfFile: imagePath)
        imageView.image = image
        vc.view.addSubview(imageView)
        var imageSize: CGFloat = 80.0
        var midx = (UIScreen.main.bounds.size.width - imageSize) / 2
        var midy = (UIScreen.main.bounds.size.height - imageSize) / 2
        imageView.frame = CGRect(x: midx, y: midy, width: imageSize, height: imageSize)
        AdvanceModuleGloabInfo.imageView = imageView
        })
    }
}
public func removeExampleImageView() {
    DispatchQueue.main.async(execute: {
    () -> Void in
    if (AdvanceModuleGloabInfo.imageView != nil) {
        AdvanceModuleGloabInfo.imageView!.removeFromSuperview()
        AdvanceModuleGloabInfo.imageView = nil
    }
    })
}
public func inputArray(_ input: Array<String>) -> Bool {
    var inputStr = JSON.stringify(input)
    if ("[\"a\",\"b\",\"c\"]" == inputStr) {
        return true
    }
    return false
}
@objc(UTSSDKModulesUtsAdvanceParamOptions)
@objcMembers
public class ParamOptions : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("ParamOptions", "uni_modules/uts-advance/utssdk/app-ios/index.uts", 114, 13)
    }
    public var title: String!
    public var array: Array<String>!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "title":
                    self.title = try! utsSubscriptCheckValue(newValue)
                case "array":
                    self.array = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.title = obj["title"] as! String
        self.array = obj["array"] as! Array<String>
    }
}
public func inputParam(_ option: ParamOptions) -> Bool {
    console.log(option, "传入的参数", " at uni_modules/uts-advance/utssdk/app-ios/index.uts:149")
    var inputStr = JSON.stringify(option)
    console.log(inputStr, "stringify option", " at uni_modules/uts-advance/utssdk/app-ios/index.uts:151")
    if ("{\"array\":[1,2,3],\"title\":\"hello\"}" == inputStr) {
        return true
    }
    return false
}
public func returnArray() -> Array<String> {
    return [
        "1",
        "2",
        "3"
    ]
}
public func returnParam() -> ParamOptions {
    var ret = ParamOptions(UTSJSONObject([
        "title": "returnParam",
        "array": [
            "1",
            "2",
            "3"
        ]
    ]))
    return ret
}
public typealias ParamCallback = (_ res: ParamOptions) -> Void
public typealias ArrayCallback = (_ res: Array<String>) -> Void
public func callbackArray(_ callback: @escaping ArrayCallback) {
    callback([
        "8",
        "8",
        "8"
    ])
}
public func callbackParam(_ callback: @escaping ParamCallback) {
    var ret = ParamOptions(UTSJSONObject([
        "title": "callbackParam",
        "array": [
            "4",
            "5",
            "6"
        ]
    ]))
    callback(ret)
}
public func logStrTest() {
    console.log("logStrTest 字符串打印测试", " at uni_modules/uts-advance/utssdk/app-ios/index.uts:192")
}
public func logFloatTest() {
    console.log(3.1415926, " at uni_modules/uts-advance/utssdk/app-ios/index.uts:196")
}
public func logIntTest() {
    console.log(2023, " at uni_modules/uts-advance/utssdk/app-ios/index.uts:199")
}
public func logObjectTest() {
    var ret = ParamOptions(UTSJSONObject([
        "title": "logObjectTest",
        "array": [
            "1",
            "2",
            "3"
        ]
    ]))
    console.log(ret, " at uni_modules/uts-advance/utssdk/app-ios/index.uts:207")
}
public func logFunctionTest() {
    var testFun = {
    () -> Void in
    console.log("testFun", " at uni_modules/uts-advance/utssdk/app-ios/index.uts:214")
    }
    console.log(testFun, " at uni_modules/uts-advance/utssdk/app-ios/index.uts:216")
}
@objc(UTSSDKModulesUtsAdvanceUser)
@objcMembers
public class User : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("User", "uni_modules/uts-advance/utssdk/app-ios/index.uts", 174, 14)
    }
    private var name: String
    private var age: Int
    public init(_ hostP: String, _ port: Int){
        self.name = hostP
        self.age = port
    }
    public func describeSelf() -> String {
        var text = "name = " + self.name + ";age = " + """
\(self.age)
"""
        return text
    }
}
public func addViewToDecorViewByJs() {
    return addViewToDecorView()
}
public func removeViewToDecorViewByJs() {
    return removeViewToDecorView()
}
public func initAppLifecycleByJs() {
    return initAppLifecycle()
}
public func getLogoPathByJs() {
    return getLogoPath()
}
public func playAssetAudioByJs() {
    return playAssetAudio()
}
@objc(UTSSDKModulesUtsAdvanceTimerOptionsJSONObject)
@objcMembers
public class TimerOptionsJSONObject : NSObject {
    public var start: UTSCallback!
    public var work: UTSCallback!
}
public func doTimerTaskByJs(_ opts: TimerOptionsJSONObject) -> TimerResult {
    return doTimerTask(TimerOptions(UTSJSONObject([
        "start": {
        (res: String) -> Void in
        opts.start(res)
        },
        "work": {
        (res: String) -> Void in
        opts.work(res)
        }
    ])))
}
public func doIntervalTaskByJs(_ opts: TimerOptionsJSONObject) -> TimerResult {
    return doIntervalTask(TimerOptions(UTSJSONObject([
        "start": {
        (res: String) -> Void in
        opts.start(res)
        },
        "work": {
        (res: String) -> Void in
        opts.work(res)
        }
    ])))
}
public func clearIntervalTaskByJs(_ taskId: NSNumber) -> TimerResult {
    return clearIntervalTask(taskId)
}
public func getResourcePathByJs(_ path: String) {
    return getResourcePath(path)
}
public func removeExampleImageViewByJs() {
    return removeExampleImageView()
}
public func inputArrayByJs(_ input: Array<String>) -> Bool {
    return inputArray(input)
}
@objc(UTSSDKModulesUtsAdvanceParamOptionsJSONObject)
@objcMembers
public class ParamOptionsJSONObject : NSObject {
    public var title: String!
    public var array: Array<String>!
}
public func inputParamByJs(_ option: ParamOptionsJSONObject) -> Bool {
    return inputParam(ParamOptions(UTSJSONObject([
        "title": option.title,
        "array": option.array
    ])))
}
public func returnArrayByJs() -> Array<String> {
    return returnArray()
}
public func returnParamByJs() -> ParamOptions {
    return returnParam()
}
public func callbackArrayByJs(_ callback: UTSCallback) {
    return callbackArray({
    (res: Array<String>) -> Void in
    callback(res)
    })
}
public func callbackParamByJs(_ callback: UTSCallback) {
    return callbackParam({
    (res: ParamOptions) -> Void in
    callback(res)
    })
}
public func logStrTestByJs() {
    return logStrTest()
}
public func logFloatTestByJs() {
    return logFloatTest()
}
public func logIntTestByJs() {
    return logIntTest()
}
public func logObjectTestByJs() {
    return logObjectTest()
}
public func logFunctionTestByJs() {
    return logFunctionTest()
}
@objc(UTSSDKModulesUtsAdvanceUserByJs)
@objcMembers
public class UserByJs : User {
    public func describeSelfByJs() -> String {
        return self.describeSelf()
    }
}
@objc(UTSSDKModulesUtsAdvanceIndexSwift)
@objcMembers
public class UTSSDKModulesUtsAdvanceIndexSwift : NSObject {
    public static func s_addViewToDecorViewByJs() {
        return addViewToDecorViewByJs()
    }
    public static func s_removeViewToDecorViewByJs() {
        return removeViewToDecorViewByJs()
    }
    public static func s_initAppLifecycleByJs() {
        return initAppLifecycleByJs()
    }
    public static func s_getLogoPathByJs() {
        return getLogoPathByJs()
    }
    public static func s_playAssetAudioByJs() {
        return playAssetAudioByJs()
    }
    public static func s_doTimerTaskByJs(_ opts: TimerOptionsJSONObject) -> TimerResult {
        return doTimerTaskByJs(opts)
    }
    public static func s_doIntervalTaskByJs(_ opts: TimerOptionsJSONObject) -> TimerResult {
        return doIntervalTaskByJs(opts)
    }
    public static func s_clearIntervalTaskByJs(_ taskId: NSNumber) -> TimerResult {
        return clearIntervalTaskByJs(taskId)
    }
    public static func s_getResourcePathByJs(_ path: String) {
        return getResourcePathByJs(path)
    }
    public static func s_removeExampleImageViewByJs() {
        return removeExampleImageViewByJs()
    }
    public static func s_inputArrayByJs(_ input: Array<String>) -> Bool {
        return inputArrayByJs(input)
    }
    public static func s_inputParamByJs(_ option: ParamOptionsJSONObject) -> Bool {
        return inputParamByJs(option)
    }
    public static func s_returnArrayByJs() -> Array<String> {
        return returnArrayByJs()
    }
    public static func s_returnParamByJs() -> ParamOptions {
        return returnParamByJs()
    }
    public static func s_callbackArrayByJs(_ callback: UTSCallback) {
        return callbackArrayByJs(callback)
    }
    public static func s_callbackParamByJs(_ callback: UTSCallback) {
        return callbackParamByJs(callback)
    }
    public static func s_logStrTestByJs() {
        return logStrTestByJs()
    }
    public static func s_logFloatTestByJs() {
        return logFloatTestByJs()
    }
    public static func s_logIntTestByJs() {
        return logIntTestByJs()
    }
    public static func s_logObjectTestByJs() {
        return logObjectTestByJs()
    }
    public static func s_logFunctionTestByJs() {
        return logFunctionTestByJs()
    }
}
