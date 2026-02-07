import DCloudUTSFoundation
public func test1() -> Any {
    return "123"
}
public func test2(_ a: Any) -> Any {
    return a
}
public func testBasic() {
    test2(test1())
}
@objc(UTSSDKModulesUtsTestSyntaxUnionTest1Arg)
@objcMembers
public class Test1Arg : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Test1Arg", "uni_modules/uts-test-syntax-union/utssdk/discriminatedUnion.uts", 1, 6)
    }
    public var type: String!
    public var value: String!
    public var value1: String!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "type":
                    self.type = try! utsSubscriptCheckValue(newValue)
                case "value":
                    self.value = try! utsSubscriptCheckValue(newValue)
                case "value1":
                    self.value1 = try! utsSubscriptCheckValue(newValue)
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
        self.value = obj["value"] as! String
        self.value1 = obj["value1"] as! String
    }
}
@objc(UTSSDKModulesUtsTestSyntaxUnionTest2Arg)
@objcMembers
public class Test2Arg : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Test2Arg", "uni_modules/uts-test-syntax-union/utssdk/discriminatedUnion.uts", 6, 6)
    }
    public var type: String!
    public var value: String!
    public var value2: ArrayBuffer!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "type":
                    self.type = try! utsSubscriptCheckValue(newValue)
                case "value":
                    self.value = try! utsSubscriptCheckValue(newValue)
                case "value2":
                    self.value2 = try! utsSubscriptCheckValue(newValue)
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
        self.value = obj["value"] as! String
        self.value2 = obj["value2"] as! ArrayBuffer
    }
}
public typealias TestArg = UTSUnionTypeObject
public func test1__1(_ arg: Test1Arg) -> String {
    return test1__1(arg as! TestArg) as! String
}
public func test1__1(_ arg: Test2Arg) -> ArrayBuffer {
    return test1__1(arg as! TestArg) as! ArrayBuffer
}
public func test1__1(_ arg: UTSUnionTypeObject) -> Any {
    switch(resolveUTSObjectProperty(arg, "type", String.self)){
        case "json":
            return (arg as! Test1Arg).value1
        case "ArrayBuffer":
            return (arg as! Test2Arg).value2
        default:
            return ""
    }
}
public func test2__1(_ arg: Test1Arg?) -> String {
    return test2__1(arg as! TestArg?) as! String
}
public func test2__1(_ arg: Test2Arg?) -> ArrayBuffer {
    return test2__1(arg as! TestArg?) as! ArrayBuffer
}
public func test2__1(_ arg: UTSUnionTypeObject?) -> Any {
    switch(resolveUTSObjectProperty(arg, "type", String.self)){
        case "json":
            return (arg as! Test1Arg).value1
        case "ArrayBuffer":
            return (arg as! Test2Arg).value2
        default:
            return ""
    }
}
public func test3(_ arg: UTSUnionTypeObject) -> String {
    return arg["value"] as! String
}
public func test4(_ arg: UTSUnionTypeObject) -> String {
    return arg["value"] as! String
}
public func test5(_ arg: UTSUnionTypeObject?) -> String? {
    if (arg == nil) {
        return nil
    }
    return arg!["value"] as! String
}
@objc(UTSSDKModulesUtsTestSyntaxUnionUserMouseEvent)
@objcMembers
public class UserMouseEvent : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("UserMouseEvent", "uni_modules/uts-test-syntax-union/utssdk/discriminatedUnion.uts", 59, 6)
    }
    public var type: String!
    public var x: NSNumber!
    public var y: NSNumber!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "type":
                    self.type = try! utsSubscriptCheckValue(newValue)
                case "x":
                    self.x = try! utsSubscriptCheckValue(newValue)
                case "y":
                    self.y = try! utsSubscriptCheckValue(newValue)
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
        self.x = obj["x"] as! NSNumber
        self.y = obj["y"] as! NSNumber
    }
}
@objc(UTSSDKModulesUtsTestSyntaxUnionUserKeyboardEvent)
@objcMembers
public class UserKeyboardEvent : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("UserKeyboardEvent", "uni_modules/uts-test-syntax-union/utssdk/discriminatedUnion.uts", 64, 6)
    }
    public var type: String!
    public var key: String!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "type":
                    self.type = try! utsSubscriptCheckValue(newValue)
                case "key":
                    self.key = try! utsSubscriptCheckValue(newValue)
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
        self.key = obj["key"] as! String
    }
}
public typealias UserEvent = UTSUnionTypeObject
public func handleEvent(_ event: UTSUnionTypeObject) -> String {
    switch(resolveUTSObjectProperty(event, "type", String.self)){
        case "click":
            fallthrough
        case "mouseover":
            return """
点击位置：\((event as! UserMouseEvent).x), \((event as! UserMouseEvent).y)
"""
        case "keydown":
            fallthrough
        case "keyup":
            return """
按下按键：\((event as! UserKeyboardEvent).key)
"""
        default:
            return "未知事件"
    }
}
public func testDiscriminatedUnion() -> [Any] {
    var a = test1__1(Test1Arg(UTSJSONObject([
        "type": "json",
        "value": "test10",
        "value1": "test"
    ])))
    var b = test1__1(Test2Arg(UTSJSONObject([
        "type": "ArrayBuffer",
        "value": "test20",
        "value2": ArrayBuffer(0)
    ])))
    var c = test2__1(Test1Arg(UTSJSONObject([
        "type": "json",
        "value": "test10",
        "value1": "test"
    ])))
    var d = test2__1(Test2Arg(UTSJSONObject([
        "type": "ArrayBuffer",
        "value": "test20",
        "value2": ArrayBuffer(0)
    ])))
    var e = test3(Test1Arg(UTSJSONObject([
        "type": "json",
        "value": "test10",
        "value1": "test"
    ])))
    var f = test3(Test2Arg(UTSJSONObject([
        "type": "ArrayBuffer",
        "value": "test20",
        "value2": ArrayBuffer(0)
    ])))
    var g = test4(Test1Arg(UTSJSONObject([
        "type": "json",
        "value": "test10",
        "value1": "test"
    ])))
    var h = test4(Test2Arg(UTSJSONObject([
        "type": "ArrayBuffer",
        "value": "test20",
        "value2": ArrayBuffer(0)
    ])))
    var i = test5(Test1Arg(UTSJSONObject([
        "type": "json",
        "value": "test10",
        "value1": "test"
    ])))
    var j = test5(Test2Arg(UTSJSONObject([
        "type": "ArrayBuffer",
        "value": "test20",
        "value2": ArrayBuffer(0)
    ])))
    var k = handleEvent(UserMouseEvent(UTSJSONObject([
        "type": "click",
        "x": 1 as NSNumber,
        "y": 2 as NSNumber
    ])))
    var m = handleEvent(UserMouseEvent(UTSJSONObject([
        "type": "mouseover",
        "x": 1 as NSNumber,
        "y": 2 as NSNumber
    ])))
    var n = handleEvent(UserKeyboardEvent(UTSJSONObject([
        "type": "keydown",
        "key": "a"
    ])))
    var o = handleEvent(UserKeyboardEvent(UTSJSONObject([
        "type": "keyup",
        "key": "a"
    ])))
    return [
        [
            a,
            a.length
        ],
        [
            b,
            b.byteLength
        ],
        [
            c,
            c.length
        ],
        [
            d,
            d.byteLength
        ],
        [
            e,
            e.length
        ],
        [
            f,
            f.length
        ],
        [
            g,
            g.length
        ],
        [
            h,
            h.length
        ],
        [
            i,
            i?.length
        ],
        [
            j,
            j?.length
        ],
        [
            k,
            k
        ],
        [
            m,
            m
        ],
        [
            n,
            n
        ],
        [
            o,
            o
        ]
    ]
}
public func test1__2(_ arg1: Bool, _ arg2: Bool, _ arg3: Bool, _ arg4: Bool, _ arg5: Bool) {
    console.log("arg1", arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:8")
    console.log("arg2", arg2, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:9")
    console.log("arg3", arg3, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:10")
    console.log("arg4", arg4, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:11")
    console.log("arg5", arg5, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:12")
}
public func test2__2(_ arg1: String?, _ arg2: Any, _ arg3: Any?) {
    console.log("arg1", arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:19")
    console.log("arg2", arg2, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:20")
    console.log("arg3", arg3, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:21")
}
public typealias Arg1 = String?
public func test3__1(_ arg1: Arg1, _ arg2: Any, _ arg3: Any?, _ arg4: Any?, _ arg5: Any, _ arg6: Any?) {
    console.log("arg1", arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:34")
    console.log("arg2", arg2, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:35")
    console.log("arg3", arg3, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:36")
    console.log("arg4", arg4, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:37")
    console.log("arg5", arg5, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:38")
    console.log("arg6", arg6, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:39")
}
@objc(UTSSDKModulesUtsTestSyntaxUnionA)
@objcMembers
public class A : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("A", "uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts", 24, 6)
    }
    public var a: String!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "a":
                    self.a = try! utsSubscriptCheckValue(newValue)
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
    }
}
@objc(UTSSDKModulesUtsTestSyntaxUnionB)
@objcMembers
public class B : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("B", "uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts", 27, 6)
    }
    public var b: NSNumber!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "b":
                    self.b = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.b = obj["b"] as! NSNumber
    }
}
public func test4__1(_ arg1: UTSUnionTypeObject?, _ arg2: A, _ arg3: B, _ arg4: UTSUnionTypeObject?, _ arg5: UTSUnionTypeObject) {
    console.log("arg1", arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:55")
    console.log("arg2", arg2, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:56")
    console.log("arg3", arg3, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:57")
    console.log("arg4", arg4, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:58")
    console.log("arg5", arg5, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:59")
}
public func test5__1(_ arg1: String, _ arg2: String, _ arg4: String, _ arg5: String?) {
    console.log("arg1", arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:68")
    console.log("arg2", arg2, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:69")
    console.log("arg4", arg4, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:70")
    console.log("arg5", arg5, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:71")
}
public func test6(_ arg1: (() -> Any)?, _ arg2: @escaping () -> Any?, _ arg3: Any, _ arg4: Any?) {
    console.log("arg1", arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:80")
    console.log("arg2", arg2, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:81")
    console.log("arg3", arg3, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:82")
    console.log("arg4", arg4, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:83")
}
public protocol TestInterface {
    func test1(_ arg1: UTSUnionTypeObject)
    func test2(_ arg1: UTSUnionTypeObject?)
    func test3(_ arg1: UTSUnionTypeObject?)
    func test4(_ arg1: UTSUnionTypeObject?)
    var test5: (_ arg1: UTSUnionTypeObject?) -> Void { get set }
    var test6: ((_ arg1: UTSUnionTypeObject) -> Void)? { get set }
    var test7: ((_ arg1: UTSUnionTypeObject) -> Void)? { get set }
}
@objc(UTSSDKModulesUtsTestSyntaxUnionTestClass)
@objcMembers
public class TestClass : NSObject, TestInterface, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestClass", "uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts", 65, 7)
    }
    public func test1(_ arg1: UTSUnionTypeObject) -> Void {
        console.log(arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:100")
    }
    public func test2(_ arg1: UTSUnionTypeObject?) -> Void {
        console.log(arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:103")
    }
    public func test3(_ arg1: UTSUnionTypeObject?) -> Void {
        console.log(arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:106")
    }
    public func test4(_ arg1: UTSUnionTypeObject?) -> Void {
        console.log(arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:109")
    }
    public var test5 = {
    (_ arg1: UTSUnionTypeObject?) -> Void in
    console.log(arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:112")
    }
    public var test6: ((_ arg1: UTSUnionTypeObject) -> Void)? = {
    (_ arg1: UTSUnionTypeObject) -> Void in
    console.log(arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:115")
    }
    public var test7: ((_ arg1: UTSUnionTypeObject) -> Void)? = {
    (_ arg1: UTSUnionTypeObject) -> Void in
    console.log(arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:119")
    }
}
public protocol TestInterface2 {
    func test1(_ arg1: UTSUnionTypeObject)
}
@objc(UTSSDKModulesUtsTestSyntaxUnionTestClass2)
@objcMembers
public class TestClass2 : NSObject, TestInterface2, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestClass2", "uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts", 99, 7)
    }
    public func test1(_ arg1: UTSUnionTypeObject) -> Void {
        console.log(arg1, " at uni_modules/uts-test-syntax-union/utssdk/parameterUnion.uts:130")
    }
}
public func test7(_ test: TestInterface2) {
    test.test1(A(UTSJSONObject([
        "a": "test"
    ])))
    test.test1(B(UTSJSONObject([
        "b": 1 as NSNumber
    ])))
}
public func testParameterUnion() {
    test1__2(true, true, true, false, true)
    test2__2("test2", "test2", "test2")
    test2__2(nil, 1 as! NSNumber, 1 as! NSNumber)
    test2__2(nil, 1 as! NSNumber, nil)
    test3__1("test3", "test3", "test3", "test3", "test3", "test3")
    test3__1(nil, 1 as! NSNumber, 1 as! NSNumber, nil, 1 as! NSNumber, nil)
    test3__1(nil, 1 as! NSNumber, nil, 1 as! NSNumber, 1 as! NSNumber, true)
    test4__1(A(UTSJSONObject([
        "a": "test"
    ])), A(UTSJSONObject([
        "a": "test"
    ])), B(UTSJSONObject([
        "b": 1 as NSNumber
    ])), A(UTSJSONObject([
        "a": "test"
    ])), A(UTSJSONObject([
        "a": "test"
    ])))
    test4__1(B(UTSJSONObject([
        "b": 1 as NSNumber
    ])), A(UTSJSONObject([
        "a": "test"
    ])), B(UTSJSONObject([
        "b": 1 as NSNumber
    ])), B(UTSJSONObject([
        "b": 1 as NSNumber
    ])), B(UTSJSONObject([
        "b": 1 as NSNumber
    ])))
    test5__1("a", "b", "a", "a")
    test5__1("a", "b", "a", "b")
    test5__1("a", "b", "b", nil)
    test6({
    () -> Any in
    return "test"
    }, {
    () -> Any? in
    return "test"
    }, {
    () -> String in
    return "test"
    }, {
    () -> String in
    return "test"
    })
    test6(nil, {
    () -> Any? in
    return 1 as! NSNumber
    }, {
    (_ _: String) -> NSNumber in
    return 1
    }, {
    (_ _: NSNumber) -> NSNumber in
    return 1
    })
    test6(nil, {
    () -> Any? in
    return 1 as! NSNumber
    }, {
    (_ _: String) -> NSNumber in
    return 1
    }, nil)
    var test = TestClass()
    test.test1(A(UTSJSONObject([
        "a": "test"
    ])))
    test.test1(B(UTSJSONObject([
        "b": 1 as NSNumber
    ])))
    test.test5(nil)
    test.test5(A(UTSJSONObject([
        "a": "test"
    ])))
    test.test5(B(UTSJSONObject([
        "b": 1 as NSNumber
    ])))
    test7(TestClass2())
}
@objc(UTSSDKModulesUtsTestSyntaxUnionFish)
@objcMembers
public class Fish : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Fish", "uni_modules/uts-test-syntax-union/utssdk/in.uts", 1, 6)
    }
    public var swim: (() -> Void)!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "swim":
                    self.swim = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.swim = obj["swim"] as! (() -> Void)
    }
}
@objc(UTSSDKModulesUtsTestSyntaxUnionBird)
@objcMembers
public class Bird : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Bird", "uni_modules/uts-test-syntax-union/utssdk/in.uts", 4, 6)
    }
    public var fly: (() -> Void)!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "fly":
                    self.fly = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.fly = obj["fly"] as! (() -> Void)
    }
}
@objc(UTSSDKModulesUtsTestSyntaxUnionHuman)
@objcMembers
public class Human : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Human", "uni_modules/uts-test-syntax-union/utssdk/in.uts", 7, 6)
    }
    public var swim: (() -> Void)?
    public var fly: (() -> Void)!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "swim":
                    self.swim = try! utsSubscriptCheckValueIfPresent(newValue)
                case "fly":
                    self.fly = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.swim = obj["swim"] as! (() -> Void)?
        self.fly = obj["fly"] as! (() -> Void)
    }
}
public func move(_ animal: UTSUnionTypeObject) {
    if (resolveInOperator(animal, "swim")) {
        return (animal as! Fish).swim()
    }
    return (animal as! Bird).fly()
}
public func move2(_ animal: UTSUnionTypeObject) {
    if (resolveInOperator(animal, "swim")) {
        if (resolveInOperator(animal, "fly")) {
            (animal as! Human).swim?()
        } else {
            (animal as! Fish).swim()
        }
    } else {
        if (resolveInOperator(animal, "swim")) {
            (animal as! Human).fly()
        }
    }
}
@objc(UTSSDKModulesUtsTestSyntaxUnionTest)
@objcMembers
public class Test : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Test", "uni_modules/uts-test-syntax-union/utssdk/in.uts", 36, 7)
    }
    public var animal: UTSUnionTypeObject
    public var animal2: UTSUnionTypeObject? = nil
    public init(_ animal: UTSUnionTypeObject){
        self.animal = animal
    }
    public func move() {
        if (resolveInOperator(self.animal, "swim")) {
            (self.animal as! Fish).swim()
        }
    }
    public func move2() {
        var animal2 = self.animal2
        if (animal2 != nil) {
            if (resolveInOperator(animal2!, "swim")) {
                (animal2 as! Fish).swim()
            }
        }
    }
}
public func testIn() -> String {
    move(Fish(UTSJSONObject([
        "swim": {
        () -> Void in
        }
    ])))
    move(Bird(UTSJSONObject([
        "fly": {
        () -> Void in
        }
    ])))
    move2(Fish(UTSJSONObject([
        "swim": {
        () -> Void in
        }
    ])))
    move2(Bird(UTSJSONObject([
        "fly": {
        () -> Void in
        }
    ])))
    Test(Fish(UTSJSONObject([
        "swim": {
        () -> Void in
        }
    ]))).move()
    return "testIn"
}
public func handlePrimitive(_ value: Any) -> String {
    if (UTSiOS.typeof(value) == "string") {
        return (value as! String).toUpperCase()
    } else if (UTSiOS.typeof(value) == "number") {
        return (value as! NSNumber).toFixed(2)
    } else {
        return (value as! Bool).toString()
    }
}
public func handleNullable(_ value: String?) -> String {
    if (UTSiOS.typeof(value) == "string") {
        return value!
    } else {
        return "null"
    }
}
public func handleObjectAndFunction(_ value: Any?) -> String {
    if (UTSiOS.typeof(value) == "function") {
        return "function"
    } else if (Array.isArray(value)) {
        return (value as! [String]).join(",")
    } else {
        return JSON.stringify(value)!
    }
}
@objc(UTSSDKModulesUtsTestSyntaxUnionUser)
@objcMembers
public class User : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("User", "uni_modules/uts-test-syntax-union/utssdk/typeof.uts", 35, 6)
    }
    public var name: String!
    public var age: NSNumber!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "name":
                    self.name = try! utsSubscriptCheckValue(newValue)
                case "age":
                    self.age = try! utsSubscriptCheckValue(newValue)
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
        self.age = obj["age"] as! NSNumber
    }
}
public func handleComplexType(_ value: Any) -> String {
    if (UTSiOS.typeof(value) == "object") {
        return """
\((value as! User).name) is \((value as! User).age)
"""
    } else if (UTSiOS.typeof(value) == "string") {
        return (value as! String).trim()
    } else {
        return (value as! NSNumber).toFixed(0)
    }
}
public func testTypeof() -> [Any] {
    return [
        handlePrimitive("hello"),
        handlePrimitive(42 as! NSNumber),
        handlePrimitive(true),
        handleNullable("test"),
        handleNullable(nil),
        handleObjectAndFunction({
        () -> String in
        return "result"
        }),
        handleObjectAndFunction([
            "a",
            "b"
        ]),
        handleObjectAndFunction(UTSJSONObject([
            "x": 1 as NSNumber
        ])),
        handleComplexType(User(UTSJSONObject([
            "name": "张三",
            "age": 25 as NSNumber
        ]))),
        handleComplexType("  test  "),
        handleComplexType(42 as! NSNumber)
    ]
}
@objc(UTSSDKModulesUtsTestSyntaxUnionDog)
@objcMembers
public class Dog : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Dog", "uni_modules/uts-test-syntax-union/utssdk/instanceofNarrowing.uts", 1, 7)
    }
    public func bark() -> String {
        return "汪汪!"
    }
}
@objc(UTSSDKModulesUtsTestSyntaxUnionCat)
@objcMembers
public class Cat : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Cat", "uni_modules/uts-test-syntax-union/utssdk/instanceofNarrowing.uts", 6, 7)
    }
    public func meow() -> String {
        return "喵喵~"
    }
}
public func handlePet(_ pet: Any) -> String {
    if (UTSiOS.instanceof(pet, Dog.self)) {
        return (pet as! Dog).bark()
    } else if (UTSiOS.instanceof(pet, Cat.self)) {
        return (pet as! Cat).meow()
    }
    return "未知"
}
public func handleDate(_ date: Any?) -> String {
    if (UTSiOS.instanceof(date, Date.self)) {
        return (date as! Date).toDateString()
    }
    return "未知"
}
public func handleMap(_ map: Any?) -> String? {
    if (UTSiOS.instanceof(map, Map<AnyHashable, Any>.self)) {
        return (map as! Map<AnyHashable, Any>).get("a") as! String?
    }
    return "未知"
}
public func handleSet(_ set: Any?) -> NSNumber {
    if (UTSiOS.instanceof(set, UTSSet.self)) {
        return (set as! UTSSet).size
    }
    return -1
}
public func testInstanceofNarrowing() -> [Any?] {
    return [
        handlePet(Dog()),
        handlePet(Cat()),
        handleDate(Date.init()),
        handleDate(nil),
        handleMap(Map<String, String>()),
        handleMap(nil),
        handleSet(UTSSet()),
        handleSet(nil)
    ]
}
public func testAssignments() -> [Any] {
    var result: [Any] = []
    var x: Any = Math.random() < 0.5 ? 10 as! NSNumber : "hello world!"
    result.push(x)
    x = 1 as! NSNumber
    result.push((x as! NSNumber).toFixed(2))
    x = "goodbye!"
    result.push((x as! String).length)
    return result
}
public func padLeft(_ padding: Any, _ input: String) -> String {
    if (UTSiOS.typeof(padding) == "number") {
        return " ".repeat(padding as! NSNumber) + input
    }
    return (padding as! String) + input
}
public func testControlFlowAnalysis() -> [String] {
    var result: [String] = []
    result.push(padLeft(1 as! NSNumber, "hello"))
    result.push(padLeft("1", "hello"))
    return result
}
public func testSyntaxUnion() -> UTSJSONObject {
    testBasic()
    var result: UTSJSONObject = UTSJSONObject([
        "testDiscriminatedUnion": testDiscriminatedUnion(),
        "testParameterUnion": testParameterUnion(),
        "testIn": testIn(),
        "testTypeof": testTypeof(),
        "testInstanceofNarrowing": testInstanceofNarrowing(),
        "testAssignments": testAssignments(),
        "testControlFlowAnalysis": testControlFlowAnalysis()
    ], UTSSourceMapPosition("result", "uni_modules/uts-test-syntax-union/utssdk/index.uts", 13, 11))
    return result
}
public func testSyntaxUnionByJs() -> UTSJSONObject {
    return testSyntaxUnion()
}
@objc(UTSSDKModulesUtsTestSyntaxUnionIndexSwift)
@objcMembers
public class UTSSDKModulesUtsTestSyntaxUnionIndexSwift : NSObject {
    public static func s_testSyntaxUnionByJs() -> UTSJSONObject {
        return testSyntaxUnionByJs()
    }
}
