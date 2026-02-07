import DCloudUTSFoundation
@objc(UTSSDKModulesUtsHelloworldInputJSON)
@objcMembers
public class inputJSON : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("inputJSON", "uni_modules/uts-helloworld/utssdk/index.uts", 4, 13)
    }
    public var inputText: String!
    public var errCode: NSNumber!
    public var complete: ((_ res: inputJSON) -> Void)?
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "inputText":
                    self.inputText = try! utsSubscriptCheckValue(newValue)
                case "errCode":
                    self.errCode = try! utsSubscriptCheckValue(newValue)
                case "complete":
                    self.complete = try! utsSubscriptCheckValueIfPresent(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.inputText = obj["inputText"] as! String
        self.errCode = obj["errCode"] as! NSNumber
        self.complete = obj["complete"] as! ((_ res: inputJSON) -> Void)?
    }
}
@objc(UTSSDKModulesUtsHelloworldJsonParamOptions)
@objcMembers
public class JsonParamOptions : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("JsonParamOptions", "uni_modules/uts-helloworld/utssdk/index.uts", 12, 13)
    }
    public var input: inputJSON!
    public var success: ((_ res: inputJSON) -> Void)!
    public var fail: ((_ res: String) -> Void)?
    public var complete: ((_ res: String) -> Void)?
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "input":
                    self.input = try! utsSubscriptCheckValue(newValue)
                case "success":
                    self.success = try! utsSubscriptCheckValue(newValue)
                case "fail":
                    self.fail = try! utsSubscriptCheckValueIfPresent(newValue)
                case "complete":
                    self.complete = try! utsSubscriptCheckValueIfPresent(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.input = obj["input"] as! inputJSON
        self.success = obj["success"] as! ((_ res: inputJSON) -> Void)
        self.fail = obj["fail"] as! ((_ res: String) -> Void)?
        self.complete = obj["complete"] as! ((_ res: String) -> Void)?
    }
}
public func callWithoutParam(_ success: @escaping () -> Void) -> UTSJSONObject {
    success()
    return UTSJSONObject([
        "name": "doSthWithCallback"
    ])
}
public func callWithStringParam(_ input: String, _ success: @escaping (_ res: String) -> Void) -> UTSJSONObject {
    success(input)
    return UTSJSONObject([
        "name": "doSthWithCallback"
    ])
}
public func callWithJSONParam(_ opts: JsonParamOptions) -> UTSJSONObject {
    opts.input.errCode = 10
    opts.success(opts.input)
    var input = inputJSON(UTSJSONObject([
        "inputText": "嵌套回调",
        "errCode": 11 as NSNumber
    ]))
    setTimeout({
    () -> Void in
    opts.input.complete?(input)
    }, 1000)
    return UTSJSONObject([
        "name": "doSthWithCallback"
    ])
}
public func onCallback(_ callback: @escaping (_ sth: String) -> Void) {
    var count: NSNumber = 1
    var taskId: NSNumber = -1
    taskId = setInterval({
    () -> Void in
    callback("""
第 \(count) 次回调
""")
    count++
    console.log("count", count, " at uni_modules/uts-helloworld/utssdk/index.uts:68")
    if (count > 3) {
        clearInterval(taskId)
    }
    }, 500)
}
@objc(UTSSDKModulesUtsHelloworldInputJSONJSONObject)
@objcMembers
public class inputJSONJSONObject : NSObject {
    public var inputText: String!
    public var errCode: NSNumber!
    public var complete: UTSCallback?
}
@objc(UTSSDKModulesUtsHelloworldJsonParamOptionsJSONObject)
@objcMembers
public class JsonParamOptionsJSONObject : NSObject {
    public var input: inputJSONJSONObject!
    public var success: UTSCallback!
    public var fail: UTSCallback?
    public var complete: UTSCallback?
}
public func callWithoutParamByJs(_ success: UTSCallback) -> UTSJSONObject {
    return callWithoutParam({
    () -> Void in
    success()
    })
}
public func callWithStringParamByJs(_ input: String, _ success: UTSCallback) -> UTSJSONObject {
    return callWithStringParam(input, {
    (res: String) -> Void in
    success(res)
    })
}
public func callWithJSONParamByJs(_ opts: JsonParamOptionsJSONObject) -> UTSJSONObject {
    var input = opts.input!
    return callWithJSONParam(JsonParamOptions(UTSJSONObject([
        "input": inputJSON(UTSJSONObject([
            "inputText": input.inputText,
            "errCode": input.errCode,
            "complete": {
            (res: inputJSON) -> Void in
            input.complete?(res)
            }
        ])),
        "success": {
        (res: inputJSON) -> Void in
        opts.success(res)
        },
        "fail": {
        (res: String) -> Void in
        opts.fail?(res)
        },
        "complete": {
        (res: String) -> Void in
        opts.complete?(res)
        }
    ])))
}
public func onCallbackByJs(_ callback: UTSCallback) {
    return onCallback({
    (sth: String) -> Void in
    callback(sth)
    })
}
@objc(UTSSDKModulesUtsHelloworldIndexSwift)
@objcMembers
public class UTSSDKModulesUtsHelloworldIndexSwift : NSObject {
    public static func s_callWithoutParamByJs(_ success: UTSCallback) -> UTSJSONObject {
        return callWithoutParamByJs(success)
    }
    public static func s_callWithStringParamByJs(_ input: String, _ success: UTSCallback) -> UTSJSONObject {
        return callWithStringParamByJs(input, success)
    }
    public static func s_callWithJSONParamByJs(_ opts: JsonParamOptionsJSONObject) -> UTSJSONObject {
        return callWithJSONParamByJs(opts)
    }
    public static func s_onCallbackByJs(_ callback: UTSCallback) {
        return onCallbackByJs(callback)
    }
}
