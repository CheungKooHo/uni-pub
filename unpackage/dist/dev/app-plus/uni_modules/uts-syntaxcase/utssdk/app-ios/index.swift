import DCloudUTSFoundation
@objc(UTSSDKModulesUtsSyntaxcaseSyncOptions)
@objcMembers
public class SyncOptions : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("SyncOptions", "uni_modules/uts-syntaxcase/utssdk/interface.uts", 1, 13)
    }
    public var success: ((_ res: String) -> Void)?
    public var fail: ((_ res: String) -> Void)?
    public var complete: ((_ res: String) -> Void)?
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "success":
                    self.success = try! utsSubscriptCheckValueIfPresent(newValue)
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
        self.success = obj["success"] as! ((_ res: String) -> Void)?
        self.fail = obj["fail"] as! ((_ res: String) -> Void)?
        self.complete = obj["complete"] as! ((_ res: String) -> Void)?
    }
}
public protocol RequestTask {
    var url: String { get set }
    func abort() -> RequestTask
    func onCallback(_ callback: @escaping (_ res: String) -> Void)
    func sync(_ options: SyncOptions) -> String
}
@objc(UTSSDKModulesUtsSyntaxcaseAsyncOptions)
@objcMembers
public class AsyncOptions : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("AsyncOptions", "uni_modules/uts-syntaxcase/utssdk/interface.uts", 12, 13)
    }
    public var type: String!
    public var success: ((_ res: String) -> Void)!
    public var fail: ((_ res: String) -> Void)!
    public var complete: ((_ res: String) -> Void)!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "type":
                    self.type = try! utsSubscriptCheckValue(newValue)
                case "success":
                    self.success = try! utsSubscriptCheckValue(newValue)
                case "fail":
                    self.fail = try! utsSubscriptCheckValue(newValue)
                case "complete":
                    self.complete = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.type = obj["type"] as! String
        self.success = obj["success"] as! ((_ res: String) -> Void)
        self.fail = obj["fail"] as! ((_ res: String) -> Void)
        self.complete = obj["complete"] as! ((_ res: String) -> Void)
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseSyntaxResult)
@objcMembers
public class SyntaxResult : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("SyntaxResult", "uni_modules/uts-syntaxcase/utssdk/interface.uts", 18, 13)
    }
    public var name: String!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "name":
                    self.name = try! utsSubscriptCheckValue(newValue)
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
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseSyncResult)
@objcMembers
public class SyncResult : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("SyncResult", "uni_modules/uts-syntaxcase/utssdk/interface.uts", 21, 13)
    }
    public var msg: String!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "msg":
                    self.msg = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.msg = obj["msg"] as! String
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseTestOptions)
@objcMembers
public class TestOptions : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestOptions", "uni_modules/uts-syntaxcase/utssdk/interface.uts", 24, 13)
    }
    public var name: String!
    public var callback: ((_ res: String) -> Void)!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "name":
                    self.name = try! utsSubscriptCheckValue(newValue)
                case "callback":
                    self.callback = try! utsSubscriptCheckValue(newValue)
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
        self.callback = obj["callback"] as! ((_ res: String) -> Void)
    }
}
public func log(_ msg: String) {
    console.log(msg, " at uni_modules/uts-syntaxcase/utssdk/utils.uts:2")
}
public var MAX: NSNumber = 100
public func testSync(_ msg: String) -> SyncResult {
    console.log("log test", " at uni_modules/uts-syntaxcase/utssdk/index.uts:18")
    log("log test1")
    var res = SyncResult(UTSJSONObject([
        "msg": """
hello \(msg)
"""
    ]))
    return res
}
public func testSyncError() {
    var arr: [String] = []
    console.log(arr[1], " at uni_modules/uts-syntaxcase/utssdk/index.uts:34")
}
public func testSyncWithCallback(_ opts: AsyncOptions) -> SyntaxResult {
    if (opts.type == "success") {
        opts.success("success")
    } else {
        opts.fail("fail")
    }
    opts.complete("complete")
    var res = SyntaxResult(UTSJSONObject([
        "name": "testSyncWithCallback"
    ]))
    return res
}
public func testAwaitPromise(_ res: SyntaxResult) -> UTSPromise<SyntaxResult> {
    return UTSPromise({
    () -> Any? in
    return try! awaitPromise(UTSPromise({
    (_ resolve: @escaping (_ res: SyntaxResult) -> Void, _ _reject) -> Void in
    setTimeout({
    () -> Void in
    resolve(res)
    }, 2000)
    }))
    }, SyntaxResult.self)
}
public func testAsync(_ opts: AsyncOptions) -> UTSPromise<SyntaxResult> {
    return UTSPromise({
    () -> Any? in
    if (opts.type == "success") {
        opts.success("success")
    } else {
        opts.fail("fail")
    }
    opts.complete("complete")
    var res = SyntaxResult(UTSJSONObject([
        "name": "testAsync"
    ]))
    return try! awaitPromise(testAwaitPromise(res))
    }, SyntaxResult.self)
}
public func testAsyncParam3(_ id: NSNumber, _ name: String, _ opts: AsyncOptions) -> UTSPromise<SyntaxResult> {
    return UTSPromise({
    () -> Any? in
    console.log("id", id, "name", name, " at uni_modules/uts-syntaxcase/utssdk/index.uts:85")
    if (opts.type == "success") {
        opts.success("success")
    } else {
        opts.fail("fail")
    }
    opts.complete("complete")
    var res = SyntaxResult(UTSJSONObject([
        "name": "testUtsAsyncMulitParam"
    ]))
    var a = try! awaitPromise(1)
    console.log(a, a == 1, " at uni_modules/uts-syntaxcase/utssdk/index.uts:98")
    var b: String? = nil
    var ret = try! awaitPromise(b)
    console.log(ret, ret == nil, " at uni_modules/uts-syntaxcase/utssdk/index.uts:101")
    return try! awaitPromise(testAwaitPromise(res))
    }, SyntaxResult.self)
}
@objc(UTSSDKModulesUtsSyntaxcaseTest)
@objcMembers
public class Test : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Test", "uni_modules/uts-syntaxcase/utssdk/index.uts", 93, 14)
    }
    public var id: NSNumber
    public var name: String
    public static var type: String = "Test"
    public init(_ id: NSNumber, _ options: TestOptions){
        self.id = id
        self.name = options.name
        options.callback("Test.constructor")
    }
    public static func testClassStaticSyncWithCallback(_ opts: AsyncOptions) -> SyntaxResult {
        return testSyncWithCallback(opts)
    }
    public static func testClassStaticAsync(_ opts: AsyncOptions) -> UTSPromise<SyntaxResult> {
        return UTSPromise({
        () -> Any? in
        var res = try! awaitPromise(testAsync(opts))
        return res
        }, SyntaxResult.self)
    }
    public func testClassSyncWithCallback(_ opts: AsyncOptions) -> SyntaxResult {
        return testSyncWithCallback(opts)
    }
    public func testClassAsync(_ opts: AsyncOptions) -> UTSPromise<SyntaxResult> {
        return UTSPromise({
        () -> Any? in
        var res = try! awaitPromise(testAsync(opts))
        return res
        }, SyntaxResult.self)
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseSetterTest)
@objcMembers
public class SetterTest : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("SetterTest", "uni_modules/uts-syntaxcase/utssdk/index.uts", 117, 14)
    }
    private var _nickName: String = ""
    public var nickName: String {
        get {
            console.log("get nickName", " at uni_modules/uts-syntaxcase/utssdk/index.uts:236")
            return self._nickName
        }
        set(value) {
            console.log("set nickName", " at uni_modules/uts-syntaxcase/utssdk/index.uts:240")
            self._nickName = value
        }
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseRequestTaskImpl)
@objcMembers
public class RequestTaskImpl : NSObject, RequestTask, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("RequestTaskImpl", "uni_modules/uts-syntaxcase/utssdk/index.uts", 128, 7)
    }
    public var url: String
    public init(_ url: String){
        self.url = url
    }
    public func abort() -> RequestTask {
        return self
    }
    public func onCallback(_ callback: @escaping (_ res: String) -> Void) {
        callback("onCallback")
    }
    public func sync(_ options: SyncOptions) -> String {
        options.success?("success")
        options.complete?("success")
        return "sync"
    }
}
public func request(_ url: String) -> RequestTask? {
    return RequestTaskImpl(url)
}
public func Scan(_ timeMillis: NSNumber = 60000) -> NSNumber {
    return timeMillis
}
public func Scan1(_ timeMillis: NSNumber?) -> String {
    if (timeMillis == nil) {
        return "null"
    }
    return timeMillis!.toString()
}
public func Scan2(_ timeMillis: NSNumber?) -> String {
    if (timeMillis == nil) {
        return "null"
    }
    return timeMillis!.toString()
}
@objc(UTSSDKModulesUtsSyntaxcaseMyClass)
@objcMembers
public class myClass : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("myClass", "uni_modules/uts-syntaxcase/utssdk/index.uts", 163, 14)
    }
    override public init(){}
    public func to(_ name: String) -> String {
        console.log(name, " at uni_modules/uts-syntaxcase/utssdk/index.uts:467")
        return name
    }
    public func to1(_ name: String?) -> String {
        if (name == nil) {
            return "null"
        }
        return name!
    }
}
@objc(UTSSDKModulesUtsSyntaxcasePromiseReturnDemo)
@objcMembers
public class PromiseReturnDemo : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("PromiseReturnDemo", "uni_modules/uts-syntaxcase/utssdk/index.uts", 177, 14)
    }
    public var recordRet: NSNumber = 0
    override public init(){}
    public func test1() -> UTSPromise<Bool> {
        self.recordRet += 1
        console.log("test1", self.recordRet, " at uni_modules/uts-syntaxcase/utssdk/index.uts:486")
        return UTSPromise<Any>.resolve(true)
    }
    public func test2() -> Void {
        self.recordRet += 1
        console.log("test2", self.recordRet, " at uni_modules/uts-syntaxcase/utssdk/index.uts:491")
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseReadFileOptions)
@objcMembers
public class ReadFileOptions : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("ReadFileOptions", "uni_modules/uts-syntaxcase/utssdk/index.uts", 190, 13)
    }
    public var url: String!
    public var success: ((_ res: ArrayBuffer) -> Void)!
    public var fail: ((_ code: NSNumber) -> Void)!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "url":
                    self.url = try! utsSubscriptCheckValue(newValue)
                case "success":
                    self.success = try! utsSubscriptCheckValue(newValue)
                case "fail":
                    self.fail = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.url = obj["url"] as! String
        self.success = obj["success"] as! ((_ res: ArrayBuffer) -> Void)
        self.fail = obj["fail"] as! ((_ code: NSNumber) -> Void)
    }
}
public func testBigArrayBuffer(_ option: ReadFileOptions) {
    var absolutePath = UTSiOS.convert2AbsFullPath(option.url)
    ReadFile.readFile(absolutePath, {
    (res: ArrayBuffer?, code: NSNumber) -> Void in
    if (code == 0 && res != nil) {
        option.success(res!)
    } else {
        option.fail(code)
    }
    })
}
public func testArrayBufferParam(_ p: ArrayBuffer) {
    var dataView = DataView(p)
    console.log(dataView.getInt16(1), " at uni_modules/uts-syntaxcase/utssdk/index.uts:516")
}
@objc(UTSSDKModulesUtsSyntaxcaseCustomArrayOptions)
@objcMembers
public class CustomArrayOptions : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("CustomArrayOptions", "uni_modules/uts-syntaxcase/utssdk/index.uts", 210, 13)
    }
    public var a: String!
    public var b: Bool = false
    public var c: ArrayBuffer!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "a":
                    self.a = try! utsSubscriptCheckValue(newValue)
                case "b":
                    self.b = try! utsSubscriptCheckValue(newValue)
                case "c":
                    self.c = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.a = obj["a"] as! String
        self.b = obj["b"] as! Bool
        self.c = obj["c"] as! ArrayBuffer
    }
}
public func testMultyArrayBufferParam(_ option: CustomArrayOptions) {
    console.log(option.a, " at uni_modules/uts-syntaxcase/utssdk/index.uts:526")
    console.log(option.b, " at uni_modules/uts-syntaxcase/utssdk/index.uts:527")
    var dataView = DataView(option.c)
    console.log(dataView.getInt16(1), " at uni_modules/uts-syntaxcase/utssdk/index.uts:529")
}
@objc(UTSSDKModulesUtsSyntaxcaseTestArrayBufferResult)
@objcMembers
public class TestArrayBufferResult : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestArrayBufferResult", "uni_modules/uts-syntaxcase/utssdk/index.uts", 221, 13)
    }
    public var a: String!
    public var b: ArrayBuffer!
    public var c: TestNestedArrayBufferR!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "a":
                    self.a = try! utsSubscriptCheckValue(newValue)
                case "b":
                    self.b = try! utsSubscriptCheckValue(newValue)
                case "c":
                    self.c = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.a = obj["a"] as! String
        self.b = obj["b"] as! ArrayBuffer
        self.c = obj["c"] as! TestNestedArrayBufferR
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseTestNestedArrayBufferR)
@objcMembers
public class TestNestedArrayBufferR : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestNestedArrayBufferR", "uni_modules/uts-syntaxcase/utssdk/index.uts", 226, 13)
    }
    public var e: String!
    public var f: ArrayBuffer!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "e":
                    self.e = try! utsSubscriptCheckValue(newValue)
                case "f":
                    self.f = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.e = obj["e"] as! String
        self.f = obj["f"] as! ArrayBuffer
    }
}
public func testMultyReturnBuffer() -> TestArrayBufferResult {
    var buffer = ArrayBuffer(16)
    var dataView = DataView(buffer)
    dataView.setInt16(1, 420)
    var brr = TestNestedArrayBufferR(UTSJSONObject([
        "e": "233333",
        "f": buffer
    ]))
    var ret = TestArrayBufferResult(UTSJSONObject([
        "a": "11111",
        "b": buffer,
        "c": brr
    ]))
    return ret
}
public func testReturnedArrayBuffer() -> ArrayBuffer {
    var buffer = ArrayBuffer(16)
    var dataView = DataView(buffer)
    dataView.setInt16(1, 42)
    return buffer
}
@objc(UTSSDKModulesUtsSyntaxcaseTestStatic)
@objcMembers
public class TestStatic : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestStatic", "uni_modules/uts-syntaxcase/utssdk/index.uts", 251, 14)
    }
    public static var test1: String {
        get {
            return "test1"
        }
    }
    public static var test2: String {
        get {
            return "test2"
        }
        set(value) {
            console.log(value, " at uni_modules/uts-syntaxcase/utssdk/index.uts:580")
        }
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseSyncOptionsJSONObject)
@objcMembers
public class SyncOptionsJSONObject : NSObject {
    public var success: UTSCallback?
    public var fail: UTSCallback?
    public var complete: UTSCallback?
}
@objc(UTSSDKModulesUtsSyntaxcaseAsyncOptionsJSONObject)
@objcMembers
public class AsyncOptionsJSONObject : NSObject {
    public var type: String!
    public var success: UTSCallback!
    public var fail: UTSCallback!
    public var complete: UTSCallback!
}
@objc(UTSSDKModulesUtsSyntaxcaseTestOptionsJSONObject)
@objcMembers
public class TestOptionsJSONObject : NSObject {
    public var name: String!
    public var callback: UTSCallback!
}
public func testSyncByJs(_ msg: String) -> SyncResult {
    return testSync(msg)
}
public func testSyncErrorByJs() {
    return testSyncError()
}
public func testSyncWithCallbackByJs(_ opts: AsyncOptionsJSONObject) -> SyntaxResult {
    return testSyncWithCallback(AsyncOptions(UTSJSONObject([
        "type": opts.type,
        "success": {
        (res: String) -> Void in
        opts.success(res)
        },
        "fail": {
        (res: String) -> Void in
        opts.fail(res)
        },
        "complete": {
        (res: String) -> Void in
        opts.complete(res)
        }
    ])))
}
public func testAsyncByJs(_ opts: AsyncOptionsJSONObject, utsCompletionHandler: @escaping (_ res: Any?, _ err: Any?) -> Void) {
    testAsync(AsyncOptions(UTSJSONObject([
        "type": opts.type,
        "success": {
        (res: String) -> Void in
        opts.success(res)
        },
        "fail": {
        (res: String) -> Void in
        opts.fail(res)
        },
        "complete": {
        (res: String) -> Void in
        opts.complete(res)
        }
    ]))).then({
    (res) -> Void in
    utsCompletionHandler(res, nil)
    }).catch({
    (err) -> Void in
    utsCompletionHandler(nil, err)
    })
}
public func testAsyncParam3ByJs(_ id: NSNumber, _ name: String, _ opts: AsyncOptionsJSONObject, utsCompletionHandler: @escaping (_ res: Any?, _ err: Any?) -> Void) {
    testAsyncParam3(id, name, AsyncOptions(UTSJSONObject([
        "type": opts.type,
        "success": {
        (res: String) -> Void in
        opts.success(res)
        },
        "fail": {
        (res: String) -> Void in
        opts.fail(res)
        },
        "complete": {
        (res: String) -> Void in
        opts.complete(res)
        }
    ]))).then({
    (res) -> Void in
    utsCompletionHandler(res, nil)
    }).catch({
    (err) -> Void in
    utsCompletionHandler(nil, err)
    })
}
@objc(UTSSDKModulesUtsSyntaxcaseTestByJs)
@objcMembers
public class TestByJs : Test {
    public init(_ id: NSNumber, _ options: TestOptionsJSONObject, _ _byJs: Bool = true){
        super.init(id, TestOptions(UTSJSONObject([
            "name": options.name,
            "callback": {
            (res: String) -> Void in
            options.callback(res)
            }
        ])))
    }
    public static func testClassStaticSyncWithCallbackByJs(_ opts: AsyncOptionsJSONObject) -> SyntaxResult {
        return Test.testClassStaticSyncWithCallback(AsyncOptions(UTSJSONObject([
            "type": opts.type,
            "success": {
            (res: String) -> Void in
            opts.success(res)
            },
            "fail": {
            (res: String) -> Void in
            opts.fail(res)
            },
            "complete": {
            (res: String) -> Void in
            opts.complete(res)
            }
        ])))
    }
    public static func testClassStaticAsyncByJs(_ opts: AsyncOptionsJSONObject, utsCompletionHandler: @escaping (_ res: Any?, _ err: Any?) -> Void) {
        Test.testClassStaticAsync(AsyncOptions(UTSJSONObject([
            "type": opts.type,
            "success": {
            (res: String) -> Void in
            opts.success(res)
            },
            "fail": {
            (res: String) -> Void in
            opts.fail(res)
            },
            "complete": {
            (res: String) -> Void in
            opts.complete(res)
            }
        ]))).then({
        (res) -> Void in
        utsCompletionHandler(res, nil)
        }).catch({
        (err) -> Void in
        utsCompletionHandler(nil, err)
        })
    }
    public func testClassSyncWithCallbackByJs(_ opts: AsyncOptionsJSONObject) -> SyntaxResult {
        return self.testClassSyncWithCallback(AsyncOptions(UTSJSONObject([
            "type": opts.type,
            "success": {
            (res: String) -> Void in
            opts.success(res)
            },
            "fail": {
            (res: String) -> Void in
            opts.fail(res)
            },
            "complete": {
            (res: String) -> Void in
            opts.complete(res)
            }
        ])))
    }
    public func testClassAsyncByJs(_ opts: AsyncOptionsJSONObject, utsCompletionHandler: @escaping (_ res: Any?, _ err: Any?) -> Void) {
        self.testClassAsync(AsyncOptions(UTSJSONObject([
            "type": opts.type,
            "success": {
            (res: String) -> Void in
            opts.success(res)
            },
            "fail": {
            (res: String) -> Void in
            opts.fail(res)
            },
            "complete": {
            (res: String) -> Void in
            opts.complete(res)
            }
        ]))).then({
        (res) -> Void in
        utsCompletionHandler(res, nil)
        }).catch({
        (err) -> Void in
        utsCompletionHandler(nil, err)
        })
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseSetterTestByJs)
@objcMembers
public class SetterTestByJs : SetterTest {
}
public func requestByJs(_ url: String) -> Int {
    var ins = request(url)
    return ins != nil ? UTSBridge.registerJavaScriptClassInstance(RequestTaskByJsProxy(ins!)) : 0
}
public func ScanByJs(_ timeMillis: NSNumber = 60000) -> NSNumber {
    return Scan(timeMillis)
}
public func Scan1ByJs(_ timeMillis: NSNumber?) -> String {
    return Scan1(timeMillis)
}
public func Scan2ByJs(_ timeMillis: NSNumber?) -> String {
    return Scan2(timeMillis)
}
@objc(UTSSDKModulesUtsSyntaxcaseMyClassByJs)
@objcMembers
public class myClassByJs : myClass {
    public func toByJs(_ name: String) -> String {
        return self.to(name)
    }
    public func to1ByJs(_ name: String?) -> String {
        return self.to1(name)
    }
}
@objc(UTSSDKModulesUtsSyntaxcasePromiseReturnDemoByJs)
@objcMembers
public class PromiseReturnDemoByJs : PromiseReturnDemo {
    public func test1ByJs(utsCompletionHandler: @escaping (_ res: Any?, _ err: Any?) -> Void) {
        self.test1().then({
        (res) -> Void in
        utsCompletionHandler(res, nil)
        }).catch({
        (err) -> Void in
        utsCompletionHandler(nil, err)
        })
    }
    public func test2ByJs() -> Void {
        return self.test2()
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseReadFileOptionsJSONObject)
@objcMembers
public class ReadFileOptionsJSONObject : NSObject {
    public var url: String!
    public var success: UTSCallback!
    public var fail: UTSCallback!
}
public func testBigArrayBufferByJs(_ option: ReadFileOptionsJSONObject) {
    return testBigArrayBuffer(ReadFileOptions(UTSJSONObject([
        "url": option.url,
        "success": {
        (res: ArrayBuffer) -> Void in
        option.success(res)
        },
        "fail": {
        (code: NSNumber) -> Void in
        option.fail(code)
        }
    ])))
}
public func testArrayBufferParamByJs(_ p: ArrayBuffer) {
    return testArrayBufferParam(p)
}
@objc(UTSSDKModulesUtsSyntaxcaseCustomArrayOptionsJSONObject)
@objcMembers
public class CustomArrayOptionsJSONObject : NSObject {
    public var a: String!
    public var b: Bool = false
    public var c: ArrayBuffer!
}
public func testMultyArrayBufferParamByJs(_ option: CustomArrayOptionsJSONObject) {
    return testMultyArrayBufferParam(CustomArrayOptions(UTSJSONObject([
        "a": option.a,
        "b": option.b,
        "c": option.c
    ])))
}
public func testMultyReturnBufferByJs() -> TestArrayBufferResult {
    return testMultyReturnBuffer()
}
public func testReturnedArrayBufferByJs() -> ArrayBuffer {
    return testReturnedArrayBuffer()
}
@objc(UTSSDKModulesUtsSyntaxcaseTestStaticByJs)
@objcMembers
public class TestStaticByJs : TestStatic {
}
@objc(UTSSDKModulesUtsSyntaxcaseRequestTaskByJsProxy)
@objcMembers
public class RequestTaskByJsProxy : NSObject {
    public var __instance: RequestTask
    public init(_ ins: RequestTask){
        __instance = ins
    }
    public var url: String {
        get {
            return __instance.url
        }
        set(value) {
            __instance.url = value
        }
    }
    public func abortByJs() -> Int {
        __instance.abort()
        return UTSBridge.registerJavaScriptClassInstance(self)
    }
    public func onCallbackByJs(_ callback: UTSCallback) -> Void {
        return __instance.onCallback({
        (res: String) -> Void in
        callback(res)
        })
    }
    public func syncByJs(_ options: SyncOptionsJSONObject) -> String {
        return __instance.sync(SyncOptions(UTSJSONObject([
            "success": {
            (res: String) -> Void in
            options.success?(res)
            },
            "fail": {
            (res: String) -> Void in
            options.fail?(res)
            },
            "complete": {
            (res: String) -> Void in
            options.complete?(res)
            }
        ])))
    }
}
@objc(UTSSDKModulesUtsSyntaxcaseIndexSwift)
@objcMembers
public class UTSSDKModulesUtsSyntaxcaseIndexSwift : NSObject {
    public static func s_testSyncByJs(_ msg: String) -> SyncResult {
        return testSyncByJs(msg)
    }
    public static func s_testSyncErrorByJs() {
        return testSyncErrorByJs()
    }
    public static func s_testSyncWithCallbackByJs(_ opts: AsyncOptionsJSONObject) -> SyntaxResult {
        return testSyncWithCallbackByJs(opts)
    }
    public static func s_testAsyncByJs(_ opts: AsyncOptionsJSONObject, utsCompletionHandler: @escaping (_ res: Any?, _ err: Any?) -> Void) {
        return testAsyncByJs(opts, utsCompletionHandler: utsCompletionHandler)
    }
    public static func s_testAsyncParam3ByJs(_ id: NSNumber, _ name: String, _ opts: AsyncOptionsJSONObject, utsCompletionHandler: @escaping (_ res: Any?, _ err: Any?) -> Void) {
        return testAsyncParam3ByJs(id, name, opts, utsCompletionHandler: utsCompletionHandler)
    }
    public static func s_requestByJs(_ url: String) -> Int {
        return requestByJs(url)
    }
    public static func s_ScanByJs(_ timeMillis: NSNumber = 60000) -> NSNumber {
        return ScanByJs(timeMillis)
    }
    public static func s_Scan1ByJs(_ timeMillis: NSNumber?) -> String {
        return Scan1ByJs(timeMillis)
    }
    public static func s_Scan2ByJs(_ timeMillis: NSNumber?) -> String {
        return Scan2ByJs(timeMillis)
    }
    public static func s_testBigArrayBufferByJs(_ option: ReadFileOptionsJSONObject) {
        return testBigArrayBufferByJs(option)
    }
    public static func s_testArrayBufferParamByJs(_ p: ArrayBuffer) {
        return testArrayBufferParamByJs(p)
    }
    public static func s_testMultyArrayBufferParamByJs(_ option: CustomArrayOptionsJSONObject) {
        return testMultyArrayBufferParamByJs(option)
    }
    public static func s_testMultyReturnBufferByJs() -> TestArrayBufferResult {
        return testMultyReturnBufferByJs()
    }
    public static func s_testReturnedArrayBufferByJs() -> ArrayBuffer {
        return testReturnedArrayBufferByJs()
    }
}
