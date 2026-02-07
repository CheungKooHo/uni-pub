import DCloudUTSFoundation
public class Matchers<T> : IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Matchers", "uni_modules/uts-tests/utssdk/Matchers.uts", 1, 14)
    }
    private var actual: T
    public init(_ actual: T){
        self.actual = actual
    }
    public func toEqual(_ expected: T) {
        if (JSON.stringify(expected) == JSON.stringify(self.actual)) {
            return
        }
        NSException(name: NSExceptionName.internalInconsistencyException, reason: format(expected, self.actual)).raise()
    }
    public func toEqualNumber(_ expected: T) {
        self.toEqual(expected)
    }
}
@objc(UTSSDKModulesUtsTestsNumberMatchers)
@objcMembers
public class NumberMatchers : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("NumberMatchers", "uni_modules/uts-tests/utssdk/Matchers.uts", 19, 14)
    }
    private var actual: NSNumber
    public init(_ actual: NSNumber){
        self.actual = actual
    }
    public func toEqualDouble(_ expected: NSNumber) {
        var absDiff = Math.abs(self.actual - expected)
        if (absDiff < 0.00001) {
            return
        }
    }
}
public func format(_ expected: Any?, _ actual: Any?) -> String {
    return """
expected:<\(expected)> but was:<\(actual)>
"""
}
public var describes = Map<String, Result>()
@objc(UTSSDKModulesUtsTestsResult)
@objcMembers
public class Result : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Result", "uni_modules/uts-tests/utssdk/tests.uts", 3, 14)
    }
    public var total: NSNumber = 0
    public var passed: [String] = []
    public var failed: [String] = []
}
public var result: Result = Result()
public func describe(_ name: String, _ fn: @escaping () -> Void) -> Result {
    result = Result()
    describes.set(name, result)
    fn()
    return result
}
public func test(_ name: String, _ fn: @escaping () -> Void) {
    do {
        fn()
        result.passed.push(name)
    }
     catch let e {
        var e = UTSError(e)
        if (UTSiOS.instanceof(e, UTSError.self)) {
            result.failed.push("""
\(name):\n\((e as! UTSError).message)
""")
        } else {
            result.failed.push("""
\(name):\n\(e)
""")
        }
    }
    result.total++
}
public func expect<T>(_ value: T) -> Matchers<T> {
    return Matchers(value)
}
public func expectNumber(_ value: NSNumber) -> NumberMatchers {
    return NumberMatchers(value)
}
public func testArray() -> Result {
    return describe("Array", {
    () -> Void in
    test("constructor", {
    () -> Void in
    var a1: [NSNumber] = [
        1,
        2,
        3
    ]
    var a2 = [
        1,
        "2",
        3
    ]
    console.log(a1, " at uni_modules/uts-tests/utssdk/Array.uts:13")
    console.log(a2, " at uni_modules/uts-tests/utssdk/Array.uts:14")
    expect(a1).toEqual([
        1,
        2,
        3
    ])
    expect(a2).toEqual([
        1 as! NSNumber,
        "2",
        3 as! NSNumber
    ])
    var a3 = Array.init(elements: 1, 2, 3)
    })
    test("equals", {
    () -> Void in
    var a1: [NSNumber] = [
        1,
        2,
        3
    ]
    var a2: [NSNumber] = [
        1,
        2,
        3
    ]
    var equalsRet = (a1 == a2)
    console.log(equalsRet, " at uni_modules/uts-tests/utssdk/Array.uts:38")
    expect(equalsRet).toEqual(true)
    })
    test("convert-native", {
    () -> Void in
    })
    test("length", {
    () -> Void in
    var arr = [
        "shoes",
        "shirts",
        "socks",
        "sweaters"
    ]
    console.log(arr.length, " at uni_modules/uts-tests/utssdk/Array.uts:71")
    console.log(arr[1], " at uni_modules/uts-tests/utssdk/Array.uts:72")
    console.log(arr[1], " at uni_modules/uts-tests/utssdk/Array.uts:73")
    var numbers = [
        1,
        2,
        3,
        4,
        5
    ] as! [NSNumber]
    if (numbers.length > 3) {
        numbers.length = 3
    }
    expect(numbers.length).toEqual(3)
    expect(numbers).toEqual([
        1,
        2,
        3
    ])
    expect(0).toEqual(0)
    })
    test("concat", {
    () -> Void in
    var ret = [
        "a",
        "b",
        "c"
    ].concat([
        "d",
        "e",
        "f"
    ])
    console.log(ret, " at uni_modules/uts-tests/utssdk/Array.uts:94")
    var ret1 = [
        1,
        2,
        3
    ].concat([
        4,
        5,
        6
    ])
    console.log(ret1, " at uni_modules/uts-tests/utssdk/Array.uts:96")
    var ret2 = [
        ""
    ].concat([
        ""
    ])
    console.log(ret2, " at uni_modules/uts-tests/utssdk/Array.uts:98")
    var num1: [NSNumber] = [
        1,
        2,
        3
    ]
    var num2: [NSNumber] = [
        4,
        5,
        6
    ]
    var num3: [NSNumber] = [
        7,
        8,
        9
    ]
    var numbers = num1.concat(num2, num3)
    console.log(numbers, " at uni_modules/uts-tests/utssdk/Array.uts:104")
    expect(numbers).toEqual([
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9
    ])
    expect(ret).toEqual([
        "a",
        "b",
        "c",
        "d",
        "e",
        "f"
    ])
    expect(ret1).toEqual([
        1,
        2,
        3,
        4,
        5,
        6
    ])
    expect(ret2).toEqual([
        "",
        ""
    ])
    })
    test("copyWithin", {
    () -> Void in
    var arr = [
        "a",
        "b",
        "c",
        "d",
        "e"
    ]
    var ret1 = arr.copyWithin(0, 3, 4)
    console.log(ret1, " at uni_modules/uts-tests/utssdk/Array.uts:117")
    expect(ret1).toEqual([
        "d",
        "b",
        "c",
        "d",
        "e"
    ])
    expect(arr.copyWithin(1, 3)).toEqual([
        "d",
        "d",
        "e",
        "d",
        "e"
    ])
    var arr2: [NSNumber] = [
        1,
        2,
        3,
        4,
        5
    ]
    expect(arr2.copyWithin(-2)).toEqual([
        1,
        2,
        3,
        1,
        2
    ])
    expect(arr2.copyWithin(-2, -3, -1)).toEqual([
        1,
        2,
        3,
        3,
        1
    ])
    })
    test("every", {
    () -> Void in
    var isBelowThreshold = {
    (_ currentValue: NSNumber) -> Bool in
    return currentValue < 40
    }
    var array1 = [
        1,
        30,
        39,
        29,
        10,
        13
    ] as! [NSNumber]
    console.log(array1.every(isBelowThreshold), " at uni_modules/uts-tests/utssdk/Array.uts:129")
    var array2 = [
        1,
        30,
        39,
        29,
        10,
        13,
        41
    ] as! [NSNumber]
    console.log(array2.every(isBelowThreshold), " at uni_modules/uts-tests/utssdk/Array.uts:132")
    var array3 = [
        1,
        2,
        3
    ] as! [NSNumber]
    array3.every({
    (element: NSNumber, index: NSNumber, array: [NSNumber]) -> Bool in
    console.log(array[index], " at uni_modules/uts-tests/utssdk/Array.uts:136")
    return true
    })
    array3.every({
    (element: NSNumber, index: NSNumber, array: [NSNumber]) -> Bool in
    expect(array[index]).toEqual(element)
    return true
    })
    expect(array1.every(isBelowThreshold)).toEqual(true)
    expect(array2.every(isBelowThreshold)).toEqual(false)
    })
    test("fill", {
    () -> Void in
    var array1 = [
        1,
        2,
        3,
        4
    ] as! [NSNumber]
    var ret1 = array1.fill(0, 2, 4)
    console.log(ret1, " at uni_modules/uts-tests/utssdk/Array.uts:152")
    expect(ret1).toEqual([
        1,
        2,
        0,
        0
    ])
    expect(array1.fill(5, 1)).toEqual([
        1,
        5,
        5,
        5
    ])
    expect(array1.fill(6)).toEqual([
        6,
        6,
        6,
        6
    ])
    var array2 = [
        1,
        2,
        3
    ] as! [NSNumber]
    expect(array2.fill(4)).toEqual([
        4,
        4,
        4
    ])
    var array3 = [
        0,
        0
    ] as! [NSNumber]
    expect(array3.fill(1, nil)).toEqual([
        1,
        1
    ])
    expect(array3.fill(1, 0, 1.5)).toEqual([
        1,
        1
    ])
    })
    test("filter", {
    () -> Void in
    var words = [
        "spray",
        "limit",
        "elite",
        "exuberant",
        "destruction",
        "present"
    ] as! [String]
    var result = words.filter({
    (_ word: String) -> Bool in
    return word.length > 6
    })
    console.log(result, " at uni_modules/uts-tests/utssdk/Array.uts:167")
    var array1 = [
        -3,
        -2,
        -1,
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13
    ] as! [NSNumber]
    var isPrime = array1.filter({
    (_ num: NSNumber) -> Bool in
    do {
        var i: NSNumber = 2
        while(num > i){
            if (num % i == 0) {
                return false
            }
            i++
        }
    }
    return num > 1
    })
    console.log(isPrime, " at uni_modules/uts-tests/utssdk/Array.uts:179")
    var array2 = [
        1,
        2,
        3
    ] as! [NSNumber]
    array2.filter({
    (element: NSNumber, index: NSNumber, array: [NSNumber]) -> Bool in
    console.log(array[index], " at uni_modules/uts-tests/utssdk/Array.uts:183")
    return true
    })
    array2.filter({
    (element: NSNumber, index: NSNumber, array: [NSNumber]) -> Bool in
    expect(array[index]).toEqual(element)
    return true
    })
    expect(result).toEqual([
        "exuberant",
        "destruction",
        "present"
    ])
    expect(isPrime).toEqual([
        2,
        3,
        5,
        7,
        11,
        13
    ])
    })
    test("find", {
    () -> Void in
    var array1 = [
        5,
        12,
        8,
        130,
        44
    ] as! [NSNumber]
    var found1 = array1.find({
    (_ element: NSNumber) -> Bool in
    return element > 10
    })
    console.log(found1, " at uni_modules/uts-tests/utssdk/Array.uts:198")
    expect(found1).toEqual(12)
    var array3 = [
        5,
        12,
        8,
        130,
        44
    ] as! [NSNumber]
    var found2 = array3.find({
    (_ element: NSNumber, _ index: NSNumber) -> Bool in
    return element < 5
    })
    console.log(found2, " at uni_modules/uts-tests/utssdk/Array.uts:204")
    expect(found2).toEqual(nil)
    var array2 = [
        1,
        2,
        3
    ] as! [NSNumber]
    array2.find({
    (element: NSNumber, index: NSNumber, array: [NSNumber]) -> Bool in
    console.log(array[index], " at uni_modules/uts-tests/utssdk/Array.uts:210")
    return true
    })
    array2 = [
        1,
        2,
        3
    ]
    array2.find({
    (element: NSNumber, index: NSNumber, array: [NSNumber]) -> Bool in
    expect(array[index]).toEqual(element)
    return true
    })
    })
    test("findIndex", {
    () -> Void in
    var array1 = [
        5,
        12,
        8,
        130,
        44
    ] as! [NSNumber]
    var isLargeNumber = {
    (_ element: NSNumber, _ index: NSNumber) -> Bool in
    return element > 13
    }
    console.log(isLargeNumber, " at uni_modules/uts-tests/utssdk/Array.uts:224")
    var array2 = [
        10,
        11,
        12
    ] as! [NSNumber]
    console.log(array2.findIndex(isLargeNumber), " at uni_modules/uts-tests/utssdk/Array.uts:227")
    var array3 = [
        1,
        2,
        3
    ] as! [NSNumber]
    array3.findIndex({
    (element: NSNumber, index: NSNumber, array: [NSNumber]) -> Bool in
    console.log(array[index], " at uni_modules/uts-tests/utssdk/Array.uts:231")
    return true
    })
    expect(array2.findIndex(isLargeNumber)).toEqual(-1)
    expect(array1.findIndex(isLargeNumber)).toEqual(3)
    array3.findIndex({
    (element: NSNumber, index: NSNumber, array: [NSNumber]) -> Bool in
    expect(array[index]).toEqual(element)
    return true
    })
    })
    test("flat", {
    () -> Void in
    var arr1 = [
        0,
        1,
        2,
        [
            3,
            4
        ]
    ] as! [Any]
    expect(arr1.flat()).toEqual([
        0,
        1,
        2,
        3,
        4
    ])
    var arr2 = [
        0,
        1,
        2,
        [
            [
                [
                    3,
                    4
                ]
            ]
        ]
    ] as! [Any]
    expect(arr2.flat(2)).toEqual([
        0,
        1,
        2,
        [
            3,
            4
        ]
    ])
    var arr3 = [
        1,
        2,
        [
            3,
            4,
            [
                5,
                6
            ]
        ]
    ] as! [Any]
    expect(arr3.flat(2)).toEqual([
        1,
        2,
        3,
        4,
        5,
        6
    ])
    })
    test("forEach", {
    () -> Void in
    var array1 = [
        "a",
        "b",
        "c"
    ] as! [String]
    array1.forEach({
    (element) -> Void in
    console.log(element, " at uni_modules/uts-tests/utssdk/Array.uts:253")
    })
    var items = [
        "item1",
        "item2",
        "item3"
    ] as! [String]
    var copyItems: [String] = []
    items.forEach({
    (item: String) -> Void in
    copyItems.push(item)
    })
    console.log(copyItems, " at uni_modules/uts-tests/utssdk/Array.uts:262")
    array1.forEach({
    (element: String, index: NSNumber) -> Void in
    expect(array1[index]).toEqual(element)
    })
    expect(copyItems).toEqual(items)
    })
    test("includes", {
    () -> Void in
    var array1 = [
        1,
        2,
        3
    ] as! [NSNumber]
    console.log(array1.includes(2), " at uni_modules/uts-tests/utssdk/Array.uts:272")
    expect(array1.includes(2)).toEqual(true)
    var pets = [
        "cat",
        "dog",
        "bat"
    ] as! [String]
    expect(pets.includes("cat")).toEqual(true)
    expect(pets.includes("at")).toEqual(false)
    var array2 = [
        "a",
        "b",
        "c"
    ] as! [String]
    expect(array2.includes("c", 3)).toEqual(false)
    expect(array2.includes("c", 100)).toEqual(false)
    class P : UTSObject, IUTSSourceMap, Codable {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("P", "uni_modules/uts-tests/utssdk/Array.uts", 230, 18)
        }
        var x: NSNumber!
        var y: NSNumber!
        public subscript(_ key: String) -> Any? {
            get {
                return utsSubscriptGetValue(key)
            }
            set {
                switch(key){
                    case "x":
                        self.x = try! utsSubscriptCheckValue(newValue)
                    case "y":
                        self.y = try! utsSubscriptCheckValue(newValue)
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.x = obj["x"] as! NSNumber
            self.y = obj["y"] as! NSNumber
        }
        enum CodingKeys: String, CodingKey { case x; case y }
        required public init(from decoder: Decoder) throws {
            var container = try decoder.container(keyedBy: CodingKeys.self)
            self.x = try container.decode(NSNumber.self, forKey: .x, decoder)
            self.y = try container.decode(NSNumber.self, forKey: .y, decoder)
        }
        func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(x, forKey: .x, encoder)
            try container.encode(y, forKey: .y, encoder)
        }
    }
    var s = UTSiOS.consoleDebugError(JSON.parse(JSON.stringify([
        UTSJSONObject([
            "x": 0 as NSNumber,
            "y": 0 as NSNumber
        ])
    ])!, [P].self), " at uni_modules/uts-tests/utssdk/Array.uts:234") as! [P]
    s[0].x += 0
    var clearList = s.map({
    (_ v: P, _ index: NSNumber, _ _a) -> NSNumber in
    return v.x
    })
    expect(clearList.includes(0)).toEqual(true)
    })
    test("of-1", {
    () -> Void in
    var a1 = Array.of("foo", 2, "bar", true)
    var a2 = Array.of()
    console.log(a1, a2, " at uni_modules/uts-tests/utssdk/Array.uts:305")
    class User : UTSObject, IUTSSourceMap, Codable {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("User", "uni_modules/uts-tests/utssdk/Array.uts", 243, 18)
        }
        var id: NSNumber!
        var name: String!
        public subscript(_ key: String) -> Any? {
            get {
                return utsSubscriptGetValue(key)
            }
            set {
                switch(key){
                    case "id":
                        self.id = try! utsSubscriptCheckValue(newValue)
                    case "name":
                        self.name = try! utsSubscriptCheckValue(newValue)
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.id = obj["id"] as! NSNumber
            self.name = obj["name"] as! String
        }
        enum CodingKeys: String, CodingKey { case id; case name }
        required public init(from decoder: Decoder) throws {
            var container = try decoder.container(keyedBy: CodingKeys.self)
            self.id = try container.decode(NSNumber.self, forKey: .id, decoder)
            self.name = try container.decode(String.self, forKey: .name, decoder)
        }
        func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(id, forKey: .id, encoder)
            try container.encode(name, forKey: .name, encoder)
        }
    }
    var u1 = User(UTSJSONObject([
        "id": 1001 as NSNumber,
        "name": "张三"
    ]))
    var a3 = Array.of("aaa", false, u1)
    expect(a1).toEqual([
        "foo",
        2,
        "bar",
        true
    ])
    expect(a2).toEqual([])
    })
    test("from", {
    () -> Void in
    var s1 = UTSSet()
    s1.add("张三")
    s1.add("李四")
    var a4 = Array.from(s1)
    expect(a4).toEqual([
        "张三",
        "李四"
    ])
    })
    test("fromAsync", {
    () -> Void in
    })
    test("indexOf", {
    () -> Void in
    var raw: UTSJSONObject = UTSJSONObject([
    ], UTSSourceMapPosition("raw", "uni_modules/uts-tests/utssdk/Array.uts", 265, 17))
    var arr = Array<UTSJSONObject>()
    arr.push(UTSJSONObject([:]))
    arr.push(UTSJSONObject([:]))
    arr.push(raw)
    expect(arr.indexOf(raw)).toEqual(2)
    var beasts = [
        "ant",
        "bison",
        "camel",
        "duck",
        "bison"
    ] as! [String]
    console.log(beasts.indexOf("bison"), " at uni_modules/uts-tests/utssdk/Array.uts:454")
    console.log(beasts.indexOf("bison", 2), " at uni_modules/uts-tests/utssdk/Array.uts:457")
    console.log(beasts.indexOf("giraffe"), " at uni_modules/uts-tests/utssdk/Array.uts:459")
    expect(beasts.indexOf("bison")).toEqual(1)
    expect(beasts.indexOf("bison", 2)).toEqual(4)
    expect(beasts.indexOf("giraffe")).toEqual(-1)
    var indices: [NSNumber] = []
    var array = [
        "a",
        "b",
        "a",
        "c",
        "a",
        "d"
    ] as! [String]
    var element = "a"
    var idx = array.indexOf(element)
    while(idx != -1){
        indices.push(idx)
        idx = array.indexOf(element, idx + 1)
    }
    expect(indices).toEqual([
        0,
        2,
        4
    ])
    })
    test("join", {
    () -> Void in
    var elements = [
        "Fire",
        "Air",
        "Water"
    ] as! [String]
    var ret1 = elements.join()
    var ret2 = elements.join("")
    var ret3 = elements.join("-")
    expect(ret1).toEqual("Fire,Air,Water")
    expect(ret2).toEqual("FireAirWater")
    expect(ret3).toEqual("Fire-Air-Water")
    })
    test("lastIndexOf", {
    () -> Void in
    var raw: UTSJSONObject = UTSJSONObject([
    ], UTSSourceMapPosition("raw", "uni_modules/uts-tests/utssdk/Array.uts", 303, 17))
    var arr = Array<UTSJSONObject>()
    arr.push(UTSJSONObject([:]))
    arr.push(UTSJSONObject([:]))
    arr.push(raw)
    expect(arr.lastIndexOf(raw)).toEqual(2)
    var animals = [
        "Dodo",
        "Tiger",
        "Penguin",
        "Dodo"
    ] as! [String]
    console.log(animals.lastIndexOf("Dodo"), " at uni_modules/uts-tests/utssdk/Array.uts:499")
    console.log(animals.lastIndexOf("Tiger"), " at uni_modules/uts-tests/utssdk/Array.uts:500")
    expect(animals.lastIndexOf("Dodo")).toEqual(3)
    expect(animals.lastIndexOf("Tiger")).toEqual(1)
    var array = [
        2,
        5,
        9,
        2
    ] as! [NSNumber]
    var index = array.lastIndexOf(2)
    expect(index).toEqual(3)
    index = array.lastIndexOf(7)
    expect(index).toEqual(-1)
    index = array.lastIndexOf(2, 3)
    expect(index).toEqual(3)
    index = array.lastIndexOf(2, 2)
    expect(index).toEqual(0)
    })
    test("map", {
    () -> Void in
    var array1 = [
        1,
        4,
        9,
        16
    ] as! [NSNumber]
    var map1 = array1.map({
    (_ x: NSNumber) -> NSNumber in
    return x * 2
    })
    console.log(map1, " at uni_modules/uts-tests/utssdk/Array.uts:523")
    var numbers = [
        1,
        4,
        9
    ] as! [NSNumber]
    var roots = numbers.map({
    (_ num: NSNumber) -> NSNumber in
    return num + 1
    })
    var array2 = [
        1,
        2,
        3
    ] as! [NSNumber]
    array2.map({
    (element: NSNumber, index: NSNumber, array: [NSNumber]) -> Void in
    console.log(array[index], " at uni_modules/uts-tests/utssdk/Array.uts:531")
    })
    array2.map({
    (element: NSNumber, index: NSNumber, array: [NSNumber]) -> Void in
    expect(array[index]).toEqual(element)
    })
    expect(map1).toEqual([
        2,
        8,
        18,
        32
    ])
    expect(numbers).toEqual([
        1,
        4,
        9
    ])
    expect(roots).toEqual([
        2,
        5,
        10
    ])
    })
    test("pop", {
    () -> Void in
    var plants = [
        "broccoli",
        "cauliflower",
        "cabbage",
        "kale",
        "tomato"
    ] as! [String]
    var ret1 = plants.pop()
    console.log(ret1, " at uni_modules/uts-tests/utssdk/Array.uts:545")
    console.log(plants, " at uni_modules/uts-tests/utssdk/Array.uts:546")
    expect(ret1).toEqual("tomato")
    expect(plants).toEqual([
        "broccoli",
        "cauliflower",
        "cabbage",
        "kale"
    ])
    plants.pop()
    expect(plants).toEqual([
        "broccoli",
        "cauliflower",
        "cabbage"
    ])
    })
    test("push", {
    () -> Void in
    var animals = [
        "pigs",
        "goats",
        "sheep"
    ] as! [String]
    var count = animals.push("cows")
    console.log(count, " at uni_modules/uts-tests/utssdk/Array.uts:558")
    console.log(animals, " at uni_modules/uts-tests/utssdk/Array.uts:559")
    expect(count).toEqual(4)
    expect(animals).toEqual([
        "pigs",
        "goats",
        "sheep",
        "cows"
    ])
    animals.push("chickens", "cats", "dogs")
    expect(animals).toEqual([
        "pigs",
        "goats",
        "sheep",
        "cows",
        "chickens",
        "cats",
        "dogs"
    ])
    })
    test("reduce", {
    () -> Void in
    var array1 = [
        1,
        2,
        3,
        4
    ] as! [NSNumber]
    var initialValue: NSNumber = 0
    var sumWithInitial = array1.reduce({
    (_ previousValue: NSNumber, _ currentValue: NSNumber) -> NSNumber in
    return previousValue + currentValue
    }, initialValue)
    console.log(sumWithInitial, " at uni_modules/uts-tests/utssdk/Array.uts:575")
    expect(sumWithInitial).toEqual(10)
    })
    test("shift", {
    () -> Void in
    var array1: [NSNumber] = [
        1,
        2,
        3
    ]
    var firstElement = array1.shift()
    console.log(array1, " at uni_modules/uts-tests/utssdk/Array.uts:585")
    console.log(firstElement, " at uni_modules/uts-tests/utssdk/Array.uts:587")
    expect(firstElement).toEqual(1)
    expect(array1).toEqual([
        2,
        3
    ])
    })
    test("slice", {
    () -> Void in
    var animals = [
        "ant",
        "bison",
        "camel",
        "duck",
        "elephant"
    ]
    console.log(animals.slice(2), " at uni_modules/uts-tests/utssdk/Array.uts:596")
    console.log(animals.slice(2, 4), " at uni_modules/uts-tests/utssdk/Array.uts:599")
    console.log(animals.slice(1, 5), " at uni_modules/uts-tests/utssdk/Array.uts:602")
    console.log(animals.slice(-2), " at uni_modules/uts-tests/utssdk/Array.uts:605")
    console.log(animals.slice(2, -1), " at uni_modules/uts-tests/utssdk/Array.uts:608")
    console.log(animals.slice(), " at uni_modules/uts-tests/utssdk/Array.uts:611")
    expect(animals.slice(2)).toEqual([
        "camel",
        "duck",
        "elephant"
    ])
    expect(animals.slice(2, 4)).toEqual([
        "camel",
        "duck"
    ])
    expect(animals.slice(1, 5)).toEqual([
        "bison",
        "camel",
        "duck",
        "elephant"
    ])
    expect(animals.slice(-2)).toEqual([
        "duck",
        "elephant"
    ])
    expect(animals.slice(2, -1)).toEqual([
        "camel",
        "duck"
    ])
    expect(animals.slice()).toEqual([
        "ant",
        "bison",
        "camel",
        "duck",
        "elephant"
    ])
    })
    test("some", {
    () -> Void in
    var array = [
        1,
        2,
        3,
        4,
        5
    ] as! [NSNumber]
    var even = {
    (_ element: NSNumber) -> Bool in
    return element % 2 == 0
    }
    console.log(array.some(even), " at uni_modules/uts-tests/utssdk/Array.uts:625")
    expect(array.some(even)).toEqual(true)
    var isBiggerThan10 = {
    (_ element: NSNumber) -> Bool in
    return element > 10
    }
    expect([
        2,
        5,
        8,
        1,
        4
    ].some(isBiggerThan10)).toEqual(false)
    expect([
        12,
        5,
        8,
        1,
        4
    ].some(isBiggerThan10)).toEqual(true)
    })
    test("splice", {
    () -> Void in
    var months = [
        "Jan",
        "March",
        "April",
        "June"
    ] as! [String]
    months.splice(1, 0, "Feb")
    console.log(months, " at uni_modules/uts-tests/utssdk/Array.uts:637")
    expect(months).toEqual([
        "Jan",
        "Feb",
        "March",
        "April",
        "June"
    ])
    months.splice(4, 1, "May")
    expect(months).toEqual([
        "Jan",
        "Feb",
        "March",
        "April",
        "May"
    ])
    })
    test("sort", {
    () -> Void in
    var months = [
        "March",
        "Jan",
        "Feb",
        "Dec"
    ]
    months.sort()
    console.log(months, " at uni_modules/uts-tests/utssdk/Array.uts:648")
    expect(months).toEqual([
        "Dec",
        "Feb",
        "Jan",
        "March"
    ])
    var array1: [NSNumber] = [
        1,
        30,
        4,
        21,
        100000
    ]
    array1.sort()
    expect(array1).toEqual([
        1,
        100000,
        21,
        30,
        4
    ])
    var array2: [NSNumber] = [
        5,
        1,
        4,
        2,
        3
    ]
    array2.sort({
    (a, b) -> NSNumber in
    return a - b
    })
    expect(array2).toEqual([
        1,
        2,
        3,
        4,
        5
    ])
    var array4 = [
        UTSJSONObject([
            "name": "John",
            "age": 24 as NSNumber
        ]),
        UTSJSONObject([
            "name": "Sarah",
            "age": 19 as NSNumber
        ]),
        UTSJSONObject([
            "name": "Bob",
            "age": 27 as NSNumber
        ]),
        UTSJSONObject([
            "name": "Alice",
            "age": 21 as NSNumber
        ])
    ] as! [UTSJSONObject]
    array4.sort({
    (a, b) -> NSNumber in
    return (a["age"] as! NSNumber) - (b["age"] as! NSNumber)
    })
    var arr = array4.map({
    (_ value: UTSJSONObject) -> NSNumber in
    return value["age"] as! NSNumber
    })
    expect(arr).toEqual([
        19,
        21,
        24,
        27
    ])
    })
    test("unshift", {
    () -> Void in
    var array1: [NSNumber] = [
        1,
        2,
        3
    ]
    var ret1 = array1.unshift(4, 5)
    console.log(ret1, " at uni_modules/uts-tests/utssdk/Array.uts:690")
    console.log(array1, " at uni_modules/uts-tests/utssdk/Array.uts:693")
    expect(ret1).toEqual(5)
    expect(array1).toEqual([
        4,
        5,
        1,
        2,
        3
    ])
    })
    test("toString", {
    () -> Void in
    var array1 = [
        1,
        2,
        3
    ] as! [NSNumber]
    console.log(array1.toString(), " at uni_modules/uts-tests/utssdk/Array.uts:702")
    expect(array1.toString()).toEqual("1,2,3")
    var array2 = Array<String>()
    array2.push("a")
    array2.push("b")
    array2.push("c")
    expect(array2.toString()).toEqual("a,b,c")
    })
    test("reverse", {
    () -> Void in
    })
    test("reduceRight", {
    () -> Void in
    var array1 = [
        [
            0,
            1
        ],
        [
            2,
            3
        ],
        [
            4,
            5
        ]
    ] as! [[NSNumber]]
    var result1 = array1.reduceRight({
    (_ accumulator: [NSNumber], _ currentValue: [NSNumber]) -> [NSNumber] in
    return accumulator.concat(currentValue)
    })
    console.log(result1, " at uni_modules/uts-tests/utssdk/Array.uts:726")
    var array2 = [
        1,
        2,
        3,
        4
    ] as! [NSNumber]
    var result2 = array2.reduceRight({
    (_ acc: NSNumber, _ cur: NSNumber, _ index: NSNumber, _ array: [NSNumber]) -> NSNumber in
    return acc + cur
    })
    console.log(result2, " at uni_modules/uts-tests/utssdk/Array.uts:734")
    var result3 = array2.reduceRight({
    (_ acc: NSNumber, _ cur: NSNumber) -> NSNumber in
    return acc + cur
    }, 5)
    console.log(result3, " at uni_modules/uts-tests/utssdk/Array.uts:738")
    expect(result3).toEqual(15)
    expect(result1).toEqual([
        4,
        5,
        2,
        3,
        0,
        1
    ])
    result2 = array2.reduceRight({
    (acc: NSNumber, cur: NSNumber, index: NSNumber, array: [NSNumber]) -> NSNumber in
    expect(array[index]).toEqual(cur)
    return acc + cur
    })
    expect(result2).toEqual(10)
    })
    test("flatMap", {
    () -> Void in
    var arr = [
        1,
        2,
        3
    ] as! [NSNumber]
    var result = arr.flatMap({
    (_ x: NSNumber) -> [NSNumber] in
    return [
        x,
        x * 2
    ]
    })
    expect(result).toEqual([
        1,
        2,
        2,
        4,
        3,
        6
    ])
    var arr1 = [
        1,
        2,
        3,
        4
    ] as! [NSNumber]
    var result1 = arr1.flatMap({
    (_ num: NSNumber, _ index: NSNumber, _ array: [NSNumber]) -> [NSNumber] in
    expect(array[index]).toEqual(num)
    if (num % 2 == 0) {
        return [
            num * 2
        ]
    }
    return []
    })
    expect(result1).toEqual([
        4,
        8
    ])
    })
    test("entries", {
    () -> Void in
    })
    test("keys", {
    () -> Void in
    })
    test("isArray", {
    () -> Void in
    console.log(Array.isArray([
        1,
        3,
        5
    ]), " at uni_modules/uts-tests/utssdk/Array.uts:791")
    console.log(Array.isArray("[]"), " at uni_modules/uts-tests/utssdk/Array.uts:794")
    console.log(Array.isArray(Array.init(elements: 5)), " at uni_modules/uts-tests/utssdk/Array.uts:797")
    })
    test("sample", {
    () -> Void in
    var fruits = [
        "Apple",
        "Banana"
    ]
    console.log(fruits.length, " at uni_modules/uts-tests/utssdk/Array.uts:809")
    var first = fruits[0]
    console.log(first, " at uni_modules/uts-tests/utssdk/Array.uts:814")
    var last = fruits[fruits.length - 1]
    console.log(last, " at uni_modules/uts-tests/utssdk/Array.uts:817")
    fruits.forEach({
    (item, index: NSNumber, array) -> Void in
    console.log(item, index, " at uni_modules/uts-tests/utssdk/Array.uts:822")
    })
    var newLength = fruits.push("Orange")
    console.log(newLength, " at uni_modules/uts-tests/utssdk/Array.uts:831")
    var lastE = fruits.pop()
    console.log(lastE, " at uni_modules/uts-tests/utssdk/Array.uts:837")
    var firstE = fruits.shift()
    console.log(firstE, " at uni_modules/uts-tests/utssdk/Array.uts:842")
    newLength = fruits.unshift("Strawberry")
    console.log(newLength, " at uni_modules/uts-tests/utssdk/Array.uts:847")
    fruits.push("Mango")
    var pos = fruits.indexOf("Banana")
    var removedItem = fruits.splice(pos, 1)
    console.log(removedItem, " at uni_modules/uts-tests/utssdk/Array.uts:860")
    var vegetables = [
        "Cabbage",
        "Turnip",
        "Radish",
        "Carrot"
    ]
    console.log(vegetables, " at uni_modules/uts-tests/utssdk/Array.uts:866")
    pos = 1
    var n: NSNumber = 2
    var removedItems = vegetables.splice(pos, n)
    console.log(vegetables, " at uni_modules/uts-tests/utssdk/Array.uts:873")
    console.log(removedItems, " at uni_modules/uts-tests/utssdk/Array.uts:875")
    var shallowCopy = fruits.slice()
    console.log(shallowCopy, " at uni_modules/uts-tests/utssdk/Array.uts:881")
    var array = [
        "a",
        "b",
        "c"
    ]
    array.forEach({
    (element) -> Void in
    console.log(element, " at uni_modules/uts-tests/utssdk/Array.uts:887")
    })
    array = [
        "a",
        "b",
        "c"
    ]
    var index: NSNumber = 0
    while(index < array.length){
        console.log(array[index], " at uni_modules/uts-tests/utssdk/Array.uts:896")
        array.pop()
        index += 1
    }
    var b = Array<NSNumber>()
    do {
        var i: NSNumber = 0
        while(i < 20){
            b.push(0)
            i++
        }
    }
    })
    })
}
public func getPastTwoYearsDates(_ limit: NSNumber) -> [String] {
    var dates: [String] = []
    var endDate = Date.init("2024-12-10")
    endDate.setDate(endDate.getDate() - 1)
    endDate.setHours(0)
    var startDate = Date.init(endDate.getTime())
    if (limit == 1) {
        startDate.setMonth(startDate.getMonth() - 1)
    } else {
        startDate.setMonth(startDate.getMonth() - 10)
    }
    var currentDate = Date.init(startDate.getTime())
    while(currentDate.getTime() <= endDate.getTime()){
        dates.push(formatDate(currentDate))
        currentDate.setDate(currentDate.getDate() + 1)
    }
    return dates
}
public func formatDate(_ date: Date) -> String {
    var year = date.getFullYear()
    var month = (date.getMonth() + 1).toString().padStart(2, "0")
    var day = date.getDate().toString().padStart(2, "0")
    return """
\(year)-\(month)-\(day)
"""
}
public func testDate() -> Result {
    return describe("Date", {
    () -> Void in
    test("now", {
    () -> Void in
    var start = Date.now()
    console.log("starting timer...", " at uni_modules/uts-tests/utssdk/Date.uts:54")
    setTimeout({
    () -> Void in
    var millis = Date.now() - start
    console.log("""
seconds elapsed = \(Math.floor(millis / 1000))
""", " at uni_modules/uts-tests/utssdk/Date.uts:58")
    }, 2000)
    setTimeout({
    () -> Void in
    var millis = Date.now() - start
    var secondsElapsed = Math.floor(millis / 1000)
    expect(secondsElapsed).toEqual(2)
    }, 2000)
    })
    test("Date-speed", {
    () -> Void in
    var startMill = Date.now()
    var dateList = getPastTwoYearsDates(1)
    var dateStrings = [
        "Dec 25, 1995",
        "01 Jan 1970 00:00:00 GMT",
        "1995-12-17T03:24:00",
        "December 17, 1995 03:24:00",
        "December 17, 95 03:24:00",
        "March 13, 08 04:20",
        "July 20, 69 20:17:40 GMT+00:00",
        "December 31, 1975, 23:15:30 GMT+11:00",
        "2023/08/13 12:35:54",
        "1995-02-14",
        "2024-01-09 22:00:00",
        "2024/5/1",
        "2024/5/1 00:00:00",
        "2024-05-01 00:00",
        "2024/05/01 00:00",
        "2024-5-1 00:00",
        "Oct 31, 2020",
        "15 Apr 1985 14:30:00 GMT",
        "2020-05-20T15:30:45",
        "November 5, 2005 08:45:30",
        "September 9, 99 17:20:00",
        "August 8, 07 12:00 GMT+05:30",
        "January 1, 2023, 00:00:00 GMT-08:00",
        "2008/07/15 18:20:55",
        "2025-12-24 23:59:59",
        "2023-09-01T00:00:00Z",
        "March 21, 2022 09:45:30 GMT+02:00",
        "May 5, 85 05:05:05 GMT-12:00",
        "April 30, 1999, 19:20:21 GMT+09:00",
        "2030-07-04 18:30:00"
    ] as! [String]
    var hitDate: [Date] = []
    for perDate in resolveUTSValueIterator(dateList){
        var perDateObj = Date.init(perDate)
        for dateStr in resolveUTSValueIterator(dateStrings){
            var perNewDate = Date.init(dateStr)
            if (perNewDate.getDate() == perDateObj.getDate()) {
                hitDate.push(perNewDate)
            }
        }
    }
    console.log(hitDate.length, " at uni_modules/uts-tests/utssdk/Date.uts:126")
    var diffMill = Date.now() - startMill
    expect(diffMill < 2000).toEqual(true)
    var nextDateList: Array<Date> = []
    var dateList2 = getPastTwoYearsDates(2)
    for perDate in resolveUTSValueIterator(dateList2){
        var perDateObj = Date.init(perDate)
        nextDateList.push(perDateObj)
    }
    var startMill2 = Date.now()
    var diffMill2 = Date.now() - startMill2
    expect(diffMill2 < 200).toEqual(true)
    var startMill3 = Date.now()
    var millList: Array<String> = []
    for perDateObj in resolveUTSValueIterator(nextDateList){
        millList.push(perDateObj.toString())
    }
    console.log(millList.length, " at uni_modules/uts-tests/utssdk/Date.uts:154")
    var diffMill3 = Date.now() - startMill3
    expect(diffMill3 < 500).toEqual(true)
    var startMill4 = Date.now()
    var diffMill4 = Date.now() - startMill2
    expect(diffMill4 < 500).toEqual(true)
    var startMill5 = Date.now()
    console.log(millList.length, " at uni_modules/uts-tests/utssdk/Date.uts:177")
    var diffMill5 = Date.now() - startMill5
    expect(diffMill5 < 200).toEqual(true)
    })
    test("new Date", {
    () -> Void in
    var futureDate = Date.init()
    console.log(futureDate, " at uni_modules/uts-tests/utssdk/Date.uts:185")
    var date1 = Date.init("1992-02-02")
    console.log(date1.getTime(), " at uni_modules/uts-tests/utssdk/Date.uts:189")
    var date7 = Date.init(2016, 6, 6, 14, 6, 59, 1000)
    console.log(date7.getMinutes(), " at uni_modules/uts-tests/utssdk/Date.uts:193")
    expect(date7.getMinutes()).toEqual(7)
    expect(date1.getTime()).toEqual(696988800000)
    })
    test("valueOf", {
    () -> Void in
    var date1 = Date.init("December 17, 1995 03:24:00")
    console.log(date1.valueOf(), " at uni_modules/uts-tests/utssdk/Date.uts:271")
    expect(date1.valueOf()).toEqual(819141840000)
    var date2 = Date.init("1995-12-17T03:24:00")
    expect(date2.valueOf()).toEqual(819141840000)
    })
    test("parse", {
    () -> Void in
    var unixTimeZero = Date.parse("01 Jan 1970 00:00:00 GMT")
    console.log("Unix time zero:", unixTimeZero, " at uni_modules/uts-tests/utssdk/Date.uts:286")
    var javaScriptRelease = Date.parse("04 Dec 1995 00:12:00 GMT")
    console.log("JavaScript release:", javaScriptRelease, " at uni_modules/uts-tests/utssdk/Date.uts:289")
    expect(unixTimeZero).toEqual(0)
    expect(javaScriptRelease).toEqual(818035920000)
    })
    test("toTimeString", {
    () -> Void in
    var date1 = Date.init("01 Jan 1970 00:00:00 GMT")
    var date2 = Date.init("December 17, 1995 03:24:00")
    console.log(date1.toTimeString(), " at uni_modules/uts-tests/utssdk/Date.uts:300")
    })
    test("toXString", {
    () -> Void in
    })
    test("newDateTest", {
    () -> Void in
    })
    test("getDate", {
    () -> Void in
    var birthday = Date.init("August 19, 1975 23:15:30")
    var firstMillisecondDate = Date.init(2016, 6, 6)
    var previousMillisecondDate = Date.init(2016, 6, 6, 0, 0, 0, -1)
    var finalMillisecondDate = Date.init(2016, 6, 6, 23, 59, 59, 999)
    var subsequentMillisecondDate = Date.init(2016, 6, 6, 23, 59, 59, 1000)
    var firstMonthBoundaryDate = Date.init(2016, 1, 29)
    var previousMonthBoundaryDate = Date.init(2016, 1, 29, 0, 0, 0, -1)
    var finalMonthBoundaryDate = Date.init(2016, 1, 29, 23, 59, 59, 999)
    var subsequentMonthBoundaryDate = Date.init(2016, 1, 29, 23, 59, 59, 1000)
    console.log("Birthday date:", birthday.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:394")
    console.log("First millisecond date:", firstMillisecondDate.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:396")
    console.log("Previous millisecond date:", previousMillisecondDate.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:397")
    console.log("Final millisecond date:", finalMillisecondDate.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:398")
    console.log("Subsequent millisecond date:", subsequentMillisecondDate.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:399")
    console.log("First millisecond (month boundary) date:", firstMonthBoundaryDate.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:401")
    console.log("Previous millisecond (month boundary) date:", previousMonthBoundaryDate.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:402")
    console.log("Final millisecond (month boundary) date:", finalMonthBoundaryDate.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:403")
    console.log("Subsequent millisecond (month boundary) date:", subsequentMonthBoundaryDate.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:404")
    var parsedDate = Date.parse("2024-01-09 22:00:00")
    console.log("Parsed date:", parsedDate, " at uni_modules/uts-tests/utssdk/Date.uts:409")
    expect(birthday.getDate()).toEqual(19)
    expect(firstMillisecondDate.getDate()).toEqual(6)
    expect(previousMillisecondDate.getDate()).toEqual(5)
    expect(finalMillisecondDate.getDate()).toEqual(6)
    expect(subsequentMillisecondDate.getDate()).toEqual(7)
    expect(firstMonthBoundaryDate.getDate()).toEqual(29)
    expect(previousMonthBoundaryDate.getDate()).toEqual(28)
    expect(finalMonthBoundaryDate.getDate()).toEqual(29)
    expect(subsequentMonthBoundaryDate.getDate()).toEqual(1)
    expect(parsedDate).toEqual(1704808800000)
    })
    test("getDay", {
    () -> Void in
    var birthday = Date.init("August 19, 1975 23:15:30")
    var firstMillisecondDay = Date.init(2016, 6, 6)
    var previousMillisecondDay = Date.init(2016, 6, 6, 0, 0, 0, -1)
    var finalMillisecondDay = Date.init(2016, 6, 6, 23, 59, 59, 999)
    var subsequentMillisecondDay = Date.init(2016, 6, 6, 23, 59, 59, 1000)
    var firstWeekBoundaryDay = Date.init(2016, 6, 9)
    var previousWeekBoundaryDay = Date.init(2016, 6, 9, 0, 0, 0, -1)
    var finalWeekBoundaryDay = Date.init(2016, 6, 9, 23, 59, 59, 999)
    var subsequentWeekBoundaryDay = Date.init(2016, 6, 9, 23, 59, 59, 1000)
    console.log("Birthday day:", birthday.getDay(), " at uni_modules/uts-tests/utssdk/Date.uts:449")
    console.log("First millisecond day:", firstMillisecondDay.getDay(), " at uni_modules/uts-tests/utssdk/Date.uts:451")
    console.log("Previous millisecond day:", previousMillisecondDay.getDay(), " at uni_modules/uts-tests/utssdk/Date.uts:452")
    console.log("Final millisecond day:", finalMillisecondDay.getDay(), " at uni_modules/uts-tests/utssdk/Date.uts:453")
    console.log("Subsequent millisecond day:", subsequentMillisecondDay.getDay(), " at uni_modules/uts-tests/utssdk/Date.uts:454")
    console.log("First millisecond (week boundary) day:", firstWeekBoundaryDay.getDay(), " at uni_modules/uts-tests/utssdk/Date.uts:456")
    console.log("Previous millisecond (week boundary) day:", previousWeekBoundaryDay.getDay(), " at uni_modules/uts-tests/utssdk/Date.uts:457")
    console.log("Final millisecond (week boundary) day:", finalWeekBoundaryDay.getDay(), " at uni_modules/uts-tests/utssdk/Date.uts:458")
    console.log("Subsequent millisecond (week boundary) day:", subsequentWeekBoundaryDay.getDay(), " at uni_modules/uts-tests/utssdk/Date.uts:459")
    expect(birthday.getDay()).toEqual(2)
    expect(firstMillisecondDay.getDay()).toEqual(3)
    expect(previousMillisecondDay.getDay()).toEqual(2)
    expect(finalMillisecondDay.getDay()).toEqual(3)
    expect(subsequentMillisecondDay.getDay()).toEqual(4)
    expect(firstWeekBoundaryDay.getDay()).toEqual(6)
    expect(previousWeekBoundaryDay.getDay()).toEqual(5)
    expect(finalWeekBoundaryDay.getDay()).toEqual(6)
    expect(subsequentWeekBoundaryDay.getDay()).toEqual(0)
    })
    test("getFullYear", {
    () -> Void in
    var moonLanding = Date.init("July 20, 69 00:20:18")
    var firstMillisecondYear = Date.init(2016, 0)
    var previousMillisecondYear = Date.init(2016, 0, 1, 0, 0, 0, -1)
    var finalMillisecondYear = Date.init(2016, 11, 31, 23, 59, 59, 999)
    var subsequentMillisecondYear = Date.init(2016, 11, 31, 23, 59, 59, 1000)
    console.log("Moon landing year:", moonLanding.getFullYear(), " at uni_modules/uts-tests/utssdk/Date.uts:484")
    console.log("First millisecond year:", firstMillisecondYear.getFullYear(), " at uni_modules/uts-tests/utssdk/Date.uts:486")
    console.log("Previous millisecond year:", previousMillisecondYear.getFullYear(), " at uni_modules/uts-tests/utssdk/Date.uts:487")
    console.log("Final millisecond year:", finalMillisecondYear.getFullYear(), " at uni_modules/uts-tests/utssdk/Date.uts:488")
    console.log("Subsequent millisecond year:", subsequentMillisecondYear.getFullYear(), " at uni_modules/uts-tests/utssdk/Date.uts:489")
    expect(moonLanding.getFullYear()).toEqual(1969)
    expect(firstMillisecondYear.getFullYear()).toEqual(2016)
    expect(previousMillisecondYear.getFullYear()).toEqual(2015)
    expect(finalMillisecondYear.getFullYear()).toEqual(2016)
    expect(subsequentMillisecondYear.getFullYear()).toEqual(2017)
    })
    test("getHours", {
    () -> Void in
    var birthday = Date.init("March 13, 08 04:20")
    console.log("Birthday hours:", birthday.getHours(), " at uni_modules/uts-tests/utssdk/Date.uts:504")
    var date1 = Date.init(2016, 6, 6, 13)
    var date2 = Date.init(2016, 6, 6, 13, 0, 0, -1)
    var date3 = Date.init(2016, 6, 6, 13, 59, 59, 999)
    var date4 = Date.init(2016, 6, 6, 13, 59, 59, 1000)
    console.log("First millisecond hours:", date1.getHours(), " at uni_modules/uts-tests/utssdk/Date.uts:511")
    console.log("Previous millisecond hours:", date2.getHours(), " at uni_modules/uts-tests/utssdk/Date.uts:512")
    console.log("Final millisecond hours:", date3.getHours(), " at uni_modules/uts-tests/utssdk/Date.uts:513")
    console.log("Subsequent millisecond hours:", date4.getHours(), " at uni_modules/uts-tests/utssdk/Date.uts:514")
    expect(birthday.getHours()).toEqual(4)
    expect(date1.getHours()).toEqual(13)
    expect(date2.getHours()).toEqual(12)
    expect(date3.getHours()).toEqual(13)
    expect(date4.getHours()).toEqual(14)
    })
    test("getMilliseconds", {
    () -> Void in
    var moonLanding = Date.init("July 20, 69 00:20:18")
    moonLanding.setMilliseconds(123)
    expect(moonLanding.getMilliseconds()).toEqual(123)
    expect(Date.init(2016, 6, 6).getMilliseconds()).toEqual(0)
    expect(Date.init(2016, 6, 6, 0, 0, 0, -1).getMilliseconds()).toEqual(999)
    expect(Date.init(2016, 6, 6, 23, 59, 59, 999).getMilliseconds()).toEqual(999)
    expect(Date.init(2016, 6, 6, 23, 59, 59, 1000).getMilliseconds()).toEqual(0)
    })
    test("getMinutes", {
    () -> Void in
    var birthday = Date.init("March 13, 08 04:20")
    console.log("Birthday minutes:", birthday.getMinutes(), " at uni_modules/uts-tests/utssdk/Date.uts:542")
    var date1 = Date.init(2016, 6, 6, 14, 6)
    var date2 = Date.init(2016, 6, 6, 14, 6, 0, -1)
    var date3 = Date.init(2016, 6, 6, 14, 6, 59, 999)
    var date4 = Date.init(2016, 6, 6, 14, 6, 59, 1000)
    console.log("First millisecond minutes:", date1.getMinutes(), " at uni_modules/uts-tests/utssdk/Date.uts:549")
    console.log("Previous millisecond minutes:", date2.getMinutes(), " at uni_modules/uts-tests/utssdk/Date.uts:550")
    console.log("Final millisecond minutes:", date3.getMinutes(), " at uni_modules/uts-tests/utssdk/Date.uts:551")
    console.log("Subsequent millisecond minutes:", date4.getMinutes(), " at uni_modules/uts-tests/utssdk/Date.uts:552")
    expect(birthday.getMinutes()).toEqual(20)
    expect(date1.getMinutes()).toEqual(6)
    expect(date2.getMinutes()).toEqual(5)
    expect(date3.getMinutes()).toEqual(6)
    expect(date4.getMinutes()).toEqual(7)
    })
    test("getMonth", {
    () -> Void in
    var moonLanding = Date.init("July 20, 69 00:20:18")
    var firstMillisecondMonth = Date.init(2016, 6)
    var previousMillisecondMonth = Date.init(2016, 6, 0, 0, 0, 0, -1)
    var finalMillisecondMonth = Date.init(2016, 6, 31, 23, 59, 59, 999)
    var subsequentMillisecondMonth = Date.init(2016, 6, 31, 23, 59, 59, 1000)
    console.log("Moon landing month:", moonLanding.getMonth(), " at uni_modules/uts-tests/utssdk/Date.uts:571")
    console.log("First millisecond month:", firstMillisecondMonth.getMonth(), " at uni_modules/uts-tests/utssdk/Date.uts:573")
    console.log("Previous millisecond month:", previousMillisecondMonth.getMonth(), " at uni_modules/uts-tests/utssdk/Date.uts:574")
    console.log("Final millisecond month:", finalMillisecondMonth.getMonth(), " at uni_modules/uts-tests/utssdk/Date.uts:575")
    console.log("Subsequent millisecond month:", subsequentMillisecondMonth.getMonth(), " at uni_modules/uts-tests/utssdk/Date.uts:576")
    expect(moonLanding.getMonth()).toEqual(6)
    expect(firstMillisecondMonth.getMonth()).toEqual(6)
    expect(previousMillisecondMonth.getMonth()).toEqual(5)
    expect(finalMillisecondMonth.getMonth()).toEqual(6)
    expect(subsequentMillisecondMonth.getMonth()).toEqual(7)
    })
    test("getSeconds", {
    () -> Void in
    var moonLanding = Date.init("July 20, 69 00:20:18")
    console.log("Moon landing seconds:", moonLanding.getSeconds(), " at uni_modules/uts-tests/utssdk/Date.uts:591")
    var date1 = Date.init(2016, 6, 6, 14, 16, 30)
    var date2 = Date.init(2016, 6, 6, 14, 16, 30, -1)
    var date3 = Date.init(2016, 6, 6, 14, 16, 30, 999)
    var date4 = Date.init(2016, 6, 6, 14, 16, 30, 1000)
    console.log("First millisecond seconds:", date1.getSeconds(), " at uni_modules/uts-tests/utssdk/Date.uts:598")
    console.log("Previous millisecond seconds:", date2.getSeconds(), " at uni_modules/uts-tests/utssdk/Date.uts:599")
    console.log("Final millisecond seconds:", date3.getSeconds(), " at uni_modules/uts-tests/utssdk/Date.uts:600")
    console.log("Subsequent millisecond seconds:", date4.getSeconds(), " at uni_modules/uts-tests/utssdk/Date.uts:601")
    expect(moonLanding.getSeconds()).toEqual(18)
    expect(date1.getSeconds()).toEqual(30)
    expect(date2.getSeconds()).toEqual(29)
    expect(date3.getSeconds()).toEqual(30)
    expect(date4.getSeconds()).toEqual(31)
    })
    test("getTime", {
    () -> Void in
    var moonLanding = Date.init("July 20, 69 20:17:40 GMT+00:00")
    console.log(moonLanding.getTime(), " at uni_modules/uts-tests/utssdk/Date.uts:614")
    var dateEpoch = Date.init(0 as! NSNumber)
    console.log(dateEpoch.getTime(), " at uni_modules/uts-tests/utssdk/Date.uts:617")
    var dateOneMillisecond = Date.init(1 as! NSNumber)
    console.log(dateOneMillisecond.getTime(), " at uni_modules/uts-tests/utssdk/Date.uts:620")
    expect(moonLanding.getTime()).toEqual(-14182940000)
    expect(Date.init(0 as! NSNumber).getTime()).toEqual(0)
    expect(Date.init(1 as! NSNumber).getTime()).toEqual(1)
    })
    test("setDate", {
    () -> Void in
    var event = Date.init("August 19, 1975 23:15:30")
    console.log("Original date:", event.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:631")
    event.setDate(24)
    console.log("Updated date (24):", event.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:634")
    event.setDate(32)
    console.log("Updated date (32):", event.getDate(), " at uni_modules/uts-tests/utssdk/Date.uts:637")
    expect(event.getDate()).toEqual(1)
    })
    test("setFullYear", {
    () -> Void in
    var event = Date.init("August 19, 1975 23:15:30")
    event.setFullYear(1969)
    console.log("Updated year:", event.getFullYear(), " at uni_modules/uts-tests/utssdk/Date.uts:647")
    expect(event.getFullYear()).toEqual(1969)
    })
    test("setHours", {
    () -> Void in
    var event = Date.init("August 19, 1975 23:15:30")
    console.log("Original hours:", event.getHours(), " at uni_modules/uts-tests/utssdk/Date.uts:656")
    event.setHours(20)
    console.log("Updated hours:", event.getHours(), " at uni_modules/uts-tests/utssdk/Date.uts:659")
    expect(event.getHours()).toEqual(20)
    })
    test("setMilliseconds", {
    () -> Void in
    var event = Date.init("August 19, 1975 23:15:30")
    console.log("Original milliseconds:", event.getMilliseconds(), " at uni_modules/uts-tests/utssdk/Date.uts:668")
    event.setMilliseconds(456)
    console.log("Updated milliseconds:", event.getMilliseconds(), " at uni_modules/uts-tests/utssdk/Date.uts:671")
    expect(event.getMilliseconds()).toEqual(456)
    })
    test("setMinutes", {
    () -> Void in
    var event = Date.init("August 19, 1975 23:15:30")
    console.log("Original minutes:", event.getMinutes(), " at uni_modules/uts-tests/utssdk/Date.uts:681")
    event.setMinutes(45)
    console.log("Updated minutes:", event.getMinutes(), " at uni_modules/uts-tests/utssdk/Date.uts:684")
    expect(event.getMinutes()).toEqual(45)
    })
    test("setMonth", {
    () -> Void in
    var event = Date.init("August 19, 1975 23:15:30")
    console.log("Original month:", event.getMonth(), " at uni_modules/uts-tests/utssdk/Date.uts:693")
    event.setMonth(3)
    console.log("Updated month:", event.getMonth(), " at uni_modules/uts-tests/utssdk/Date.uts:696")
    expect(event.getMonth()).toEqual(3)
    })
    test("setSeconds", {
    () -> Void in
    var event = Date.init("August 19, 1975 23:15:30")
    console.log("Original seconds:", event.getSeconds(), " at uni_modules/uts-tests/utssdk/Date.uts:705")
    event.setSeconds(42)
    console.log("Updated seconds:", event.getSeconds(), " at uni_modules/uts-tests/utssdk/Date.uts:708")
    expect(event.getSeconds()).toEqual(42)
    })
    test("setTime", {
    () -> Void in
    var launchDate = Date.init("July 1, 1999, 12:00:00")
    var futureDate = Date.init()
    futureDate.setTime(launchDate.getTime())
    console.log("Future date time:", futureDate.getTime(), " at uni_modules/uts-tests/utssdk/Date.uts:720")
    expect(futureDate.getTime()).toEqual(launchDate.getTime())
    })
    })
}
public func testString() -> Result {
    return describe("String", {
    () -> Void in
    test("length", {
    () -> Void in
    var x = "Mozilla"
    var e = ""
    console.log("Mozilla is " + """
\(x.length)
""" + " code units long", " at uni_modules/uts-tests/utssdk/String.uts:10")
    console.log("The empty string is has a length of " + """
\(e.length)
""", " at uni_modules/uts-tests/utssdk/String.uts:13")
    expect(x.length).toEqual(7)
    var empty = ""
    expect(empty.length).toEqual(0)
    })
    test("at", {
    () -> Void in
    var sentence = "The quick brown fox jumps over the lazy dog."
    var index: NSNumber = 5
    console.log("""
Using an index of \(index) the character returned is \(sentence.at(index))
""", " at uni_modules/uts-tests/utssdk/String.uts:41")
    index = -4
    console.log("""
Using an index of \(index) the character returned is \(sentence.at(index))
""", " at uni_modules/uts-tests/utssdk/String.uts:44")
    index = 5
    expect(sentence.at(index)).toEqual("u")
    index = -4
    expect(sentence.at(index)).toEqual("d")
    expect(sentence.at(999)).toEqual(nil)
    var invoiceRef = "myinvoice01"
    expect(invoiceRef.at(-1)).toEqual("1")
    invoiceRef = "myinvoice02"
    expect(invoiceRef.at(-1)).toEqual("2")
    expect(invoiceRef.at(-999)).toEqual(nil)
    var empty = ""
    expect(empty.at(0)).toEqual(nil)
    })
    test("charAt", {
    () -> Void in
    var anyString = "Brave new world"
    console.log("The character at index 0   is '" + anyString.charAt(0) + "'", " at uni_modules/uts-tests/utssdk/String.uts:67")
    console.log("The character at index 1   is '" + anyString.charAt(1) + "'", " at uni_modules/uts-tests/utssdk/String.uts:69")
    console.log("The character at index 2   is '" + anyString.charAt(2) + "'", " at uni_modules/uts-tests/utssdk/String.uts:71")
    console.log("The character at index 3   is '" + anyString.charAt(3) + "'", " at uni_modules/uts-tests/utssdk/String.uts:73")
    console.log("The character at index 4   is '" + anyString.charAt(4) + "'", " at uni_modules/uts-tests/utssdk/String.uts:75")
    console.log("The character at index 999 is '" + anyString.charAt(999) + "'", " at uni_modules/uts-tests/utssdk/String.uts:77")
    expect(anyString.charAt(0)).toEqual("B")
    expect(anyString.charAt(1)).toEqual("r")
    expect(anyString.charAt(2)).toEqual("a")
    expect(anyString.charAt(3)).toEqual("v")
    expect(anyString.charAt(4)).toEqual("e")
    expect(anyString.charAt(999)).toEqual("")
    expect(anyString.charAt(-1)).toEqual("")
    expect(anyString.charAt(-2)).toEqual("")
    expect(anyString.charAt(-999)).toEqual("")
    var empty = ""
    expect(empty.charAt(0)).toEqual("")
    })
    test("toWellFormed", {
    () -> Void in
    })
    test("isWellFormed", {
    () -> Void in
    })
    test("charCodeAt", {
    () -> Void in
    var sentence = "The quick brown fox jumps over the lazy dog."
    var index: NSNumber = 4
    console.log("""
The character code \(sentence.charCodeAt(index)) is equal to \(sentence.charAt(index))
""", " at uni_modules/uts-tests/utssdk/String.uts:134")
    expect(sentence.charCodeAt(index)).toEqual(113)
    expect("ABC".charCodeAt(0)).toEqual(65)
    expect("ABC".charCodeAt(1)).toEqual(66)
    expect("ABC".charCodeAt(2)).toEqual(67)
    expect("ABC".charCodeAt(3)).toEqual(NaN)
    var empty = ""
    expect(empty.charCodeAt(0)).toEqual(NaN)
    })
    test("fromCharCode", {
    () -> Void in
    console.log(String.fromCharCode(65, 66, 67), " at uni_modules/uts-tests/utssdk/String.uts:150")
    console.log(String.fromCharCode(0x12014), " at uni_modules/uts-tests/utssdk/String.uts:152")
    expect(String.fromCharCode(65, 66, 67)).toEqual("ABC")
    expect(String.fromCharCode(0x12014)).toEqual("—")
    expect(String.fromCharCode(0xd834, 0xdf06, 0x61, 0xd834, 0xdf07)).toEqual("𝌆a𝌇")
    })
    test("concat", {
    () -> Void in
    var hello = "Hello, "
    var ret1 = hello.concat("Kevin", ". Have a nice day.")
    console.log(ret1, " at uni_modules/uts-tests/utssdk/String.uts:164")
    expect(ret1).toEqual("Hello, Kevin. Have a nice day.")
    expect("".concat("abc")).toEqual("abc")
    })
    test("endsWith", {
    () -> Void in
    var str1 = "Cats are the best!"
    console.log(str1.endsWith("best!"), " at uni_modules/uts-tests/utssdk/String.uts:174")
    console.log(str1.endsWith("best", 17), " at uni_modules/uts-tests/utssdk/String.uts:176")
    var str2 = "Is this a question?"
    console.log(str2.endsWith("question"), " at uni_modules/uts-tests/utssdk/String.uts:179")
    expect(str1.endsWith("best!")).toEqual(true)
    expect(str1.endsWith("best", 17)).toEqual(true)
    expect(str2.endsWith("question")).toEqual(false)
    expect("".includes("test")).toEqual(false)
    })
    test("includes", {
    () -> Void in
    var sentence = "The quick brown fox jumps over the lazy dog."
    var word = "fox"
    console.log(sentence.includes(word), " at uni_modules/uts-tests/utssdk/String.uts:193")
    expect(sentence.includes(word)).toEqual(true)
    expect("Blue Whale".includes("blue")).toEqual(false)
    expect("Blue Whale".toLowerCase().includes("blue")).toEqual(true)
    expect("".includes("test")).toEqual(false)
    })
    test("indexOf", {
    () -> Void in
    var paragraph = "The quick brown fox jumps over the lazy dog. If the dog barked, was it really lazy?"
    var searchTerm = "dog"
    var indexOfFirst = paragraph.indexOf(searchTerm)
    console.log("""
The index of the first \"\(searchTerm)\" from the beginning is \(indexOfFirst)
""", " at uni_modules/uts-tests/utssdk/String.uts:208")
    console.log("""
The index of the 2nd \"\(searchTerm)\" is \(paragraph.indexOf(searchTerm, (indexOfFirst + 1)))
""", " at uni_modules/uts-tests/utssdk/String.uts:211")
    expect(indexOfFirst).toEqual(40)
    expect(paragraph.indexOf(searchTerm, (indexOfFirst + 1))).toEqual(52)
    expect("Blue Whale".indexOf("Blue")).toEqual(0)
    expect("Blue Whale".indexOf("Blute")).toEqual(-1)
    expect("Blue Whale".indexOf("Whale", 0)).toEqual(5)
    expect("Blue Whale".indexOf("Whale", 5)).toEqual(5)
    expect("Blue Whale".indexOf("Whale", 7)).toEqual(-1)
    expect("".indexOf("test")).toEqual(-1)
    })
    test("match", {
    () -> Void in
    var str = "The quick brown fox jumps over the lazy dog. It barked."
    var result = str.match(UTSRegExp("[A-Z]", "g"))
    console.log(result![0], " at uni_modules/uts-tests/utssdk/String.uts:231")
    expect(result![0]).toEqual("T")
    expect(result![1]).toEqual("I")
    var result2 = str.match(UTSRegExp("[A-Z]"))
    expect(result2![0]).toEqual("T")
    })
    test("padEnd", {
    () -> Void in
    var str1 = "Breaded Mushrooms"
    var ret1 = str1.padEnd(25, ".")
    console.log(ret1, " at uni_modules/uts-tests/utssdk/String.uts:268")
    var str2 = "200"
    var ret2 = str2.padEnd(5)
    console.log(ret2, " at uni_modules/uts-tests/utssdk/String.uts:272")
    expect(str1.padEnd(25, ".")).toEqual("Breaded Mushrooms........")
    expect(ret2).toEqual("200  ")
    expect("abc".padEnd(10)).toEqual("abc       ")
    expect("abc".padEnd(10, "foo")).toEqual("abcfoofoof")
    expect("abc".padEnd(6, "123456")).toEqual("abc123")
    expect("abc".padEnd(1)).toEqual("abc")
    })
    test("padStart", {
    () -> Void in
    var str1 = "5"
    var ret = str1.padStart(2, "0")
    console.log(ret, " at uni_modules/uts-tests/utssdk/String.uts:288")
    expect(ret).toEqual("05")
    expect("abc".padStart(10)).toEqual("       abc")
    expect("abc".padStart(10, "foo")).toEqual("foofoofabc")
    expect("abc".padStart(6, "123456")).toEqual("123abc")
    expect("abc".padStart(8, "0")).toEqual("00000abc")
    expect("abc".padStart(1)).toEqual("abc")
    })
    test("repeat", {
    () -> Void in
    var str1 = "abc"
    "abc".repeat(0)
    "abc".repeat(1)
    "abc".repeat(2)
    "abc".repeat(3.5)
    expect(str1.repeat(0)).toEqual("")
    expect(str1.repeat(1)).toEqual("abc")
    expect(str1.repeat(2)).toEqual("abcabc")
    expect(str1.repeat(3.5)).toEqual("abcabcabc")
    expect("".repeat(1)).toEqual("")
    })
    test("replace", {
    () -> Void in
    var p = "The quick brown fox jumps over the lazy dog. If the dog reacted, was it really lazy?"
    var ret1 = p.replace("dog", "monkey")
    console.log(ret1, " at uni_modules/uts-tests/utssdk/String.uts:320")
    var regex = UTSRegExp("Dog", "i")
    var ret2 = p.replace(regex, "ferret")
    console.log(ret2, " at uni_modules/uts-tests/utssdk/String.uts:324")
    expect(ret1).toEqual("The quick brown fox jumps over the lazy monkey. If the dog reacted, was it really lazy?")
    expect(ret2).toEqual("The quick brown fox jumps over the lazy ferret. If the dog reacted, was it really lazy?")
    })
    test("search", {
    () -> Void in
    var paragraph = "The quick brown fox jumps over the lazy dog. If the dog barked, was it really lazy?"
    var regex = UTSRegExp("[^\\w\\s]", "g")
    expect(paragraph.search(regex)).toEqual(43)
    var str = "hey JudE"
    var re = UTSRegExp("[A-Z]", "g")
    var re2 = UTSRegExp("[.]", "g")
    expect(str.search(re)).toEqual(4)
    expect(str.search(re2)).toEqual(-1)
    expect("".search(re2)).toEqual(-1)
    })
    test("slice", {
    () -> Void in
    var str = "The quick brown fox jumps over the lazy dog."
    var ret = str.slice(31)
    console.log(ret, " at uni_modules/uts-tests/utssdk/String.uts:404")
    console.log(str.slice(4, 19), " at uni_modules/uts-tests/utssdk/String.uts:406")
    expect(ret).toEqual("the lazy dog.")
    var str1 = "The morning is upon us."
    var str2 = str1.slice(1, 8)
    var str3 = str1.slice(4, -2)
    var str4 = str1.slice(12)
    var str5 = str1.slice(30)
    var str6 = str1.slice()
    expect(str2).toEqual("he morn")
    expect(str3).toEqual("morning is upon u")
    expect(str4).toEqual("is upon us.")
    expect(str5).toEqual("")
    expect(str6).toEqual("The morning is upon us.")
    expect("".slice()).toEqual("")
    expect("abcdefg".slice(-1)).toEqual("g")
    expect("abcdefg".slice(-1, -2)).toEqual("")
    })
    test("split", {
    () -> Void in
    var str = "The quick brown fox jumps over the lazy dog."
    var words = str.split(" ")
    var ret1 = words[3]
    console.log(ret1, " at uni_modules/uts-tests/utssdk/String.uts:435")
    var chars = str.split("")
    console.log(chars[8], " at uni_modules/uts-tests/utssdk/String.uts:438")
    expect(ret1).toEqual("fox")
    expect(chars[8]).toEqual("k")
    var myString = "Hello World. How are you doing?"
    var splits = myString.split(" ", 3)
    var splits1 = myString.split(" ", 10)
    expect(splits).toEqual([
        "Hello",
        "World.",
        "How"
    ])
    expect(splits1).toEqual([
        "Hello",
        "World.",
        "How",
        "are",
        "you",
        "doing?"
    ])
    expect("".split("")).toEqual([])
    expect("abc".split("b")).toEqual([
        "a",
        "c"
    ])
    expect("abc".split("d")).toEqual([
        "abc"
    ])
    var str1 = "Harry Trump ;Fred Barney; Helen Rigby ; Bill Abel ;Chris Hand "
    var re1 = UTSRegExp("\\s*(?:;|$)\\s*", "")
    expect(str1.split(re1)).toEqual([
        "Harry Trump",
        "Fred Barney",
        "Helen Rigby",
        "Bill Abel",
        "Chris Hand",
        ""
    ])
    var str2 = "a, b, c, d,    e"
    var re2 = UTSRegExp(",\\s*", "g")
    expect(str2.split(re2)).toEqual([
        "a",
        "b",
        "c",
        "d",
        "e"
    ])
    var str3 = "foo-bar_baz(qux-quux)_corge"
    var re3 = UTSRegExp("[_-](?![^(]*\\))", "g")
    expect(str3.split(re3)).toEqual([
        "foo",
        "bar",
        "baz(qux-quux)",
        "corge"
    ])
    var str4 = "a, b, {c, d, e}, f, g, h"
    var re4 = UTSRegExp(",(?![^{]*\\})", "")
    expect(str4.split(re4)).toEqual([
        "a",
        " b",
        " {c, d, e}",
        " f",
        " g",
        " h"
    ])
    var a1 = "#d1d1d1".replace(UTSRegExp("\\s*,\\s*", "g"), ",")
    var a2 = a1.split(UTSRegExp("\\s+", ""))
    expect(a2).toEqual([
        "#d1d1d1"
    ])
    var a3 = "123456a".split(UTSRegExp("\\d+", ""))
    expect(a3).toEqual([
        "",
        "a"
    ])
    var a4 = "123456a".split(UTSRegExp("\\d+", ""))
    expect(a4).toEqual([
        "",
        "a"
    ])
    var a5 = "778899\t003213".split(UTSRegExp("\\s+", ""))
    expect(a5).toEqual([
        "778899",
        "003213"
    ])
    var str5 = "The quick brown fox jumps over the lazy dog."
    var chars5 = str5.split("", 2)
    expect(chars5.length).toEqual(2)
    var chars6 = myString.split("", 3)
    expect(chars6.length).toEqual(3)
    expect(chars6[2]).toEqual("l")
    var a6 = "".split("", 2)
    expect(a6.length).toEqual(0)
    var a7 = "".split("")
    expect(a7.length).toEqual(0)
    })
    test("toLowerCase", {
    () -> Void in
    var str1 = "中文简体 zh-CN || zh-Hans"
    var str2 = "ALPHABET"
    console.log("str1".toLowerCase(), " at uni_modules/uts-tests/utssdk/String.uts:509")
    console.log(str2.toLowerCase(), " at uni_modules/uts-tests/utssdk/String.uts:511")
    expect(str1.toLowerCase()).toEqual("中文简体 zh-cn || zh-hans")
    expect(str2.toLowerCase()).toEqual("alphabet")
    })
    test("toUpperCase", {
    () -> Void in
    var sentence = "The quick brown fox jumps over the lazy dog."
    console.log(sentence.toUpperCase(), " at uni_modules/uts-tests/utssdk/String.uts:522")
    expect(sentence.toUpperCase()).toEqual("THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG.")
    })
    test("lastIndexOf", {
    () -> Void in
    console.log("canal".lastIndexOf("a"), " at uni_modules/uts-tests/utssdk/String.uts:531")
    expect("canal".lastIndexOf("a")).toEqual(3)
    expect("canal".lastIndexOf("a", 2)).toEqual(1)
    expect("canal".lastIndexOf("a", 0)).toEqual(-1)
    expect("canal".lastIndexOf("")).toEqual(5)
    expect("canal".lastIndexOf("", 2)).toEqual(2)
    expect("Blue Whale, Killer Whale".lastIndexOf("Whale")).toEqual(19)
    expect("Blue Whale, Killer Whale".lastIndexOf("blue")).toEqual(-1)
    })
    test("substring", {
    () -> Void in
    var str1 = "Mozilla"
    var ret = str1.substring(0, 3)
    console.log(ret, " at uni_modules/uts-tests/utssdk/String.uts:545")
    expect(ret).toEqual("Moz")
    expect(str1.substring(3, 0)).toEqual("Moz")
    expect(str1.substring(3, -3)).toEqual("Moz")
    var str2 = "hello world"
    expect(str2.substring(6)).toEqual("world")
    expect(str2.substring(0)).toEqual("hello world")
    expect(str2.substring(0, 5)).toEqual("hello")
    expect(str2.substring(6, 11)).toEqual("world")
    expect(str2.substring(3, 8)).toEqual("lo wo")
    expect(str2.substring(0, -1)).toEqual("")
    expect(str2.substring(0, 20)).toEqual("hello world")
    var str3 = "aaa"
    expect(str3.substring(10, 1)).toEqual("aa")
    })
    test("trim", {
    () -> Void in
    var greeting = "   Hello world!   "
    var ret = greeting.trim()
    console.log(ret, " at uni_modules/uts-tests/utssdk/String.uts:569")
    expect(ret).toEqual("Hello world!")
    var orig: String = "   foo  "
    expect(orig.trim()).toEqual("foo")
    var str = "\t\t\tworld\t\t\t"
    expect(str.trim()).toEqual("world")
    var str1 = "\n\n\nhello\n\n\n"
    expect(str1.trim()).toEqual("hello")
    var str2 = ""
    expect(str2.trim()).toEqual("")
    })
    test("trimStart", {
    () -> Void in
    var str = "    Hello World   "
    expect(str.trimStart()).toEqual("Hello World   ")
    var str1 = "Hello World"
    expect(str1.trimStart()).toEqual(str1)
    var str2 = "   \t  \n   "
    expect(str2.trimStart()).toEqual("")
    })
    test("trimEnd", {
    () -> Void in
    var str = "    Hello World   "
    expect(str.trimEnd()).toEqual("    Hello World")
    var str1 = "Hello World"
    expect(str1.trimEnd()).toEqual(str1)
    var str2 = "   \t  \n   "
    expect(str2.trimEnd()).toEqual("")
    })
    test("startsWith", {
    () -> Void in
    var str = "hello world"
    console.log(str.startsWith("hello"), " at uni_modules/uts-tests/utssdk/String.uts:600")
    expect(str.startsWith("hello")).toEqual(true)
    expect(str.startsWith("h")).toEqual(true)
    expect(str.startsWith("HELLO")).toEqual(false)
    expect(str.startsWith("o")).toEqual(false)
    var str1: String = "To be, or not to be, that is the question."
    expect(str1.startsWith("To be")).toEqual(true)
    expect(str1.startsWith("not to be")).toEqual(false)
    expect(str1.startsWith("not to be", 10)).toEqual(true)
    expect(str1.startsWith("not to be", 8)).toEqual(false)
    })
    test("toStringNullTest1", {
    () -> Void in
    var visibilitylist: UTSJSONObject = UTSJSONObject([
        "v": "visible",
        "h": "hidden",
        "c": "collapse"
    ], UTSSourceMapPosition("visibilitylist", "uni_modules/uts-tests/utssdk/String.uts", 452, 19))
    var b: String = """
fdsfa\(visibilitylist["n"])
"""
    expect(b).toEqual("fdsfanil")
    var a: NSNumber? = nil
    var ab: String = """
aaa\(a)
"""
    expect(ab).toEqual("aaanil")
    var ac: String = """
ccc\(a)
"""
    expect(ac).toEqual("cccnil")
    })
    test("matchAll", {
    () -> Void in
    })
    test("replaceAll", {
    () -> Void in
    })
    test("escape character", {
    () -> Void in
    func getCharCodes(_ str: String) -> [NSNumber] {
        return str.split("").map({
        (char) -> NSNumber in
        return char.charCodeAt(0) as! NSNumber
        })
    }
    var escapeTestMap = Map<String, [NSNumber]>([
        [
            "a\"a\"",
            [
                97,
                34,
                97,
                34
            ]
        ],
        [
            "a\"a\"'a'",
            [
                97,
                34,
                97,
                34,
                39,
                97,
                39
            ]
        ],
        [
            "a",
            [
                97
            ]
        ],
        [
            "数字天堂",
            [
                25968,
                23383,
                22825,
                22530
            ]
        ],
        [
            "$2.00",
            [
                36,
                50,
                46,
                48,
                48
            ]
        ],
        [
            "$a",
            [
                36,
                97
            ]
        ],
        [
            "\\n",
            [
                92,
                110
            ]
        ],
        [
            "\\d+",
            [
                92,
                100,
                43
            ]
        ],
        [
            "\u{0041}BC",
            [
                65,
                66,
                67
            ]
        ],
        [
            "{\n\t    \"name\": \"John\"\n}",
            [
                123,
                10,
                9,
                32,
                32,
                32,
                32,
                34,
                110,
                97,
                109,
                101,
                34,
                58,
                32,
                34,
                74,
                111,
                104,
                110,
                34,
                10,
                125
            ]
        ],
        [
            "\u{0000}",
            [
                0
            ]
        ],
        [
            "\u{0001}",
            [
                1
            ]
        ],
        [
            "\u{000F}",
            [
                15
            ]
        ],
        [
            "\u{0010}",
            [
                16
            ]
        ],
        [
            "\u{001F}",
            [
                31
            ]
        ],
        [
            " ",
            [
                32
            ]
        ],
        [
            "\u{007F}",
            [
                127
            ]
        ],
        [
            "\u{00FF}",
            [
                255
            ]
        ],
        [
            "\u{0000}",
            [
                0
            ]
        ],
        [
            "\u{0001}",
            [
                1
            ]
        ],
        [
            "\u{000F}",
            [
                15
            ]
        ],
        [
            "\u{0010}",
            [
                16
            ]
        ],
        [
            "\u{001F}",
            [
                31
            ]
        ],
        [
            "\u{0020}",
            [
                32
            ]
        ],
        [
            "\u{007F}",
            [
                127
            ]
        ],
        [
            "\u{00FF}",
            [
                255
            ]
        ],
        [
            "\u{2028}",
            [
                8232
            ]
        ],
        [
            "\u{2029}",
            [
                8233
            ]
        ],
        [
            "\u{FEFF}",
            [
                65279
            ]
        ],
        [
            "\n",
            [
                10
            ]
        ],
        [
            "\t",
            [
                9
            ]
        ],
        [
            "\r",
            [
                13
            ]
        ],
        [
            "\\",
            [
                92
            ]
        ],
        [
            "\"",
            [
                34
            ]
        ],
        [
            "'",
            [
                39
            ]
        ],
        [
            """
\u{0000} null character
""",
            [
                0,
                32,
                110,
                117,
                108,
                108,
                32,
                99,
                104,
                97,
                114,
                97,
                99,
                116,
                101,
                114
            ]
        ],
        [
            """
\u{001F} unit separator
""",
            [
                31,
                32,
                117,
                110,
                105,
                116,
                32,
                115,
                101,
                112,
                97,
                114,
                97,
                116,
                111,
                114
            ]
        ],
        [
            """
\u{0000} null character
""",
            [
                0,
                32,
                110,
                117,
                108,
                108,
                32,
                99,
                104,
                97,
                114,
                97,
                99,
                116,
                101,
                114
            ]
        ],
        [
            """
\u{2028} line separator
""",
            [
                8232,
                32,
                108,
                105,
                110,
                101,
                32,
                115,
                101,
                112,
                97,
                114,
                97,
                116,
                111,
                114
            ]
        ],
        [
            """
\n newline in template
""",
            [
                10,
                32,
                110,
                101,
                119,
                108,
                105,
                110,
                101,
                32,
                105,
                110,
                32,
                116,
                101,
                109,
                112,
                108,
                97,
                116,
                101
            ]
        ],
        [
            """
\t tab in template
""",
            [
                9,
                32,
                116,
                97,
                98,
                32,
                105,
                110,
                32,
                116,
                101,
                109,
                112,
                108,
                97,
                116,
                101
            ]
        ],
        [
            """
\\ backslash in template
""",
            [
                92,
                32,
                98,
                97,
                99,
                107,
                115,
                108,
                97,
                115,
                104,
                32,
                105,
                110,
                32,
                116,
                101,
                109,
                112,
                108,
                97,
                116,
                101
            ]
        ],
        [
            """
\" quote in template
""",
            [
                34,
                32,
                113,
                117,
                111,
                116,
                101,
                32,
                105,
                110,
                32,
                116,
                101,
                109,
                112,
                108,
                97,
                116,
                101
            ]
        ],
        [
            "\u{0000}\u{0001}\n\t\\\"",
            [
                0,
                1,
                10,
                9,
                92,
                34
            ]
        ],
        [
            """
\u{0000}\u{0001}\n\t\\\"
""",
            [
                0,
                1,
                10,
                9,
                92,
                34
            ]
        ],
        [
            "A",
            [
                65
            ]
        ],
        [
            "\u{0042}",
            [
                66
            ]
        ],
        [
            "C",
            [
                67
            ]
        ],
        [
            """
A
""",
            [
                65
            ]
        ],
        [
            """
\u{0042}
""",
            [
                66
            ]
        ],
        [
            """
C
""",
            [
                67
            ]
        ],
        [
            "\u{000A}\u{000D}",
            [
                10,
                13
            ]
        ],
        [
            "\u{000A}\u{000D}",
            [
                10,
                13
            ]
        ]
    ])
    escapeTestMap.forEach({
    (value: [NSNumber], key: String) -> Void in
    expect(value).toEqual(getCharCodes(key))
    console.log(value, getCharCodes(key), " at uni_modules/uts-tests/utssdk/String.uts:758")
    })
    })
    })
}
public func testError() -> Result {
    return describe("Error", {
    () -> Void in
    test("message", {
    () -> Void in
    do {
        throw UTSError("Whoops!")
    }
     catch let e {
        var e = UTSError(e)
        expect((e as! UTSError).message).toEqual("Whoops!")
    }
    })
    test("UniError", {
    () -> Void in
    expect(UniError().message).toEqual("")
    expect(UniError("Whoops!").message).toEqual("Whoops!")
    })
    })
}
@objc(UTSSDKModulesUtsTestsUser)
@objcMembers
public class User : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("User", "uni_modules/uts-tests/utssdk/KeyWord.uts", 2, 7)
    }
    public var name: String = ""
    public var age: NSNumber = 0
}
public var passcode = "secret passcode"
@objc(UTSSDKModulesUtsTestsParent)
@objcMembers
public class Parent : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("Parent", "uni_modules/uts-tests/utssdk/KeyWord.uts", 7, 7)
    }
    private var _name: String = ""
    public var name: String {
        get {
            console.log("start to get parent.name", " at uni_modules/uts-tests/utssdk/KeyWord.uts:12")
            return self._name
        }
        set(newName) {
            console.log("start to set parent.name", " at uni_modules/uts-tests/utssdk/KeyWord.uts:16")
            if (passcode == "secret passcode") {
                self._name = newName
            } else {
                console.log("Error: set parent.name fail", " at uni_modules/uts-tests/utssdk/KeyWord.uts:20")
            }
        }
    }
    public static var age: NSNumber = 30
    public static func run() -> String {
        console.log("this is a static method", " at uni_modules/uts-tests/utssdk/KeyWord.uts:27")
        return "static method"
    }
    public var address: String = ""
    public var weight: NSNumber = 80
    public init(_ weight: NSNumber){
        console.log("开始实例化", " at uni_modules/uts-tests/utssdk/KeyWord.uts:38")
        self.weight = weight
    }
    public func eat() -> String {
        console.log("this is parent", " at uni_modules/uts-tests/utssdk/KeyWord.uts:44")
        return "parent instance method"
    }
}
public class TestGeneric<T> : IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestGeneric", "uni_modules/uts-tests/utssdk/KeyWord.uts", 51, 7)
    }
    public var value: T?
}
public func testKeyWord() -> Result {
    return describe("KeyWord", {
    () -> Void in
    test("new", {
    () -> Void in
    var new1 = User()
    console.log(JSON.stringify(new1), " at uni_modules/uts-tests/utssdk/KeyWord.uts:79")
    new1.age = 10
    new1.name = "job"
    console.log(JSON.stringify(new1), " at uni_modules/uts-tests/utssdk/KeyWord.uts:83")
    })
    test("typeof", {
    () -> Void in
    expect("object").toEqual("object")
    expect("object").toEqual("object")
    var new1 = User()
    expect(UTSiOS.typeof(new1)).toEqual("object")
    expect(UTSiOS.typeof(123456.789)).toEqual("Double")
    expect(UTSiOS.typeof(0.0)).toEqual("Double")
    expect(UTSiOS.typeof(NaN)).toEqual("number")
    expect(UTSiOS.typeof(Infinity)).toEqual("number")
    expect("string").toEqual("string")
    expect(UTSiOS.typeof([
        1,
        2,
        3
    ])).toEqual("object")
    expect(UTSiOS.typeof(Array<Any>())).toEqual("object")
    expect(UTSiOS.typeof(UTSSet())).toEqual("object")
    expect(UTSiOS.typeof(Date.init())).toEqual("object")
    expect("string").toEqual("string")
    var a1: String? = ""
    var a2: String? = nil
    expect(UTSiOS.typeof(a1 as! String)).toEqual("string")
    expect(UTSiOS.typeof(a2)).toEqual("object")
    var b1: NSNumber? = 11
    var b2: NSNumber? = nil
    expect(UTSiOS.typeof(b1 as! NSNumber)).toEqual("number")
    expect(UTSiOS.typeof(b2)).toEqual("object")
    var c2: Any? = nil
    expect(UTSiOS.typeof(c2)).toEqual("object")
    })
    test("instanceof", {
    () -> Void in
    var user1: Any = User()
    var instanceRet1 = UTSiOS.instanceof(user1, User.self)
    expect(instanceRet1).toEqual(true)
    var instanceRet2 = UTSiOS.typeof(user1) == "string"
    expect(instanceRet2).toEqual(false)
    var num1: Any = 3.1415926
    var instanceRet3 = UTSiOS.typeof(num1) == "string"
    expect(instanceRet3).toEqual(false)
    var test1: TestGeneric<User> = TestGeneric<User>()
    expect(UTSiOS.instanceof(test1, TestGeneric<Any>.self)).toEqual(true)
    })
    test("isArray", {
    () -> Void in
    var user1: Any = User()
    expect(Array.isArray(user1)).toEqual(false)
    expect(Array.isArray([
        1,
        2,
        3
    ])).toEqual(true)
    })
    test("class", {
    () -> Void in
    var p = Parent(20)
    p.name = "tom"
    console.log(p.name, " at uni_modules/uts-tests/utssdk/KeyWord.uts:166")
    expect(Parent.age).toEqual(30)
    expect(Parent.run()).toEqual("static method")
    expect(p.eat()).toEqual("parent instance method")
    })
    })
}
@objc(UTSSDKModulesUtsTestsUserJSON)
@objcMembers
public class UserJSON : NSObject, UTSObject, IUTSSourceMap, Codable {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("UserJSON", "uni_modules/uts-tests/utssdk/JSON.uts", 2, 6)
    }
    public var id: String!
    public var name: String?
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "id":
                    self.id = try! utsSubscriptCheckValue(newValue)
                case "name":
                    self.name = try! utsSubscriptCheckValueIfPresent(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.id = obj["id"] as! String
        self.name = obj["name"] as! String?
    }
    enum CodingKeys: String, CodingKey { case id; case name }
    required public init(from decoder: Decoder) throws {
        var container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id, decoder)
        self.name = try container.decodeIfPresent(String.self, forKey: .name, decoder)
    }
    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id, encoder)
        try container.encodeIfPresent(name, forKey: .name, encoder)
    }
}
@objc(UTSSDKModulesUtsTestsPersonJSON)
@objcMembers
public class PersonJSON : NSObject, UTSObject, IUTSSourceMap, Codable {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("PersonJSON", "uni_modules/uts-tests/utssdk/JSON.uts", 6, 6)
    }
    public var a_b: String!
    public var a_b_: NSNumber!
    public var _class: Bool = false
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "a_b":
                    self.a_b = try! utsSubscriptCheckValue(newValue)
                case "a_b_":
                    self.a_b_ = try! utsSubscriptCheckValue(newValue)
                case "_class":
                    self._class = try! utsSubscriptCheckValue(newValue)
                default:
                    break
            }
        }
    }
    public override init() {
        super.init()
    }
    public init(_ obj: UTSJSONObject) {
        self.a_b = obj["a_b"] as! String
        self.a_b_ = obj["a_b_"] as! NSNumber
        self._class = obj["_class"] as! Bool
    }
    enum CodingKeys: String, CodingKey { case a_b = "a+b"; case a_b_ = "a-b"; case _class = "class" }
    required public init(from decoder: Decoder) throws {
        var container = try decoder.container(keyedBy: CodingKeys.self)
        self.a_b = try container.decode(String.self, forKey: .a_b, decoder)
        self.a_b_ = try container.decode(NSNumber.self, forKey: .a_b_, decoder)
        self._class = try container.decode(Bool.self, forKey: ._class, decoder)
    }
    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(a_b, forKey: .a_b, encoder)
        try container.encode(a_b_, forKey: .a_b_, encoder)
        try container.encode(_class, forKey: ._class, encoder)
    }
}
public func testJSON() -> Result {
    return describe("JSON", {
    () -> Void in
    test("custom-stringify", {
    () -> Void in
    })
    test("parse", {
    () -> Void in
    var json = """
{\"result\":true, \"count\":42}
"""
    var obj = UTSiOS.consoleDebugError(JSON.parse(json), " at uni_modules/uts-tests/utssdk/JSON.uts:39") as! UTSJSONObject
    console.log(obj["count"], " at uni_modules/uts-tests/utssdk/JSON.uts:105")
    console.log(obj["result"], " at uni_modules/uts-tests/utssdk/JSON.uts:108")
    expect(obj["count"]).toEqual(42)
    expect(obj["result"] as! Bool).toEqual(true)
    var json1 = """
{\n                \"name\": \"John\",\n                \"age\": 30,\n                \"city\": \"New York\"\n              }
"""
    var obj1 = UTSiOS.consoleDebugError(JSON.parse(json1), " at uni_modules/uts-tests/utssdk/JSON.uts:52")
    expect((obj1! as! UTSJSONObject).getString("name")).toEqual("John")
    var json2 = "{\"string\":\"Hello\",\"number\":42,\"boolean\":true,\"nullValue\":null,\"array\":[1,2,3],\"object\":{\"nestedKey\":\"nestedValue\"}}"
    var obj2 = UTSiOS.consoleDebugError(JSON.parse(json2, UTSJSONObject.self), " at uni_modules/uts-tests/utssdk/JSON.uts:61")!
    expect(obj2["object"]).toEqual(UTSJSONObject([
        "nestedKey": "nestedValue"
    ]))
    expect(obj2.getString("object.nestedKey")).toEqual("nestedValue")
    var json3 = """
{\"id\":\"216776999999\",\"name\":\"小王\",\"grade\":1.0,\"list\":[1,2,3],\"address\":{\"province\":\"beijing\",\"city\":\"haidian\",\"streat\":\"taipingzhuang\",\"other\":2},\"anyValue\":[[null,null]],\"obj\":{\"a\":1,\"b\":false,\"c\":null},\"customClass\":{\"name\":\"lisi\",\"age\":30},\"numList\":[1,2,3,null],\"list2\":[1,2,3,4],\"dic\":{\"1\":{\"c\":[null]}},\"dicArr\":[{\"a\":{\"c\":[null]}},{\"b\":{\"c\":1}}]}
"""
    var obj3 = UTSiOS.consoleDebugError(JSON.parse(json3), " at uni_modules/uts-tests/utssdk/JSON.uts:78")! as! UTSJSONObject
    var obj3Address: Any = obj3.getAny("address")!
    console.log(obj3Address, " at uni_modules/uts-tests/utssdk/JSON.uts:152")
    expect(UTSiOS.instanceof(obj3Address, UTSJSONObject.self)).toEqual(true)
    var obj3DicArr = obj3.getArray("dicArr")!
    var obj3DicArrFirst = obj3DicArr[0] as! UTSJSONObject
    var obj3DicArrFirstA = obj3DicArrFirst["a"]
    console.log(UTSiOS.instanceof(obj3DicArrFirstA, UTSJSONObject.self), " at uni_modules/uts-tests/utssdk/JSON.uts:165")
    expect(UTSiOS.instanceof(obj3DicArrFirstA, UTSJSONObject.self)).toEqual(true)
    console.log(obj3, " at uni_modules/uts-tests/utssdk/JSON.uts:169")
    expect(UTSiOS.consoleDebugError(JSON.parse("{}"), " at uni_modules/uts-tests/utssdk/JSON.uts:106")!).toEqual(UTSJSONObject([:]))
    var json4 = "{\"data\":[{\"a\":\"1\"},{\"a\":2},[{\"b\":true},{\"b\":\"test\"}],[1, 2, 3]]}"
    var obj4 = UTSiOS.consoleDebugError(JSON.parseObject(json4), " at uni_modules/uts-tests/utssdk/JSON.uts:112")
    expect(obj4?.getString("data[0].a")).toEqual("1")
    expect(obj4?.getNumber("data[1].a")).toEqual(2)
    expect(obj4?.getBoolean("data[2][0].b")).toEqual(true)
    expect(obj4?.getAny("data[1].a")).toEqual(2)
    expect(obj4?.getJSON("data[2][1]")).toEqual(UTSJSONObject([
        "b": "test"
    ]))
    expect(obj4?.getArray("data[3]")).toEqual([
        1,
        2,
        3
    ])
    })
    test("parseObject", {
    () -> Void in
    var json = """
{\"result\":true, \"count\":42}
"""
    var obj = UTSiOS.consoleDebugError(JSON.parseObject(json), " at uni_modules/uts-tests/utssdk/JSON.uts:123")
    console.log(obj?["count"], " at uni_modules/uts-tests/utssdk/JSON.uts:219")
    expect(obj?["count"]).toEqual(42)
    expect(obj?["result"] as! Bool).toEqual(true)
    expect(UTSiOS.consoleDebugError(JSON.parseObject("{}"), " at uni_modules/uts-tests/utssdk/JSON.uts:128")!).toEqual(UTSJSONObject([:]))
    var json1 = """
{\n\t\t\t    \"name\": \"John\",\n\t\t\t    \"id\": \"30\"\n\t\t\t  }
"""
    var obj2 = UTSiOS.consoleDebugError(JSON.parseObject(json1, UserJSON.self), " at uni_modules/uts-tests/utssdk/JSON.uts:134")
    console.log(obj2!.id, " at uni_modules/uts-tests/utssdk/JSON.uts:232")
    expect(obj2!.id).toEqual("30")
    var json2 = """
{\n\t\t\t    \"id\": \"30\"\n\t\t\t  }
"""
    var obj3 = UTSiOS.consoleDebugError(JSON.parseObject(json2, UserJSON.self), " at uni_modules/uts-tests/utssdk/JSON.uts:141")
    expect(obj3!.id).toEqual("30")
    var json3 = """
{\n\t\t\t    \"name\": \"John\"\n\t\t\t  }
"""
    var obj4 = UTSiOS.consoleDebugError(JSON.parseObject(json3, UserJSON.self), " at uni_modules/uts-tests/utssdk/JSON.uts:146")
    expect(obj4).toEqual(nil)
    })
    test("parseArray", {
    () -> Void in
    var json1 = """
[1,2,3]
"""
    var array1 = UTSiOS.consoleDebugError(JSON.parseArray(json1), " at uni_modules/uts-tests/utssdk/JSON.uts:152")
    console.log(array1, " at uni_modules/uts-tests/utssdk/JSON.uts:253")
    expect(array1).toEqual([
        1,
        2,
        3
    ])
    var json2 = """
[1,\"hello world\",3]
"""
    var array2 = UTSiOS.consoleDebugError(JSON.parseArray(json2), " at uni_modules/uts-tests/utssdk/JSON.uts:157")
    expect(array2).toEqual([
        1,
        "hello world",
        3
    ])
    })
    test("merge-test-1", {
    () -> Void in
    })
    test("stringify-with-replacer", {
    () -> Void in
    })
    test("stringify", {
    () -> Void in
    console.log(JSON.stringify(UTSJSONObject([
        "x": 5 as NSNumber,
        "y": 6 as NSNumber
    ])), " at uni_modules/uts-tests/utssdk/JSON.uts:356")
    console.log(JSON.stringify(Date.init(2006, 0, 2, 15, 4, 5)), " at uni_modules/uts-tests/utssdk/JSON.uts:359")
    var obj2 = [
        "apple",
        "banana",
        "cherry"
    ]
    var json2 = JSON.stringify(obj2)
    expect(json2).toEqual("[\"apple\",\"banana\",\"cherry\"]")
    expect(JSON.stringify([
        3,
        "false",
        false
    ])).toEqual("""
[3,\"false\",false]
""")
    expect(JSON.stringify(UTSJSONObject([:]))).toEqual("{}")
    expect(JSON.stringify(1002)).toEqual("1002")
    expect(JSON.stringify(1002.202)).toEqual("1002.202")
    expect(JSON.stringify(nil)).toEqual("null")
    expect(JSON.stringify(true)).toEqual("true")
    expect(JSON.stringify(false)).toEqual("false")
    class A : UTSObject, IUTSSourceMap, Codable {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("A", "uni_modules/uts-tests/utssdk/JSON.uts", 202, 18)
        }
        var inserted: NSNumber!
        public subscript(_ key: String) -> Any? {
            get {
                return utsSubscriptGetValue(key)
            }
            set {
                switch(key){
                    case "inserted":
                        self.inserted = try! utsSubscriptCheckValue(newValue)
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.inserted = obj["inserted"] as! NSNumber
        }
        enum CodingKeys: String, CodingKey { case inserted }
        required public init(from decoder: Decoder) throws {
            var container = try decoder.container(keyedBy: CodingKeys.self)
            self.inserted = try container.decode(NSNumber.self, forKey: .inserted, decoder)
        }
        func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(inserted, forKey: .inserted, encoder)
        }
    }
    var str = "{\"inserted\": 2}"
    var obj33 = UTSiOS.consoleDebugError(JSON.parse(str, A.self), " at uni_modules/uts-tests/utssdk/JSON.uts:206")!
    console.log("-------------------------", " at uni_modules/uts-tests/utssdk/JSON.uts:458")
    console.log(obj33.inserted, " at uni_modules/uts-tests/utssdk/JSON.uts:459")
    expectNumber(obj33.inserted).toEqualDouble(2.0)
    expect(JSON.stringify(obj33.inserted)).toEqual("2")
    })
    test("invalidField", {
    () -> Void in
    var str = "{\"a+b\":\"test1\",\"a-b\":2,\"class\":true}"
    var p = UTSiOS.consoleDebugError(JSON.parseObject(str, PersonJSON.self), " at uni_modules/uts-tests/utssdk/JSON.uts:214")
    expect(p?._class).toEqual(true)
    expect(p?.a_b).toEqual("test1")
    var retStr = JSON.stringify(p)
    console.log(retStr, " at uni_modules/uts-tests/utssdk/JSON.uts:474")
    })
    test("UTSJSONOject", {
    () -> Void in
    var t1 = "1"
    var a: UTSJSONObject = UTSJSONObject([
        "test": {
        () -> Void in
        t1 = "2"
        console.log("test", " at uni_modules/uts-tests/utssdk/JSON.uts:483")
        }
    ], UTSSourceMapPosition("a", "uni_modules/uts-tests/utssdk/JSON.uts", 222, 19))
    (a["test"] as! () -> Void)()
    expect(t1).toEqual("2")
    var map = (UTSJSONObject([
        "a": 1 as NSNumber
    ])).toMap()
    expect(map.get("a")).toEqual(1)
    var json = """
{\"result\":true, \"count\":42}
"""
    var obj = UTSiOS.consoleDebugError(JSON.parse(json), " at uni_modules/uts-tests/utssdk/JSON.uts:239") as! UTSJSONObject
    var retStr = JSON.stringify(obj)
    })
    test("parse Map", {
    () -> Void in
    class A : UTSObject, IUTSSourceMap, Codable {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("A", "uni_modules/uts-tests/utssdk/JSON.uts", 243, 18)
        }
        var num: NSNumber!
        public subscript(_ key: String) -> Any? {
            get {
                return utsSubscriptGetValue(key)
            }
            set {
                switch(key){
                    case "num":
                        self.num = try! utsSubscriptCheckValue(newValue)
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.num = obj["num"] as! NSNumber
        }
        enum CodingKeys: String, CodingKey { case num }
        required public init(from decoder: Decoder) throws {
            var container = try decoder.container(keyedBy: CodingKeys.self)
            self.num = try container.decode(NSNumber.self, forKey: .num, decoder)
        }
        func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(num, forKey: .num, encoder)
        }
    }
    var map = UTSiOS.consoleDebugError(JSON.parse("""
{\"a\": {\"num\": 1}}
""", Map<String, A>.self), " at uni_modules/uts-tests/utssdk/JSON.uts:246")
    expect(map?.get("a")?.num).toEqual(1)
    })
    test("parse generic type", {
    () -> Void in
    })
    test("parse-type-string", {
    () -> Void in
    })
    test("parse-nested-array", {
    () -> Void in
    var obj = UTSiOS.consoleDebugError(JSON.parse("{\"arr\": [[{\"key\": \"value\"}]]}"), " at uni_modules/uts-tests/utssdk/JSON.uts:260") as! UTSJSONObject
    var arr: [[UTSJSONObject]] = obj["arr"] as! [[UTSJSONObject]]
    expect(UTSiOS.instanceof(arr[0][0], UTSJSONObject.self)).toEqual(true)
    })
    })
}
@objc(UTSSDKModulesUtsTestsPICKER_ITEM_INFO)
@objcMembers
public class PICKER_ITEM_INFO : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("PICKER_ITEM_INFO", "uni_modules/uts-tests/utssdk/JSON_large.uts", 10, 13)
    }
    public var title: String!
    public var id: String?
    public var children: [PICKER_ITEM_INFO]?
    public var disabled: Bool = false
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "title":
                    self.title = try! utsSubscriptCheckValue(newValue)
                case "id":
                    self.id = try! utsSubscriptCheckValueIfPresent(newValue)
                case "children":
                    self.children = try! utsSubscriptCheckValueIfPresent(newValue)
                case "disabled":
                    self.disabled = try! utsSubscriptCheckValue(newValue)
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
        self.id = obj["id"] as! String?
        self.children = obj["children"] as! [PICKER_ITEM_INFO]?
        self.disabled = (obj["disabled"] as? Bool) ?? false
    }
}
public func testJSONLarge() -> Result {
    return describe("JSON_large", {
    () -> Void in
    test("parse", {
    () -> Void in
    })
    })
}
public var mockData: UTSJSONObject = UTSJSONObject([
    "username": "lucy",
    "age": 12 as NSNumber
], UTSSourceMapPosition("mockData", "uni_modules/uts-tests/utssdk/data.uts", 1, 7))
public func testUTSJSONObject() -> Result {
    return describe("utsjsonobject", {
    () -> Void in
    test("keys", {
    () -> Void in
    var obj: UTSJSONObject = UTSJSONObject([
        "name": "zhangsan",
        "age": 11 as NSNumber
    ], UTSSourceMapPosition("obj", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 17, 17))
    var ret1 = UTSJSONObject.keys(obj).length
    console.log(ret1, " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:28")
    expect(ret1).toEqual(2)
    expect(UTSJSONObject.keys(mockData).length).toEqual(2)
    })
    test("toJSONObject", {
    () -> Void in
    })
    test("assign-notype", {
    () -> Void in
    })
    test("get-no-exist-value", {
    () -> Void in
    var test: UTSJSONObject = UTSJSONObject([
        "qq": [
            11,
            22
        ] as [NSNumber]
    ], UTSSourceMapPosition("test", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 32, 17))
    expect(test.getNumber("qq[2]")).toEqual(nil)
    expect(test.getNumber("qq[2]", 999)).toEqual(999)
    })
    test("setvalue-after-get", {
    () -> Void in
    var obj: UTSJSONObject = UTSJSONObject([
        "cars": [
            UTSJSONObject([
                "name": "car1",
                "value": 100 as NSNumber
            ])
        ]
    ], UTSSourceMapPosition("obj", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 40, 17))
    var cars: Array<UTSJSONObject>? = obj.getArray("cars")
    cars![0].set("value", 20)
    var firstCar = obj.getJSON("cars[0]")
    console.log(firstCar!["value"], " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:217")
    expect(firstCar!["value"]).toEqual(20)
    })
    test("get-speed", {
    () -> Void in
    })
    test("assign-withtype", {
    () -> Void in
    class User : UTSObject, IUTSSourceMap, Codable {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("User", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 58, 18)
        }
        var a: NSNumber!
        var b: NSNumber!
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
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.a = obj["a"] as! NSNumber
            self.b = obj["b"] as! NSNumber
        }
        enum CodingKeys: String, CodingKey { case a; case b }
        required public init(from decoder: Decoder) throws {
            var container = try decoder.container(keyedBy: CodingKeys.self)
            self.a = try container.decode(NSNumber.self, forKey: .a, decoder)
            self.b = try container.decode(NSNumber.self, forKey: .b, decoder)
        }
        func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(a, forKey: .a, encoder)
            try container.encode(b, forKey: .b, encoder)
        }
    }
    var target: UTSJSONObject = UTSJSONObject([
        "a": 1 as NSNumber,
        "b": 2 as NSNumber
    ], UTSSourceMapPosition("target", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 62, 19))
    var source: UTSJSONObject = UTSJSONObject([
        "b": 4 as NSNumber,
        "c": 5 as NSNumber
    ], UTSSourceMapPosition("source", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 63, 19))
    var returnedTarget = UTSJSONObject.assign(target, source, type: User.self)
    expect(returnedTarget!.a).toEqual(1)
    console.log(returnedTarget, " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:252")
    })
    test("getArray_1", {
    () -> Void in
    var obj = UTSiOS.consoleDebugError(JSON.parseObject("{\"name\":\"tom\",\"tag\":[\"student\",\"user\"]}"), " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:71")
    var noGenericArray = obj!.getArray("tag")
    console.log(noGenericArray, " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:266")
    var genericArray = obj!.getArray("tag")
    console.log(genericArray, " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:270")
    })
    test("sample", {
    () -> Void in
    var person: UTSJSONObject = UTSJSONObject([
        "name": "Tom",
        "printName": {
        () -> Void in
        }
    ], UTSSourceMapPosition("person", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 82, 19))
    var name: String = person["name"] as! String
    name = person["name"] as! String
    person.set("name", "Tom1")
    person["name"] = "Tom2"
    var person1: UTSJSONObject = UTSiOS.consoleDebugError(JSON.parseObject("{\"name\":\"Tom\"}"), " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:99")!
    var person2: UTSJSONObject = UTSiOS.consoleDebugError(JSON.parse("{\"name\":\"Tom\"}", UTSJSONObject.self), " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:101")!
    var parseRet3 = UTSiOS.consoleDebugError(JSON.parse("{\"name\":\"Tom\"}"), " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:103")
    if (UTSiOS.instanceof(parseRet3, UTSJSONObject.self)) {}
    person1 = UTSiOS.consoleDebugError(JSON.parseObject("{\"name\":\"Tom\"}"), " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:109")!
    person1.toMap().forEach({
    (value: Any?, key: String) -> Void in
    console.log(key, " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:312")
    console.log(value, " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:313")
    })
    class User : UTSObject, IUTSSourceMap, Codable {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("User", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 116, 18)
        }
        var name: String!
        var age: NSNumber!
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
        public init(_ obj: UTSJSONObject) {
            self.name = obj["name"] as! String
            self.age = obj["age"] as! NSNumber
        }
        enum CodingKeys: String, CodingKey { case name; case age }
        required public init(from decoder: Decoder) throws {
            var container = try decoder.container(keyedBy: CodingKeys.self)
            self.name = try container.decode(String.self, forKey: .name, decoder)
            self.age = try container.decode(NSNumber.self, forKey: .age, decoder)
        }
        func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(name, forKey: .name, encoder)
            try container.encode(age, forKey: .age, encoder)
        }
    }
    var jsonObj: UTSJSONObject = UTSJSONObject([
        "name": "张三",
        "age": 12 as NSNumber
    ], UTSSourceMapPosition("jsonObj", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 120, 17))
    var userA = UTSiOS.consoleDebugError(JSON.parse(JSON.stringify(jsonObj)!, User.self), " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:125")
    console.log(userA!.name, " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:329")
    var utsJsonA = UTSiOS.consoleDebugError(JSON.parseObject(JSON.stringify(userA)!), " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:128")
    console.log(utsJsonA, " at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:332")
    })
    test("useless-as", {
    () -> Void in
    var obj: UTSJSONObject = UTSJSONObject([
        "a": UTSJSONObject([
            "b": UTSJSONObject([
                "c": "c"
            ])
        ])
    ], UTSSourceMapPosition("obj", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 133, 19))
    ((obj["a"] as! UTSJSONObject)["b"] as! UTSJSONObject)["c"] = "c1"
    expect(obj.getString("a.b.c")).toEqual("c1")
    })
    test("property-access", {
    () -> Void in
    var obj: UTSJSONObject = UTSJSONObject([
        "a": UTSJSONObject([
            "b": UTSJSONObject([
                "c": "c"
            ])
        ])
    ], UTSSourceMapPosition("obj", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 140, 19))
    expect(((obj["a"] as! UTSJSONObject)["b"] as! UTSJSONObject)["c"]).toEqual("c")
    ((obj["a"] as! UTSJSONObject)["b"] as! UTSJSONObject)["c"] = "c1"
    expect(((obj["a"] as! UTSJSONObject)["b"] as! UTSJSONObject)["c"]).toEqual("c1")
    })
    test("issue-16094", {
    () -> Void in
    var a: UTSJSONObject = UTSJSONObject([
        "nullish": nil
    ], UTSSourceMapPosition("a", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 148, 19))
    var res = a.getString("nullish", "default")
    expect(res).toEqual("default")
    })
    test("issue-16690", {
    () -> Void in
    expect(TestA("id", "name").test()).toEqual(UTSJSONObject([
        "id": "id",
        "item": UTSJSONObject([
            "id": "id",
            "name": "name"
        ])
    ]))
    })
    test("issue-19443", {
    () -> Void in
    var u1: UTSJSONObject = UTSJSONObject([
        "name": "zhangsan"
    ], UTSSourceMapPosition("u1", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 164, 17))
    u1["."] = 321
    u1["a.b"] = 123
    expect(u1["a.b"]).toEqual(123)
    expect(u1["."]).toEqual(321)
    expect(u1["name"]).toEqual("zhangsan")
    })
    })
}
@objc(UTSSDKModulesUtsTestsTestA)
@objcMembers
public class TestA : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestA", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 175, 14)
    }
    public var id: String
    public var name: String
    public init(_ id: String, _ name: String){
        self.id = id
        self.name = name
    }
    public func test() -> UTSJSONObject {
        var obj: UTSJSONObject = UTSJSONObject([
            "id": self.id,
            "item": UTSJSONObject([
                "id": self.id,
                "name": self.name
            ])
        ], UTSSourceMapPosition("obj", "uni_modules/uts-tests/utssdk/UTSJSONObject.uts", 183, 15))
        return obj
    }
}
public func testConsole() -> Result {
    return describe("log", {
    () -> Void in
    test("log-native-obj", {
    () -> Void in
    })
    test("console-number-from-JSON-parse", {
    () -> Void in
    })
    })
}
public func testNumber() -> Result {
    return describe("Number", {
    () -> Void in
    test("toFixed", {
    () -> Void in
    func financial(_ x: NSNumber) -> String {
        return x.toFixed(2)
    }
    console.log(financial(123.456), " at uni_modules/uts-tests/utssdk/Number.uts:13")
    console.log(financial(0.004), " at uni_modules/uts-tests/utssdk/Number.uts:15")
    expect(financial(123.456)).toEqual("123.46")
    expect(financial(0.004)).toEqual("0.00")
    expect(financial(0)).toEqual("0.00")
    expect(financial(1)).toEqual("1.00")
    var num1: NSNumber = (-1.1 as! NSNumber) / 0.1
    var num2: NSNumber = (-1.1 as! NSNumber) / 0.1
    var num3: NSNumber = (-1.1 as! NSNumber) / -0.1
    console.warn(num1, " at uni_modules/uts-tests/utssdk/Number.uts:27")
    console.warn(num2, " at uni_modules/uts-tests/utssdk/Number.uts:28")
    console.warn(num3, " at uni_modules/uts-tests/utssdk/Number.uts:29")
    var obj: UTSJSONObject = UTSJSONObject([
        "id": "3be2c600-894c-4231-aa56-82fd989cc961",
        "result": UTSJSONObject([
            "result": [
                num1,
                num2,
                num3
            ]
        ])
    ], UTSSourceMapPosition("obj", "uni_modules/uts-tests/utssdk/Number.uts", 24, 17))
    console.log(JSON.stringify(obj), " at uni_modules/uts-tests/utssdk/Number.uts:31")
    expect(123456.789.toFixed(2)).toEqual("123456.79")
    expect(12345600123.789123.toFixed(2)).toEqual("12345600123.79")
    expect((-123456.789).toFixed(5)).toEqual("-123456.78900")
    expect(parseFloat("16688995566.369").toFixed(3)).toEqual("16688995566.369")
    var r: NSNumber = 2.449999999999999999
    var t1 = r.toFixed(1)
    expect(t1).toEqual("2.5")
    var r2: NSNumber = 2.4499999999999999
    var t2 = r2.toFixed(1)
    expect(t2).toEqual("2.4")
    var r3: NSNumber = -9007199254740991
    var t3 = r3.toFixed(15)
    expect(t3).toEqual("-9007199254740991.000000000000000")
    })
    test("isFinite", {
    () -> Void in
    expect(isFinite(1000)).toEqual(true)
    expect(isFinite(910)).toEqual(true)
    expect(isFinite(0)).toEqual(true)
    })
    test("number-from-json-parse", {
    () -> Void in
    class A : UTSObject, IUTSSourceMap, Codable {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("A", "uni_modules/uts-tests/utssdk/Number.uts", 50, 18)
        }
        var a: NSNumber!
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
        public init(_ obj: UTSJSONObject) {
            self.a = obj["a"] as! NSNumber
        }
        enum CodingKeys: String, CodingKey { case a }
        required public init(from decoder: Decoder) throws {
            var container = try decoder.container(keyedBy: CodingKeys.self)
            self.a = try container.decode(NSNumber.self, forKey: .a, decoder)
        }
        func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(a, forKey: .a, encoder)
        }
    }
    var aj = UTSiOS.consoleDebugError(JSON.parse("{\"a\":1}", A.self), " at uni_modules/uts-tests/utssdk/Number.uts:53")
    expect(aj?.a == 1).toEqual(true)
    expect(aj?.a == 1 as! NSNumber).toEqual(true)
    expect(aj?.a == 1.0).toEqual(true)
    expect(aj?.a == 1.0 as! NSNumber).toEqual(true)
    })
    test("isInteger", {
    () -> Void in
    expect(NSNumber.isInteger(12)).toEqual(true)
    expect(NSNumber.isInteger(12.01)).toEqual(false)
    expect(NSNumber.isInteger(-213123112.01)).toEqual(false)
    expect(NSNumber.isInteger(-213123112)).toEqual(true)
    })
    test("Unary-Operators", {
    () -> Void in
    })
    test("isNaN", {
    () -> Void in
    expect(isNaN(0)).toEqual(false)
    var aj2 = UTSiOS.consoleDebugError(JSON.parse("{\"a\":1}"), " at uni_modules/uts-tests/utssdk/Number.uts:69") as! UTSJSONObject
    var aNumber = aj2["a"] as! NSNumber
    expect(isNaN(aNumber)).toEqual(false)
    expect(NSNumber.isNaN(aNumber)).toEqual(false)
    expect(NSNumber.isNaN(11)).toEqual(false)
    expect(NSNumber.isNaN((1 as! NSNumber) / 0)).toEqual(false)
    })
    test("toPrecision", {
    () -> Void in
    console.log(123.456.toPrecision(4), " at uni_modules/uts-tests/utssdk/Number.uts:196")
    expect(123.456.toPrecision(4)).toEqual("123.5")
    expect(0.004.toPrecision(4)).toEqual("0.004000")
    })
    test("toString", {
    () -> Void in
    console.log(10.toString(), " at uni_modules/uts-tests/utssdk/Number.uts:205")
    expect(10.toString()).toEqual("10")
    expect(17.toString()).toEqual("17")
    expect(17.2.toString()).toEqual("17.2")
    expect(6.toString(2)).toEqual("110")
    expect(254.toString(16)).toEqual("fe")
    expect((-10).toString(2)).toEqual("-1010")
    expect(10.22.toString(8)).toEqual("12.16050753412172704")
    expect((-10.22).toString(8)).toEqual("-12.16050753412172704")
    expect(123456789987654.toString(16)).toEqual("7048861cc146")
    expect((-0xff).toString(2)).toEqual("-11111111")
    var a: NSNumber = 1e38
    expect(a.toString(16).substring(0, 12)).toEqual("4b3b4ca85a86")
    expect(a.toString(16).length).toEqual(32)
    expect(a.toString(16).substring(23)).toEqual("000000000")
    expect(a.toString(2).length).toEqual(127)
    expect(a.toString(2).substring(0, 32)).toEqual("10010110011101101001100101010000")
    expect(a.toString(2).substring(100)).toEqual("000000000000000000000000000")
    var b: NSNumber = 1e22
    var bStr12 = b.toString(12)
    expect(bStr12.length).toEqual(21)
    expect(bStr12.substring(0, 14)).toEqual("27373a86ba1a19")
    })
    test("valueOf", {
    () -> Void in
    console.log(10.valueOf(), " at uni_modules/uts-tests/utssdk/Number.uts:258")
    expect(10.valueOf()).toEqual(10)
    expect((-10.2).valueOf()).toEqual(-10.2)
    expect(0xf.valueOf()).toEqual(15)
    })
    test("toInt", {
    () -> Void in
    var a: NSNumber = 12
    console.log(a.toInt(), " at uni_modules/uts-tests/utssdk/Number.uts:277")
    expect(a.toInt()).toEqual(12)
    })
    test("toByte", {
    () -> Void in
    var a: NSNumber = 12
    expect(a.toInt()).toEqual(12)
    })
    test("toLong", {
    () -> Void in
    })
    test("from", {
    () -> Void in
    var a: Int = 12
    var b = NSNumber.from(a)
    console.log(b, " at uni_modules/uts-tests/utssdk/Number.uts:317")
    expect(b).toEqual(12)
    })
    test("numberEquals", {
    () -> Void in
    var a1: NSNumber = 10.123
    var b1: NSNumber = 10.12300
    var c1: NSNumber = 10.12300002
    expect(a1 == b1).toEqual(true)
    expect(a1 === b1).toEqual(true)
    expect(a1 !== 10.123001).toEqual(true)
    expect(a1 != c1).toEqual(true)
    var a2: NSNumber = 0
    var b2: NSNumber = 0.0
    expect(a2 == b2).toEqual(true)
    expect(a2 === b2).toEqual(true)
    var a3: NSNumber = -1000
    var b3: NSNumber = -1000.0
    expect(a3 == b3).toEqual(true)
    expect(a3 === b3).toEqual(true)
    var a4: NSNumber = 123456789123456
    var b4: NSNumber = 123456789123456.0
    expect(a4 == b4).toEqual(true)
    expect(a4 === b4 * 1.0).toEqual(true)
    var a5: NSNumber = -123456789123456
    var b5: NSNumber = -123456789123456.01
    expect(a5 != b5).toEqual(true)
    expect(a5 !== b5).toEqual(true)
    var a6: NSNumber = 2
    var b6: NSNumber = 2
    var c6: NSNumber = 2.0
    expect(a6 == b6).toEqual(true)
    expect(b6 === c6).toEqual(true)
    expect(b6 !== c6 * 1.001).toEqual(true)
    expect(b6 != c6 * 1.001).toEqual(true)
    var a7: NSNumber = -10 * 123.2
    var b7: NSNumber = -1232
    expect(a7 == b7).toEqual(true)
    expect(a7 != b7 * -1).toEqual(true)
    var a8: NSNumber = -101 * 123.201
    expect(a8 == -12443.301).toEqual(true)
    expect(a8 === -12443.301).toEqual(true)
    expect(a8 !== -12443.301 * 0.999).toEqual(true)
    expect(a8 != -12443.301 * 0.999999).toEqual(true)
    var a9: NSNumber = -0.02 * -123456
    expect(a9 == 2469.12).toEqual(true)
    expect(a9 === 2469.12).toEqual(true)
    expect(a9 != 2469.1201).toEqual(true)
    var a10: NSNumber = 123456789123456.123456789123456
    var b10: NSNumber = 123456789123456.123456789123456000000
    expect(a10 == b10).toEqual(true)
    expect(a10 === b10).toEqual(true)
    var num1: Any = 1.0
    var num2: NSNumber = 1
    console.log(num1 == num2, " at uni_modules/uts-tests/utssdk/Number.uts:386")
    var num3: Any = 112233
    var num4: NSNumber = 112233.0
    console.log(num3 == num4, " at uni_modules/uts-tests/utssdk/Number.uts:389")
    var u11: UTSJSONObject = UTSJSONObject([
        "name": "zhangsan",
        "age": 0 as NSNumber
    ], UTSSourceMapPosition("u11", "uni_modules/uts-tests/utssdk/Number.uts", 205, 17))
    u11["age2"] = 0.0
    var a22 = u11["age2"]
    console.log(a22 == 0, " at uni_modules/uts-tests/utssdk/Number.uts:408")
    console.log(a22 == 0.0, " at uni_modules/uts-tests/utssdk/Number.uts:409")
    console.log(a22 != 0, " at uni_modules/uts-tests/utssdk/Number.uts:410")
    console.log(a22 != 0.0, " at uni_modules/uts-tests/utssdk/Number.uts:411")
    })
    })
}
public func testMap() -> Result {
    return describe("Map", {
    () -> Void in
    test("size", {
    () -> Void in
    var map1: Map<String, String> = Map()
    map1.set("a", "alpha")
    map1.set("b", "beta")
    map1.set("g", "gamma")
    console.log(map1.size, " at uni_modules/uts-tests/utssdk/Map.uts:11")
    expect(map1.size).toEqual(3)
    map1.clear()
    expect(map1.size).toEqual(0)
    })
    test("clear", {
    () -> Void in
    var map1 = Map<String, String>()
    map1.set("bar", "baz")
    map1.set("1", "foo")
    map1.clear()
    console.log(map1.size, " at uni_modules/uts-tests/utssdk/Map.uts:25")
    expect(map1.size).toEqual(0)
    })
    test("delete", {
    () -> Void in
    var map1 = Map<String, String>()
    map1.set("bar", "foo")
    var ret1 = map1.delete("bar")
    console.log(ret1, " at uni_modules/uts-tests/utssdk/Map.uts:36")
    console.log(map1.has("bar"), " at uni_modules/uts-tests/utssdk/Map.uts:39")
    expect(ret1).toEqual(true)
    expect(map1.has("bar")).toEqual(false)
    })
    test("get", {
    () -> Void in
    var map1 = Map<String, String>()
    map1.set("bar", "foo")
    console.log(map1.get("bar"), " at uni_modules/uts-tests/utssdk/Map.uts:50")
    expect(map1.get("bar")).toEqual("foo")
    expect(map1.get("baz")).toEqual(nil)
    })
    test("has", {
    () -> Void in
    var map1 = Map<String, String>()
    map1.set("bar", "foo")
    console.log(map1.has("bar"), " at uni_modules/uts-tests/utssdk/Map.uts:62")
    console.log(map1.has("baz"), " at uni_modules/uts-tests/utssdk/Map.uts:65")
    expect(map1.has("bar")).toEqual(true)
    expect(map1.has("baz")).toEqual(false)
    })
    test("set", {
    () -> Void in
    var map1 = Map<String, String>()
    map1.set("bar", "foo")
    console.log(map1.get("bar"), " at uni_modules/uts-tests/utssdk/Map.uts:76")
    console.log(map1.get("baz"), " at uni_modules/uts-tests/utssdk/Map.uts:79")
    expect(map1.get("bar")).toEqual("foo")
    var map2 = Map<String, String>()
    map2.set("bar", "foo")
    expect(map2.get("bar")).toEqual("foo")
    map2.set("bar", "baz")
    expect(map2.get("bar")).toEqual("baz")
    var map3 = Map<NSNumber, NSNumber>()
    map3.set(111, 111)
    map3.set(222, 222)
    map3.set(333, 333)
    expect(map3.get(111)).toEqual(111)
    expect(map3.get(222)).toEqual(222)
    expect(map3.get(333)).toEqual(333)
    var map5 = Map<String, String>([
        [
            "key1",
            "value1"
        ],
        [
            "key2",
            "value2"
        ]
    ])
    expect(map5.get("key1")).toEqual("value1")
    expect(map5.get("key2")).toEqual("value2")
    map1 = Map()
    map1.set("key1", "abc")
    map1.set("key1", "def")
    console.log(map1.get("key1"), " at uni_modules/uts-tests/utssdk/Map.uts:115")
    })
    test("forEach", {
    () -> Void in
    var map1 = Map<String, String>()
    map1.set("key1", "value1")
    map1.set("key2", "value2")
    map1.set("key3", "value3")
    map1.forEach({
    (value: String, key: String, map: Map<String, String>) -> Void in
    console.log(key, " at uni_modules/uts-tests/utssdk/Map.uts:126")
    console.log(value, " at uni_modules/uts-tests/utssdk/Map.uts:127")
    })
    map1.forEach({
    (value: String, key: String, map: Map<String, String>) -> Void in
    expect(value).toEqual(map.get(key)!)
    })
    map1.forEach({
    (value, key) -> Void in
    expect(value).toEqual(map1.get(key)!)
    })
    })
    test("entries", {
    () -> Void in
    })
    test("keys", {
    () -> Void in
    })
    test("values", {
    () -> Void in
    })
    test("sample", {
    () -> Void in
    var map = Map<String, Any>()
    map.set("name", "zhangsan")
    map.set("age", 12)
    console.log(map, " at uni_modules/uts-tests/utssdk/Map.uts:179")
    var map1 = Map<String, Any>()
    map1.set("name", "zhangsan")
    map1.set("age", 12)
    var nameVal = map1.get("name")
    console.log(nameVal, " at uni_modules/uts-tests/utssdk/Map.uts:188")
    var map2 = Map<String, Any?>()
    map2.set("name", "zhangsan")
    map2.set("age", 12)
    map2.forEach({
    (value: Any?) -> Void in
    console.log(value, " at uni_modules/uts-tests/utssdk/Map.uts:198")
    })
    map2.forEach({
    (value: Any?, key: String) -> Void in
    console.log(key, " at uni_modules/uts-tests/utssdk/Map.uts:202")
    console.log(value, " at uni_modules/uts-tests/utssdk/Map.uts:203")
    })
    map2.forEach({
    (value: Any?, key: String, map: Map<String, Any?>) -> Void in
    console.log(value, " at uni_modules/uts-tests/utssdk/Map.uts:207")
    console.log(key, " at uni_modules/uts-tests/utssdk/Map.uts:208")
    console.log(map, " at uni_modules/uts-tests/utssdk/Map.uts:209")
    })
    })
    })
}
public func testSet() -> Result {
    return describe("Set", {
    () -> Void in
    test("size", {
    () -> Void in
    var set1 = UTSSet()
    var object1: UTSJSONObject = UTSJSONObject([
    ], UTSSourceMapPosition("object1", "uni_modules/uts-tests/utssdk/Set.uts", 7, 19))
    set1.add(42)
    set1.add("forty two")
    set1.add("forty two")
    set1.add(object1)
    console.log(set1.size, " at uni_modules/uts-tests/utssdk/Set.uts:15")
    expect(set1.size).toEqual(3)
    })
    test("add", {
    () -> Void in
    var set1 = UTSSet()
    set1.add(42)
    set1.add(42)
    set1.add(13)
    set1.forEach({
    (item) -> Void in
    console.log(item, " at uni_modules/uts-tests/utssdk/Set.uts:27")
    })
    set1.forEach({
    (item) -> Void in
    expect(set1.has(item)).toEqual(true)
    })
    console.log(set1, " at uni_modules/uts-tests/utssdk/Set.uts:36")
    var set2 = set1.add(66)
    console.log(set2, " at uni_modules/uts-tests/utssdk/Set.uts:38")
    })
    test("clear", {
    () -> Void in
    var set1 = UTSSet()
    set1.add(1)
    set1.add("foo")
    set1.clear()
    console.log(set1.size, " at uni_modules/uts-tests/utssdk/Set.uts:46")
    expect(set1.size).toEqual(0)
    })
    test("delete", {
    () -> Void in
    var set1 = UTSSet()
    set1.add(10)
    set1.add(20)
    set1.delete(10)
    console.log(set1.size, " at uni_modules/uts-tests/utssdk/Set.uts:58")
    expect(set1.size).toEqual(1)
    })
    test("has", {
    () -> Void in
    var set1 = UTSSet([
        1,
        2,
        3,
        4,
        5
    ])
    console.log(set1.has(1), " at uni_modules/uts-tests/utssdk/Set.uts:66")
    console.log(set1.has(5), " at uni_modules/uts-tests/utssdk/Set.uts:69")
    console.log(set1.has(6), " at uni_modules/uts-tests/utssdk/Set.uts:72")
    expect(set1.has(1)).toEqual(true)
    expect(set1.has(5)).toEqual(true)
    expect(set1.has(6)).toEqual(false)
    })
    test("forEach", {
    () -> Void in
    var set1 = UTSSet([
        "foo",
        "bar"
    ])
    var logSetElements = {
    (_ value: Any) -> Void in
    console.log(value, " at uni_modules/uts-tests/utssdk/Set.uts:84")
    }
    logSetElements = {
    (_ value: Any) -> Void in
    expect(set1.has(value)).toEqual(true)
    }
    set1.forEach(logSetElements)
    })
    test("entries", {
    () -> Void in
    })
    test("keys", {
    () -> Void in
    })
    test("values", {
    () -> Void in
    })
    })
}
public func testOperators() -> Result {
    return describe("Operators", {
    () -> Void in
    test("+", {
    () -> Void in
    expect("hello everyone").toEqual("hello everyone")
    func add(_ a: NSNumber, _ b: NSNumber) -> NSNumber {
        return a + b
    }
    expect(add(0, 0)).toEqual(0)
    expect(add(2, 2)).toEqual(4)
    expect(add(-2, -3)).toEqual(-5)
    expect(add(100, -100)).toEqual(0)
    expect(add(100, -0.00001)).toEqual(99.99999)
    expect(add(100, 0.00001)).toEqual(100.00001)
    expect(add(123456789, 987654321)).toEqual(1111111110)
    expect(add(1000000, 2000000)).toEqual(3000000)
    expect(add(-1000000, -2000000)).toEqual(-3000000)
    })
    test("+=", {
    () -> Void in
    var a: NSNumber = 2
    a += 3
    expect(a).toEqual(5)
    var b: String = "hello"
    b += " world"
    expect(b).toEqual("hello world")
    })
    test("=", {
    () -> Void in
    var x: NSNumber = 2
    var y: NSNumber = 3
    expect(x).toEqual(2)
    x = y + 1
    expect(x).toEqual(4)
    x = x * y
    expect(x).toEqual(12)
    })
    test("&", {
    () -> Void in
    var a: NSNumber = 5
    var b: NSNumber = 3
    expect(a & b).toEqual(1)
    })
    test("&=", {
    () -> Void in
    var a: NSNumber = 5
    a = a & 3
    expect(a).toEqual(1)
    })
    test("～", {
    () -> Void in
    var a: NSNumber = 5
    var b: NSNumber = -3
    expect(~a).toEqual(-6)
    expect(~b).toEqual(2)
    })
    test("|", {
    () -> Void in
    var a: NSNumber = 5
    var b: NSNumber = 3
    expect(a | b).toEqual(7)
    })
    test("|=", {
    () -> Void in
    var a: NSNumber = 5
    a = a | 3
    expect(a).toEqual(7)
    })
    test("^", {
    () -> Void in
    var a: NSNumber = 5
    var b: NSNumber = 3
    expect(a ^ b).toEqual(6)
    })
    test("^=", {
    () -> Void in
    var a: NSNumber = 5
    a = a ^ 3
    expect(a).toEqual(6)
    })
    test("--", {
    () -> Void in
    var x: NSNumber = 3
    var y = x--
    expect("""
x:\(x), y:\(y)
""").toEqual("x:2, y:3")
    var a: NSNumber = 3
    var b = --a
    expect("""
a:\(a), b:\(b)
""").toEqual("a:2, b:2")
    })
    test("/", {
    () -> Void in
    func divide(_ a: NSNumber, _ b: NSNumber) -> NSNumber {
        return a / b
    }
    expect(divide(10, 5)).toEqualNumber(2)
    expect(divide(-10, -5)).toEqualNumber(2)
    expect(divide(10, -5)).toEqualNumber(-2)
    expect(divide(-10, 5)).toEqualNumber(-2)
    expect(divide(0.1, 0.3)).toEqualNumber(0.33333333333333337)
    expect(divide(0.3, 0.1)).toEqualNumber(2.9999999999999996)
    expectNumber(divide(1.5, 0.5)).toEqualDouble(3)
    expect(divide(3, 2)).toEqualNumber(1.5)
    expect(divide(10, 3)).toEqualNumber(3.3333333333333335)
    expect(divide(3, 10)).toEqualNumber(0.3)
    expect(divide(1, 3)).toEqualNumber(0.3333333333333333)
    expect(divide(1000000, 2000000)).toEqualNumber(0.5)
    expect(divide(16788990011, 5)).toEqualNumber(3357798002.2)
    expect(divide(16788990015, 5)).toEqualNumber(3357798003)
    expectNumber(divide(16788990015, 10088990000)).toEqualDouble(1.6640902622561822)
    var utsNum1 = UTSiOS.consoleDebugError(JSON.parse("0.123456"), " at uni_modules/uts-tests/utssdk/Operators.uts:121")! as! NSNumber
    var utsNum2 = UTSiOS.consoleDebugError(JSON.parse("0.123456"), " at uni_modules/uts-tests/utssdk/Operators.uts:122")! as! NSNumber
    var utsNum3 = utsNum1 / utsNum2
    expect(utsNum3).toEqualNumber(1)
    var utsNum4 = (0.030864 as! NSNumber) / utsNum2
    expect(utsNum4).toEqualNumber(0.25)
    })
    test("/=", {
    () -> Void in
    var a: NSNumber = 3
    a /= 2
    expect(a).toEqual(1.5)
    })
    test("==", {
    () -> Void in
    expect(1 == 1).toEqual(true)
    expect("hello" == "hello").toEqual(true)
    })
    test(">", {
    () -> Void in
    expect(5 > 3).toEqual(true)
    expect(3 > 3).toEqual(false)
    expect("ab" > "aa").toEqual(true)
    })
    test("++", {
    () -> Void in
    var x: NSNumber = 3
    var y = x++
    expect("""
x:\(x), y:\(y)
""").toEqual("x:4, y:3")
    var a: NSNumber = 3
    var b = ++a
    expect("""
a:\(a), b:\(b)
""").toEqual("a:4, b:4")
    })
    test("!=", {
    () -> Void in
    expect(1 != 1).toEqual(false)
    expect("hello" != "hello").toEqual(false)
    })
    test("<<", {
    () -> Void in
    var a: NSNumber = 5
    var b: NSNumber = 2
    expect(a << b).toEqual(20)
    })
    test("<<=", {
    () -> Void in
    var a: NSNumber = 5
    a = a << 2
    expect(a).toEqual(20)
    })
    test("<", {
    () -> Void in
    expect(5 < 3).toEqual(false)
    expect(3 < 3).toEqual(false)
    expect("aa" < "ab").toEqual(true)
    })
    test("<=", {
    () -> Void in
    expect(5 <= 3).toEqual(false)
    expect(3 <= 3).toEqual(true)
    expect("aa" <= "ab").toEqual(true)
    })
    test("&&", {
    () -> Void in
    var a: NSNumber = 3
    var b: NSNumber = -2
    expect(a > 0 && b > 0).toEqual(false)
    })
    test("!", {
    () -> Void in
    var a: NSNumber = 3
    var b: NSNumber = -2
    expect(!(a > 0 || b > 0)).toEqual(false)
    })
    test("??=", {
    () -> Void in
    var a: UTSJSONObject = UTSJSONObject([
        "duration": 50 as NSNumber
    ], UTSSourceMapPosition("a", "uni_modules/uts-tests/utssdk/Operators.uts", 193, 19))
    a["speed"] = a["speed"] ?? 25
    expect(a["speed"]).toEqual(25)
    a["duration"] = a["duration"] ?? 10
    expect(a["duration"]).toEqual(50)
    })
    test("||", {
    () -> Void in
    var a: NSNumber = 3
    var b: NSNumber = -2
    expect(a > 0 || b > 0).toEqual(true)
    })
    test("*", {
    () -> Void in
    func multiply(_ a: NSNumber, _ b: NSNumber) -> NSNumber {
        return a * b
    }
    expect(multiply(10, 0)).toEqual(0)
    expect(multiply(-10, 0)).toEqual(0)
    expect(multiply(10, 1)).toEqual(10)
    expect(multiply(1, 10)).toEqual(10)
    expect(multiply(1, -10)).toEqual(-10)
    expect(multiply(2, 3)).toEqual(6)
    expect(multiply(0.2, 0.3)).toEqual(0.06)
    expectNumber(multiply(1.5, 6)).toEqualDouble(9)
    expectNumber(multiply(1000, 0.001)).toEqualDouble(1)
    expectNumber(multiply(1000, -0.001)).toEqualDouble(-1)
    expectNumber(multiply(1000, -0.001)).toEqualDouble(-1)
    expect(multiply(9999, 9999)).toEqual(99980001)
    expect(multiply(100000000, 10)).toEqual(1000000000)
    })
    test("*=", {
    () -> Void in
    var a: NSNumber = 2
    a *= 3
    expect(a).toEqual(6)
    })
    test("??", {
    () -> Void in
    var foo = nil ?? "default string"
    expect(foo).toEqual("default string")
    var baz = 0 ?? 42
    expect(baz).toEqual(0)
    })
    test("?.", {
    () -> Void in
    class Cat : UTSObject, IUTSSourceMap {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("Cat", "uni_modules/uts-tests/utssdk/Operators.uts", 241, 18)
        }
        var name: String!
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
        public init(_ obj: UTSJSONObject) {
            self.name = obj["name"] as! String
        }
    }
    class Adventurer : UTSObject, IUTSSourceMap {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("Adventurer", "uni_modules/uts-tests/utssdk/Operators.uts", 244, 18)
        }
        var name: String!
        var cat: Cat?
        var cats: Array<Cat>?
        public subscript(_ key: String) -> Any? {
            get {
                return utsSubscriptGetValue(key)
            }
            set {
                switch(key){
                    case "name":
                        self.name = try! utsSubscriptCheckValue(newValue)
                    case "cat":
                        self.cat = try! utsSubscriptCheckValueIfPresent(newValue)
                    case "cats":
                        self.cats = try! utsSubscriptCheckValueIfPresent(newValue)
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.name = obj["name"] as! String
            self.cat = obj["cat"] as! Cat?
            self.cats = obj["cats"] as! Array<Cat>?
        }
    }
    var adventurer1 = Adventurer(UTSJSONObject([
        "name": "Alice",
        "cat": Cat(UTSJSONObject([
            "name": "Dinah"
        ]))
    ]))
    expect(adventurer1.cat?.name).toEqual("Dinah")
    var adventurer2 = Adventurer(UTSJSONObject([
        "name": "Alice"
    ]))
    expect(adventurer2.cat?.name).toEqual(nil)
    var adventurers = [
        Adventurer(UTSJSONObject([
            "name": "Alice",
            "cats": [
                Cat(UTSJSONObject([
                    "name": "Dinah"
                ]))
            ]
        ]))
    ] as! [Adventurer]
    expect(adventurers[0].cats?[0].name).toEqual("Dinah")
    })
    test("%", {
    () -> Void in
    expect(3).toEqual(3)
    expect(-13 % 5).toEqual(-3)
    expect(0).toEqual(0)
    expect(-4 % 2).toEqual(-0)
    })
    test("%=", {
    () -> Void in
    var a: NSNumber = 3
    a %= 2
    expect(a).toEqual(1)
    })
    test(">>", {
    () -> Void in
    var a: NSNumber = 5
    var b: NSNumber = 2
    var c: NSNumber = -5
    expect(a >> b).toEqual(1)
    expect(c >> b).toEqual(-2)
    expect(-1150833019).toEqual(-1150833019)
    })
    test(">>=", {
    () -> Void in
    var a: NSNumber = 5
    a = a >> 2
    expect(a).toEqual(1)
    var b: NSNumber = -5
    b = b >> 2
    expect(b).toEqual(-2)
    })
    test("===", {
    () -> Void in
    expect(1 == 1).toEqual(true)
    expect("hello" == "hello").toEqual(true)
    })
    test("!==", {
    () -> Void in
    expect(1 != 1).toEqual(false)
    expect("hello" != "hello").toEqual(false)
    })
    test("-", {
    () -> Void in
    func subtract(_ a: NSNumber, _ b: NSNumber) -> NSNumber {
        return a - b
    }
    expect(subtract(3, 3)).toEqual(0)
    expect(subtract(5, 3)).toEqual(2)
    expect(subtract(-5, -3)).toEqual(-2)
    expect(subtract(-5, 3)).toEqual(-8)
    expect(subtract(5, -3)).toEqual(8)
    expect(subtract(5, 0)).toEqual(5)
    expectNumber(subtract(1.5, 0.5)).toEqualDouble(1)
    expect(subtract(5.5, 2)).toEqual(3.5)
    expect(subtract(5.5, 2)).toEqual(3.5)
    expect(subtract(2.22, 1.11)).toEqual(1.11)
    expect(subtract(10000000000, 1)).toEqual(9999999999)
    expect(subtract(-10000000000, 1)).toEqual(-10000000001)
    })
    test("-=", {
    () -> Void in
    var a: NSNumber = 2
    a -= 3
    expect(a).toEqual(-1)
    })
    test(">>>", {
    () -> Void in
    var a: NSNumber = 5
    var b: NSNumber = 2
    expect(a >>> b).toEqual(1)
    var t1l: NSNumber = 3055341859
    var t2l = t1l >>> 0
    expect(t1l).toEqual(3055341859)
    expect(t2l).toEqual(3055341859)
    })
    test(">>>=", {
    () -> Void in
    var a: NSNumber = 5
    a = a >>> 2
    expect(a).toEqual(1)
    })
    test("in", {
    () -> Void in
    var a: UTSJSONObject = UTSJSONObject([
        "a": 1 as NSNumber
    ], UTSSourceMapPosition("a", "uni_modules/uts-tests/utssdk/Operators.uts", 349, 19))
    expect(resolveInOperator(a, "a")).toEqual(true)
    expect(resolveInOperator(a, "b")).toEqual(false)
    var a2: UTSJSONObject = UTSJSONObject([
        "name": "张三"
    ], UTSSourceMapPosition("a2", "uni_modules/uts-tests/utssdk/Operators.uts", 352, 19))
    a2["age"] = 12
    expect(resolveInOperator(a2, "age")).toEqual(true)
    expect(resolveInOperator(a2, "age2")).toEqual(false)
    })
    test("float_number_format", {
    () -> Void in
    var r1: NSNumber = 1 + -1.1
    expect(r1).toEqual(-0.10000000000000009)
    var r2: NSNumber = -0.1 * 1.1
    expect(r2).toEqual(-0.11000000000000001)
    var r3 = (-0.1 as! NSNumber) / 1.1
    expect(r3).toEqual(-0.09090909090909091)
    var r4: NSNumber = 1 % -0.1
    expect(r4).toEqual(0.09999999999999995)
    var inc = Math.PI / 180.0
    expect(inc).toEqual(0.017453292519943295)
    inc = Math.abs(-109)
    expect(inc).toEqual(109)
    })
    })
}
public func testMath() -> Result {
    return describe("Math", {
    () -> Void in
    test("E", {
    () -> Void in
    func getNapier() -> NSNumber {
        return Math.E
    }
    console.log(getNapier(), " at uni_modules/uts-tests/utssdk/Math.uts:10")
    })
    test("LN10", {
    () -> Void in
    func getNatLog10() -> NSNumber {
        return Math.LN10
    }
    console.log(getNatLog10(), " at uni_modules/uts-tests/utssdk/Math.uts:21")
    expect(getNatLog10()).toEqual(2.302585092994046)
    })
    test("LN2", {
    () -> Void in
    func getNatLog2() -> NSNumber {
        return Math.LN2
    }
    console.log(getNatLog2(), " at uni_modules/uts-tests/utssdk/Math.uts:32")
    expect(getNatLog2()).toEqual(0.6931471805599453)
    })
    test("LOG10E", {
    () -> Void in
    func getLog10e() -> NSNumber {
        return Math.LOG10E
    }
    console.log(getLog10e(), " at uni_modules/uts-tests/utssdk/Math.uts:42")
    expect(getLog10e()).toEqual(0.4342944819032518)
    })
    test("LOG2E", {
    () -> Void in
    func getLog2e() -> NSNumber {
        return Math.LOG2E
    }
    console.log(getLog2e(), " at uni_modules/uts-tests/utssdk/Math.uts:52")
    expect(getLog2e()).toEqual(1.4426950408889634)
    })
    test("PI", {
    () -> Void in
    func calculateCircumference(_ radius: NSNumber) -> NSNumber {
        return 2 * Math.PI * radius
    }
    console.log(calculateCircumference(1), " at uni_modules/uts-tests/utssdk/Math.uts:62")
    expect(calculateCircumference(1)).toEqual(6.283185307179586)
    })
    test("SQRT1_2", {
    () -> Void in
    func getRoot1_2() -> NSNumber {
        return Math.SQRT1_2
    }
    console.log(getRoot1_2(), " at uni_modules/uts-tests/utssdk/Math.uts:73")
    expect(getRoot1_2()).toEqual(0.7071067811865476)
    })
    test("SQRT2", {
    () -> Void in
    func getRoot2() -> NSNumber {
        return Math.SQRT2
    }
    console.log(getRoot2(), " at uni_modules/uts-tests/utssdk/Math.uts:84")
    expect(getRoot2()).toEqual(1.4142135623730951)
    })
    test("abs", {
    () -> Void in
    func difference(_ a: NSNumber, _ b: NSNumber) -> NSNumber {
        return Math.abs(a - b)
    }
    console.log(difference(3, 5), " at uni_modules/uts-tests/utssdk/Math.uts:97")
    console.log(difference(5, 3), " at uni_modules/uts-tests/utssdk/Math.uts:100")
    console.log(difference(1.23456, 7.89012), " at uni_modules/uts-tests/utssdk/Math.uts:103")
    expect(difference(3, 5)).toEqual(2)
    expect(difference(5, 3)).toEqual(2)
    expect(difference(1.23456, 7.89012)).toEqual(6.6555599999999995)
    var utsNumber1 = UTSiOS.consoleDebugError(JSON.parse("-160"), " at uni_modules/uts-tests/utssdk/Math.uts:99")! as! NSNumber
    expect(Math.abs(utsNumber1)).toEqual(160)
    var utsNumber2 = Math.abs(0) - 0.123456
    expect(Math.abs(utsNumber2)).toEqual(0.123456)
    })
    test("acos", {
    () -> Void in
    console.log(Math.acos(-1), " at uni_modules/uts-tests/utssdk/Math.uts:121")
    console.log(Math.acos(0), " at uni_modules/uts-tests/utssdk/Math.uts:128")
    console.log(Math.acos(1), " at uni_modules/uts-tests/utssdk/Math.uts:131")
    expect(Math.acos(0)).toEqual(1.5707963267948966)
    expect(Math.acos(1)).toEqual(0)
    })
    test("acosh", {
    () -> Void in
    console.log(Math.acosh(1), " at uni_modules/uts-tests/utssdk/Math.uts:142")
    console.log(Math.acosh(2), " at uni_modules/uts-tests/utssdk/Math.uts:149")
    console.log(Math.acosh(2.5), " at uni_modules/uts-tests/utssdk/Math.uts:152")
    expect(Math.acosh(1)).toEqual(0)
    expectNumber(Math.acosh(2)).toEqualDouble(1.3169578969248166)
    expectNumber(Math.acosh(2.5)).toEqualDouble(1.566799236972411)
    })
    test("asin", {
    () -> Void in
    console.log(Math.asin(-1), " at uni_modules/uts-tests/utssdk/Math.uts:168")
    console.log(Math.asin(0), " at uni_modules/uts-tests/utssdk/Math.uts:171")
    console.log(Math.asin(0.5), " at uni_modules/uts-tests/utssdk/Math.uts:174")
    console.log(Math.asin(1), " at uni_modules/uts-tests/utssdk/Math.uts:177")
    expect(Math.asin(-1)).toEqual(-1.5707963267948966)
    expect(Math.asin(0)).toEqual(0)
    expect(Math.asin(1)).toEqual(1.5707963267948966)
    })
    test("asinh", {
    () -> Void in
    console.log(Math.asinh(1), " at uni_modules/uts-tests/utssdk/Math.uts:194")
    console.log(Math.asinh(0), " at uni_modules/uts-tests/utssdk/Math.uts:197")
    console.log(Math.asinh(-1), " at uni_modules/uts-tests/utssdk/Math.uts:200")
    console.log(Math.asinh(2), " at uni_modules/uts-tests/utssdk/Math.uts:203")
    expectNumber(Math.asinh(1)).toEqualDouble(0.881373587019543)
    expectNumber(Math.asinh(0)).toEqualDouble(0)
    expectNumber(Math.asinh(-1)).toEqualDouble(-0.881373587019543)
    expectNumber(Math.asinh(2)).toEqualDouble(1.4436354751788103)
    })
    test("atan", {
    () -> Void in
    console.log(Math.atan(1), " at uni_modules/uts-tests/utssdk/Math.uts:220")
    console.log(Math.atan(0), " at uni_modules/uts-tests/utssdk/Math.uts:223")
    expect(Math.atan(1)).toEqual(0.7853981633974483)
    expect(Math.atan(0)).toEqual(0)
    })
    test("atan2", {
    () -> Void in
    console.log(Math.atan2(90, 15), " at uni_modules/uts-tests/utssdk/Math.uts:233")
    console.log(Math.atan2(15, 90), " at uni_modules/uts-tests/utssdk/Math.uts:236")
    expect(Math.atan2(90, 15)).toEqual(1.4056476493802699)
    expectNumber(Math.atan2(15, 90)).toEqualDouble(0.16514867741462683)
    })
    test("atanh", {
    () -> Void in
    console.log(Math.atanh(0), " at uni_modules/uts-tests/utssdk/Math.uts:250")
    expect(Math.atanh(0)).toEqual(0)
    })
    test("cbrt", {
    () -> Void in
    })
    test("ceil", {
    () -> Void in
    console.log(Math.ceil(0.95), " at uni_modules/uts-tests/utssdk/Math.uts:266")
    console.log(Math.ceil(4), " at uni_modules/uts-tests/utssdk/Math.uts:273")
    console.log(Math.ceil(7.004), " at uni_modules/uts-tests/utssdk/Math.uts:276")
    console.log(Math.ceil(-7.004), " at uni_modules/uts-tests/utssdk/Math.uts:279")
    console.log(Math.ceil(37110233000.223), " at uni_modules/uts-tests/utssdk/Math.uts:282")
    console.log(Math.ceil(-37110233000.223), " at uni_modules/uts-tests/utssdk/Math.uts:285")
    expect(Math.ceil(0.95)).toEqual(1)
    expect(Math.ceil(4)).toEqual(4)
    expect(Math.ceil(7.004)).toEqual(8)
    expect(Math.ceil(-7.004)).toEqual(-7)
    expect(Math.ceil(37110233000.223)).toEqual(37110233001)
    expect(Math.ceil(-37110233000.223)).toEqual(-37110233000)
    })
    test("clz32", {
    () -> Void in
    console.log(Math.clz32(1000), " at uni_modules/uts-tests/utssdk/Math.uts:298")
    expect(Math.clz32(NaN)).toEqual(32)
    expect(Math.clz32(1)).toEqual(31)
    expect(Math.clz32(1000)).toEqual(22)
    expect(Math.clz32(0)).toEqual(32)
    expect(Math.clz32(3.5)).toEqual(30)
    })
    test("cos", {
    () -> Void in
    console.log(Math.cos(0), " at uni_modules/uts-tests/utssdk/Math.uts:310")
    console.log(Math.cos(1), " at uni_modules/uts-tests/utssdk/Math.uts:313")
    expect(Math.cos(0)).toEqual(1.0)
    expect(Math.cos(1)).toEqual(0.5403023058681398)
    })
    test("cosh", {
    () -> Void in
    console.log(Math.cosh(0), " at uni_modules/uts-tests/utssdk/Math.uts:323")
    console.log(Math.cosh(1), " at uni_modules/uts-tests/utssdk/Math.uts:326")
    console.log(Math.cosh(-1), " at uni_modules/uts-tests/utssdk/Math.uts:329")
    expect(Math.cosh(0)).toEqual(1.0)
    expectNumber(Math.cosh(1)).toEqualDouble(1.5430806348152437)
    expectNumber(Math.cosh(-1)).toEqualDouble(1.5430806348152437)
    })
    test("exp", {
    () -> Void in
    console.log(Math.exp(-1), " at uni_modules/uts-tests/utssdk/Math.uts:340")
    console.log(Math.exp(0), " at uni_modules/uts-tests/utssdk/Math.uts:343")
    console.log(Math.exp(1), " at uni_modules/uts-tests/utssdk/Math.uts:346")
    expectNumber(Math.exp(-1)).toEqualDouble(0.36787944117144233)
    expect(Math.exp(0)).toEqual(1.0)
    })
    test("expm1", {
    () -> Void in
    console.log(Math.expm1(1), " at uni_modules/uts-tests/utssdk/Math.uts:357")
    console.log(Math.expm1(-38), " at uni_modules/uts-tests/utssdk/Math.uts:360")
    expectNumber(Math.expm1(1)).toEqualDouble(1.718281828459045)
    expectNumber(Math.expm1(-38)).toEqualDouble(-1)
    })
    test("floor", {
    () -> Void in
    console.log(Math.floor(5.95), " at uni_modules/uts-tests/utssdk/Math.uts:369")
    console.log(Math.floor(5.05), " at uni_modules/uts-tests/utssdk/Math.uts:372")
    console.log(Math.floor(5), " at uni_modules/uts-tests/utssdk/Math.uts:375")
    console.log(Math.floor(-5.05), " at uni_modules/uts-tests/utssdk/Math.uts:378")
    console.log(Math.floor(37110233000.223), " at uni_modules/uts-tests/utssdk/Math.uts:381")
    console.log(Math.floor(-37110233000.223), " at uni_modules/uts-tests/utssdk/Math.uts:384")
    expect(Math.floor(5.95)).toEqual(5)
    expect(Math.floor(5.05)).toEqual(5)
    expect(Math.floor(5)).toEqual(5)
    expect(Math.floor(-5.05)).toEqual(-6)
    expect(Math.floor(37110233000.223)).toEqual(37110233000)
    expect(Math.floor(-37110233000.223)).toEqual(-37110233001)
    })
    test("fround", {
    () -> Void in
    console.log(Math.fround(1.5), " at uni_modules/uts-tests/utssdk/Math.uts:403")
    console.log(Math.fround(1.337), " at uni_modules/uts-tests/utssdk/Math.uts:406")
    expect(Math.fround(NaN)).toEqual(NaN)
    expect(Math.fround(1.5)).toEqual(1.5)
    expectNumber(Math.fround(1.337)).toEqualDouble(1.3370000123977661)
    })
    test("log", {
    () -> Void in
    console.log(Math.log(1), " at uni_modules/uts-tests/utssdk/Math.uts:427")
    console.log(Math.log(10), " at uni_modules/uts-tests/utssdk/Math.uts:430")
    expect(Math.log(1)).toEqual(0.0)
    expect(Math.log(10)).toEqual(2.302585092994046)
    })
    test("log10", {
    () -> Void in
    console.log(Math.log10(10), " at uni_modules/uts-tests/utssdk/Math.uts:440")
    console.log(Math.log10(100), " at uni_modules/uts-tests/utssdk/Math.uts:443")
    console.log(Math.log10(1), " at uni_modules/uts-tests/utssdk/Math.uts:446")
    expect(Math.log10(10)).toEqual(1.0)
    expect(Math.log10(100)).toEqual(2.0)
    expect(Math.log10(1)).toEqual(0.0)
    })
    test("log1p", {
    () -> Void in
    console.log(Math.log1p(Math.E - 1), " at uni_modules/uts-tests/utssdk/Math.uts:457")
    console.log(Math.log1p(0), " at uni_modules/uts-tests/utssdk/Math.uts:460")
    expect(Math.log1p(Math.E - 1)).toEqual(1.0)
    expect(Math.log1p(0)).toEqual(0.0)
    })
    test("log2", {
    () -> Void in
    console.log(Math.log2(2), " at uni_modules/uts-tests/utssdk/Math.uts:470")
    console.log(Math.log2(1024), " at uni_modules/uts-tests/utssdk/Math.uts:473")
    console.log(Math.log2(1), " at uni_modules/uts-tests/utssdk/Math.uts:476")
    expect(Math.log2(2)).toEqual(1.0)
    expect(Math.log2(1024)).toEqual(10.0)
    expect(Math.log2(1)).toEqual(0.0)
    })
    test("max", {
    () -> Void in
    console.log(Math.max(1, 3, 2), " at uni_modules/uts-tests/utssdk/Math.uts:487")
    console.log(Math.max(-1, -3, -2), " at uni_modules/uts-tests/utssdk/Math.uts:490")
    expect(Math.max(1, 3, 2)).toEqual(3)
    expect(Math.max(-1, -3, -2)).toEqual(-1)
    })
    test("min", {
    () -> Void in
    console.log(Math.min(2, 3, 1), " at uni_modules/uts-tests/utssdk/Math.uts:499")
    console.log(Math.min(-2, -3, -1), " at uni_modules/uts-tests/utssdk/Math.uts:502")
    expect(Math.min(2, 3, 1)).toEqual(1)
    expect(Math.min(-2, -3, -1)).toEqual(-3)
    })
    test("pow", {
    () -> Void in
    console.log(Math.pow(7, 3), " at uni_modules/uts-tests/utssdk/Math.uts:511")
    console.log(Math.pow(4, 0.5), " at uni_modules/uts-tests/utssdk/Math.uts:514")
    expectNumber(Math.pow(7, 3)).toEqualDouble(343)
    expectNumber(Math.pow(4, 0.5)).toEqualDouble(2)
    })
    test("random", {
    () -> Void in
    func getRandomInt(_ max: NSNumber) -> NSNumber {
        return Math.floor(Math.random() * max)
    }
    console.log(getRandomInt(getRandomInt(1)), " at uni_modules/uts-tests/utssdk/Math.uts:527")
    expect(getRandomInt(getRandomInt(1))).toEqual(0)
    })
    test("sign", {
    () -> Void in
    console.log(Math.sign(3), " at uni_modules/uts-tests/utssdk/Math.uts:535")
    console.log(Math.sign(-3), " at uni_modules/uts-tests/utssdk/Math.uts:538")
    console.log(Math.sign(0), " at uni_modules/uts-tests/utssdk/Math.uts:541")
    expect(Math.sign(3)).toEqual(1)
    expect(Math.sign(-3)).toEqual(-1)
    expect(Math.sign(0)).toEqual(0)
    })
    test("sin", {
    () -> Void in
    console.log(Math.sin(0), " at uni_modules/uts-tests/utssdk/Math.uts:550")
    console.log(Math.sin(1), " at uni_modules/uts-tests/utssdk/Math.uts:553")
    expect(Math.sin(0)).toEqual(0.0)
    expect(Math.sin(1)).toEqual(0.8414709848078965)
    })
    test("sinh", {
    () -> Void in
    console.log(Math.sinh(0), " at uni_modules/uts-tests/utssdk/Math.uts:563")
    console.log(Math.sinh(1), " at uni_modules/uts-tests/utssdk/Math.uts:566")
    expect(Math.sinh(0)).toEqual(0.0)
    expect(Math.sinh(1)).toEqual(1.1752011936438014)
    })
    test("sqrt", {
    () -> Void in
    func calcHypotenuse(_ a: NSNumber, _ b: NSNumber) -> NSNumber {
        return Math.sqrt((a * a) + (b * b))
    }
    console.log(calcHypotenuse(3, 4), " at uni_modules/uts-tests/utssdk/Math.uts:579")
    console.log(calcHypotenuse(5, 12), " at uni_modules/uts-tests/utssdk/Math.uts:582")
    console.log(calcHypotenuse(0, 0), " at uni_modules/uts-tests/utssdk/Math.uts:585")
    expect(calcHypotenuse(3, 4)).toEqual(5.0)
    expect(calcHypotenuse(5, 12)).toEqual(13.0)
    expect(calcHypotenuse(0, 0)).toEqual(0.0)
    })
    test("tan", {
    () -> Void in
    console.log(Math.tan(0), " at uni_modules/uts-tests/utssdk/Math.uts:596")
    console.log(Math.tan(1), " at uni_modules/uts-tests/utssdk/Math.uts:599")
    expect(Math.tan(0)).toEqual(0.0)
    })
    test("tanh", {
    () -> Void in
    console.log(Math.tanh(-1), " at uni_modules/uts-tests/utssdk/Math.uts:609")
    console.log(Math.tanh(0), " at uni_modules/uts-tests/utssdk/Math.uts:612")
    console.log(Math.tanh(1), " at uni_modules/uts-tests/utssdk/Math.uts:615")
    expect(Math.tanh(-1)).toEqual(-0.7615941559557649)
    expect(Math.tanh(0)).toEqual(0.0)
    expect(Math.tanh(1)).toEqual(0.7615941559557649)
    })
    test("trunc", {
    () -> Void in
    console.log(Math.trunc(13.37), " at uni_modules/uts-tests/utssdk/Math.uts:626")
    console.log(Math.trunc(42.84), " at uni_modules/uts-tests/utssdk/Math.uts:629")
    console.log(Math.trunc(0.123), " at uni_modules/uts-tests/utssdk/Math.uts:632")
    expect(Math.trunc(13.37)).toEqual(13)
    expect(Math.trunc(42.84)).toEqual(42)
    expect(Math.trunc(0.123)).toEqual(0)
    })
    test("round", {
    () -> Void in
    expect(Math.round(0.9)).toEqual(1)
    expect(Math.round(5.95)).toEqual(6)
    expect(Math.round(-5.05)).toEqual(-5)
    expect(Math.round(37110233000.223)).toEqual(37110233000)
    expect(Math.round(-37110233000.223)).toEqual(-37110233000)
    })
    })
}
public func testRegExp() -> Result {
    return describe("RegExp", {
    () -> Void in
    test("constructor", {
    () -> Void in
    })
    test("dotAll", {
    () -> Void in
    var regex1 = UTSRegExp("foo", "s")
    console.log(regex1.dotAll, " at uni_modules/uts-tests/utssdk/RegExp.uts:589")
    var regex2 = UTSRegExp("bar")
    console.log(regex2.dotAll, " at uni_modules/uts-tests/utssdk/RegExp.uts:593")
    expect(regex1.dotAll).toEqual(true)
    expect(regex2.dotAll).toEqual(false)
    })
    test("flags", {
    () -> Void in
    var regex1 = UTSRegExp("foo", "ig")
    console.log(regex1.flags, " at uni_modules/uts-tests/utssdk/RegExp.uts:603")
    var regex2 = UTSRegExp("bar", "myu")
    console.log(regex2.flags, " at uni_modules/uts-tests/utssdk/RegExp.uts:607")
    var regex3 = UTSRegExp("bar")
    console.log(regex3.flags, " at uni_modules/uts-tests/utssdk/RegExp.uts:611")
    expect(regex1.flags).toEqual("gi")
    expect(regex2.flags).toEqual("muy")
    expect(regex3.flags).toEqual("")
    })
    test("global", {
    () -> Void in
    var regex1 = UTSRegExp("foo", "g")
    console.log(regex1.global, " at uni_modules/uts-tests/utssdk/RegExp.uts:622")
    var regex2 = UTSRegExp("bar")
    console.log(regex2.global, " at uni_modules/uts-tests/utssdk/RegExp.uts:626")
    expect(regex1.global).toEqual(true)
    expect(regex2.global).toEqual(false)
    })
    test("hasIndices", {
    () -> Void in
    var regex1 = UTSRegExp("foo", "d")
    console.log(regex1.hasIndices, " at uni_modules/uts-tests/utssdk/RegExp.uts:637")
    var regex2 = UTSRegExp("bar")
    console.log(regex2.hasIndices, " at uni_modules/uts-tests/utssdk/RegExp.uts:641")
    expect(regex1.hasIndices).toEqual(true)
    expect(regex2.hasIndices).toEqual(false)
    })
    test("ignoreCase", {
    () -> Void in
    var regex1 = UTSRegExp("foo", "i")
    console.log(regex1.ignoreCase, " at uni_modules/uts-tests/utssdk/RegExp.uts:652")
    var regex2 = UTSRegExp("bar")
    console.log(regex2.ignoreCase, " at uni_modules/uts-tests/utssdk/RegExp.uts:656")
    expect(regex1.ignoreCase).toEqual(true)
    expect(regex2.ignoreCase).toEqual(false)
    })
    test("RegExpExecArray", {
    () -> Void in
    })
    test("lastIndex", {
    () -> Void in
    var regex = UTSRegExp("ab", "g")
    var str = "ab ab ab"
    var result1 = regex.exec(str)!
    console.log(result1.index, " at uni_modules/uts-tests/utssdk/RegExp.uts:678")
    var ret1 = regex.lastIndex
    console.log(ret1, " at uni_modules/uts-tests/utssdk/RegExp.uts:680")
    var result2 = regex.exec(str)!
    console.log(result2.index, " at uni_modules/uts-tests/utssdk/RegExp.uts:686")
    var ret2 = regex.lastIndex
    console.log(ret2, " at uni_modules/uts-tests/utssdk/RegExp.uts:688")
    var result3 = regex.exec(str)!
    console.log(result3.index, " at uni_modules/uts-tests/utssdk/RegExp.uts:694")
    var ret3 = regex.lastIndex
    console.log(ret3, " at uni_modules/uts-tests/utssdk/RegExp.uts:696")
    expect(result1.index).toEqual(0)
    expect(ret1).toEqual(2)
    expect(result2.index).toEqual(3)
    expect(ret2).toEqual(5)
    expect(result3.index).toEqual(6)
    expect(ret3).toEqual(8)
    })
    test("multiline", {
    () -> Void in
    var regex1 = UTSRegExp("foo", "m")
    console.log(regex1.multiline, " at uni_modules/uts-tests/utssdk/RegExp.uts:715")
    var regex2 = UTSRegExp("bar")
    console.log(regex2.multiline, " at uni_modules/uts-tests/utssdk/RegExp.uts:719")
    expect(regex1.multiline).toEqual(true)
    expect(regex2.multiline).toEqual(false)
    })
    test("source", {
    () -> Void in
    var regex1 = UTSRegExp("foo", "ig")
    console.log(regex1.source, " at uni_modules/uts-tests/utssdk/RegExp.uts:730")
    var regex2 = UTSRegExp("bar")
    console.log(regex2.source, " at uni_modules/uts-tests/utssdk/RegExp.uts:734")
    var regex3 = UTSRegExp("\\w+", "gi")
    console.log(regex3.source, " at uni_modules/uts-tests/utssdk/RegExp.uts:738")
    var regex4 = UTSRegExp("\\d+", "ig")
    console.log(regex4.source, " at uni_modules/uts-tests/utssdk/RegExp.uts:742")
    expect(regex1.source).toEqual("foo")
    expect(regex2.source).toEqual("bar")
    expect(regex3.source).toEqual("\\w+")
    expect(regex4.source).toEqual("\\d+")
    })
    test("sticky", {
    () -> Void in
    var str1 = "table football"
    var regex1 = UTSRegExp("foo", "y")
    regex1.lastIndex = 6
    console.log(regex1.sticky, " at uni_modules/uts-tests/utssdk/RegExp.uts:758")
    var ret = regex1.test(str1)
    console.log(ret, " at uni_modules/uts-tests/utssdk/RegExp.uts:761")
    regex1.lastIndex = 0
    console.log(regex1.test(str1), " at uni_modules/uts-tests/utssdk/RegExp.uts:765")
    expect(regex1.sticky).toEqual(true)
    expect(regex1.test(str1)).toEqual(false)
    })
    test("reg-replace-innervar", {
    () -> Void in
    })
    test("reg-speed-0", {
    () -> Void in
    })
    test("reg-speed-1", {
    () -> Void in
    })
    test("test", {
    () -> Void in
    var str = "table football"
    var regex = UTSRegExp("foo*")
    var globalRegex = UTSRegExp("foo*", "g")
    console.log(regex.test(str), " at uni_modules/uts-tests/utssdk/RegExp.uts:821")
    console.log(globalRegex.lastIndex, " at uni_modules/uts-tests/utssdk/RegExp.uts:824")
    console.log(globalRegex.test(str), " at uni_modules/uts-tests/utssdk/RegExp.uts:827")
    console.log(globalRegex.lastIndex, " at uni_modules/uts-tests/utssdk/RegExp.uts:830")
    console.log(globalRegex.test(str), " at uni_modules/uts-tests/utssdk/RegExp.uts:833")
    expect(regex.test(str)).toEqual(true)
    expect(globalRegex.lastIndex).toEqual(0)
    expect(globalRegex.test(str)).toEqual(true)
    expect(globalRegex.lastIndex).toEqual(9)
    expect(globalRegex.test(str)).toEqual(false)
    var re = UTSRegExp("hello", "g")
    var str1 = "hello world"
    var str2 = "hello there"
    expect(re.test(str1)).toEqual(true)
    expect(re.lastIndex).toEqual(5)
    expect(re.test(str2)).toEqual(false)
    expect(re.lastIndex).toEqual(0)
    var re1 = UTSRegExp("(\\d{3})-(\\d{2})-(\\d{4})")
    expect(re1.test("123-45-6789")).toEqual(true)
    expect(re1.test("123-45-678")).toEqual(false)
    var re2 = UTSRegExp("^(http|https):\\/\\/[\\w\\-]+(\\.[\\w\\-]+)*(:\\d+)?(\\/[\\w\\-./?%&=]*)?$", "")
    expect(re2.test("https://www.example.com")).toEqual(true)
    expect(re2.test("http://127.0.0.1:8080")).toEqual(true)
    expect(re2.test("www.example.com")).toEqual(false)
    expect(re2.test("https:/www.example.com")).toEqual(false)
    expect(re2.test("https:/www.example.com@foo")).toEqual(false)
    expect(re2.test("123")).toEqual(false)
    var re3 = UTSRegExp("^1[3-9]\\d{9}$", "")
    expect(re3.test("13912345678")).toEqual(true)
    expect(re3.test("15812345678")).toEqual(true)
    expect(re3.test("12912345678")).toEqual(false)
    expect(re3.test("1391234")).toEqual(false)
    expect(re3.test("1581234567a")).toEqual(false)
    var re4 = UTSRegExp("[\\u4E00-\\u9FA5]", "")
    expect(re4.test("测试")).toEqual(true)
    expect(re4.test("123")).toEqual(false)
    expect(re4.test("abc")).toEqual(false)
    var re5 = UTSRegExp("^#([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$", "")
    expect(re5.test("#b8b8b8")).toEqual(true)
    expect(re5.test("#b8b")).toEqual(true)
    expect(re5.test("#b8b8b81")).toEqual(false)
    expect(re5.test("#b8b8b")).toEqual(false)
    expect(re5.test("b8b8b")).toEqual(false)
    var re6 = UTSRegExp("hello", "i")
    expect(re6.test("Hello")).toEqual(true)
    var re7 = UTSRegExp("^Hello", "m")
    expect(re7.test("Hello\nWorld")).toEqual(true)
    var re9 = UTSRegExp("a\\d", "y")
    expect(re9.test("a1a2a3")).toEqual(true)
    expect(re9.test("a1a2a3")).toEqual(true)
    expect(re9.test("a1a2a3")).toEqual(true)
    expect(re9.test("a1a2a3")).toEqual(false)
    var re10 = UTSRegExp("^foo.bar$", "s")
    expect(re10.test("foo\nbar")).toEqual(true)
    var isValidIdentifierName = {
    (_ str: String) -> Bool in
    var reg = UTSRegExp("^(?!(?:break|case|catch)$)[$_\\p{ID_Start}][$\\u200c\\u200d\\p{ID_Continue}]*$", "u")
    return reg.test(str)
    }
    expect(isValidIdentifierName("break")).toEqual(false)
    expect(isValidIdentifierName("foo")).toEqual(true)
    expect(isValidIdentifierName("cases")).toEqual(true)
    var isASCIIIDPart = {
    (_ char: String) -> Bool in
    return UTSRegExp("^(?=\\p{ASCII}$)\\p{ID_Start}$", "u").test(char)
    }
    expect(isASCIIIDPart("a")).toEqual(true)
    expect(isASCIIIDPart("α")).toEqual(false)
    expect(isASCIIIDPart(":")).toEqual(false)
    var regex8 = UTSRegExp("foo", "g")
    var a1 = regex8.test("foo")
    var b1 = regex8.lastIndex
    var a2 = regex8.test("foo")
    var b2 = regex8.lastIndex
    expect([
        a1,
        a2,
        b1,
        b2
    ]).toEqual([
        true,
        false,
        3 as! NSNumber,
        0 as! NSNumber
    ])
    })
    test("exec", {
    () -> Void in
    var reg = UTSRegExp("([-+]?((\\d+\\.\\d+)|((\\d+)|(\\.\\d+)))(?:e[-+]?\\d+)?)", "g")
    console.log("onLoad", reg, " at uni_modules/uts-tests/utssdk/RegExp.uts:939")
    var str = "L 97.55,34.55,0-1"
    var match: RegExpExecArray?
    str = str.slice(1)
    match = reg.exec(str)
    var arrayRet = [
        match
    ]
    do {
        var i: NSNumber = 0
        while(i < 5){
            console.log(match, "--", " at uni_modules/uts-tests/utssdk/RegExp.uts:946")
            match = reg.exec(str)
            arrayRet.push(match)
            i++
        }
    }
    var pattern = UTSRegExp("hello")
    var result = pattern.exec("hi there")
    expect(result).toEqual(nil)
    var pattern1 = UTSRegExp("hello")
    var result1 = pattern1.exec("hello world")!
    console.log(result1[0], " at uni_modules/uts-tests/utssdk/RegExp.uts:963")
    console.log(result1.index, " at uni_modules/uts-tests/utssdk/RegExp.uts:964")
    expect(result1[0]).toEqual("hello")
    expect(result1.index).toEqual(0)
    expect(result1.input).toEqual("hello world")
    })
    })
}
public func testForLoop() -> Result {
    return describe("ForLoop", {
    () -> Void in
    test("syntax", {
    () -> Void in
    var result: [NSNumber] = []
    do {
        var i: NSNumber = 0
        while(i < 5){
            result.push(i)
            i++
        }
    }
    expect(result).toEqual([
        0,
        1,
        2,
        3,
        4
    ])
    var result1: [NSNumber] = []
    do {
        var i: NSNumber = 4
        while(i >= 0){
            result1.push(i)
            i--
        }
    }
    expect(result1).toEqual([
        4,
        3,
        2,
        1,
        0
    ])
    var result2: [NSNumber] = []
    var limit: NSNumber = 3
    do {
        var i: NSNumber = 0
        while(i < limit){
            result2.push(i)
            if (i === 2) {
                limit = 5
            }
            i++
        }
    }
    expect(result2).toEqual([
        0,
        1,
        2,
        3,
        4
    ])
    var result3: [NSNumber] = []
    var condition = true
    do {
        var i: NSNumber = 0
        while(condition){
            if (i === 5) {
                break
            }
            result3.push(i)
            i++
        }
    }
    expect(result3).toEqual([
        0,
        1,
        2,
        3,
        4
    ])
    var result4: [NSNumber] = []
    var i: NSNumber = 0
    var fnCondition = {
    () -> Bool in
    return i < 5
    }
    while(fnCondition()){
        result4.push(i)
        i++
    }
    expect(result4).toEqual([
        0,
        1,
        2,
        3,
        4
    ])
    var result5: [NSNumber] = []
    var counter: NSNumber = 0
    while(true){
        result5.push(counter)
        counter++
        if (counter === 5) {
            break
        }
    }
    expect(result5).toEqual([
        0,
        1,
        2,
        3,
        4
    ])
    })
    test("break and continue", {
    () -> Void in
    var result: [NSNumber] = []
    do {
        var i: NSNumber = 0
        while(i < 5){
            if (i === 2) {
                i++
                continue
            }
            if (i === 4) {
                break
            }
            result.push(i)
            i++
        }
    }
    expect(result).toEqual([
        0,
        1,
        3
    ])
    var result1: [NSNumber] = []
    do {
        var i: NSNumber = 1
        while(i <= 5){
            result1.push(i)
            if (i === 3) {
                break
            }
            do {
                var j: NSNumber = 1
                while(j <= 3){
                    result1.push(j)
                    if (j === 2) {
                        j++
                        continue
                    }
                    j++
                }
            }
            i++
        }
    }
    expect(result1).toEqual([
        1,
        1,
        2,
        3,
        2,
        1,
        2,
        3,
        3
    ])
    var result2: [String] = []
    do {
        var i: NSNumber = 1
        while(i <= 3){
            if (i === 2) {
                i++
                continue
            }
            do {
                var j: NSNumber = 1
                while(j <= 3){
                    if (j === 2) {
                        break
                    }
                    do {
                        var k: NSNumber = 1
                        while(k <= 3){
                            if (k === 2) {
                                k++
                                continue
                            }
                            do {
                                var l: NSNumber = 1
                                while(l <= 3){
                                    if (l === 2) {
                                        l++
                                        continue
                                    }
                                    result2.push("""
\(i)\(j)\(k)\(l)
""")
                                    if (i === 3 && j === 3 && k === 3 && l === 3) {
                                        break
                                    }
                                    l++
                                }
                            }
                            if (i === 3 && j === 3 && k === 3) {
                                break
                            }
                            k++
                        }
                    }
                    j++
                }
            }
            i++
        }
    }
    expect(result2).toEqual([
        "1111",
        "1113",
        "1131",
        "1133",
        "3111",
        "3113",
        "3131",
        "3133"
    ])
    var result4: [String] = []
    do {
        var a: NSNumber = 1
        while(a <= 2){
            do {
                var b: NSNumber = 1
                while(b <= 3){
                    do {
                        var c: NSNumber = 1
                        while(c <= 2){
                            if (a === 2 && b === 2 && c === 1) {
                                result4.push("""
a=\(a), b=\(b), c=\(c) (Break)
""")
                                break
                            } else {
                                result4.push("""
a=\(a), b=\(b), c=\(c)
""")
                            }
                            do {
                                var d: NSNumber = 1
                                while(d <= 3){
                                    if (d === 2) {
                                        result4.push("""
a=\(a), b=\(b), c=\(c), d=\(d) (Continue)
""")
                                        d++
                                        continue
                                    }
                                    do {
                                        var e: NSNumber = 1
                                        while(e <= 2){
                                            if (e === 2) {
                                                result4.push("""
a=\(a), b=\(b), c=\(c), d=\(d), e=\(e) (Continue)
""")
                                                e++
                                                continue
                                            }
                                            do {
                                                var f: NSNumber = 1
                                                while(f <= 3){
                                                    if (f === 2) {
                                                        result4.push("""
a=\(a), b=\(b), c=\(c), d=\(d), e=\(e), f=\(f) (Continue)
""")
                                                        f++
                                                        continue
                                                    }
                                                    f++
                                                }
                                            }
                                            e++
                                        }
                                    }
                                    d++
                                }
                            }
                            c++
                        }
                    }
                    b++
                }
            }
            a++
        }
    }
    expect(result4).toEqual([
        "a=1, b=1, c=1",
        "a=1, b=1, c=1, d=1, e=1, f=2 (Continue)",
        "a=1, b=1, c=1, d=1, e=2 (Continue)",
        "a=1, b=1, c=1, d=2 (Continue)",
        "a=1, b=1, c=1, d=3, e=1, f=2 (Continue)",
        "a=1, b=1, c=1, d=3, e=2 (Continue)",
        "a=1, b=1, c=2",
        "a=1, b=1, c=2, d=1, e=1, f=2 (Continue)",
        "a=1, b=1, c=2, d=1, e=2 (Continue)",
        "a=1, b=1, c=2, d=2 (Continue)",
        "a=1, b=1, c=2, d=3, e=1, f=2 (Continue)",
        "a=1, b=1, c=2, d=3, e=2 (Continue)",
        "a=1, b=2, c=1",
        "a=1, b=2, c=1, d=1, e=1, f=2 (Continue)",
        "a=1, b=2, c=1, d=1, e=2 (Continue)",
        "a=1, b=2, c=1, d=2 (Continue)",
        "a=1, b=2, c=1, d=3, e=1, f=2 (Continue)",
        "a=1, b=2, c=1, d=3, e=2 (Continue)",
        "a=1, b=2, c=2",
        "a=1, b=2, c=2, d=1, e=1, f=2 (Continue)",
        "a=1, b=2, c=2, d=1, e=2 (Continue)",
        "a=1, b=2, c=2, d=2 (Continue)",
        "a=1, b=2, c=2, d=3, e=1, f=2 (Continue)",
        "a=1, b=2, c=2, d=3, e=2 (Continue)",
        "a=1, b=3, c=1",
        "a=1, b=3, c=1, d=1, e=1, f=2 (Continue)",
        "a=1, b=3, c=1, d=1, e=2 (Continue)",
        "a=1, b=3, c=1, d=2 (Continue)",
        "a=1, b=3, c=1, d=3, e=1, f=2 (Continue)",
        "a=1, b=3, c=1, d=3, e=2 (Continue)",
        "a=1, b=3, c=2",
        "a=1, b=3, c=2, d=1, e=1, f=2 (Continue)",
        "a=1, b=3, c=2, d=1, e=2 (Continue)",
        "a=1, b=3, c=2, d=2 (Continue)",
        "a=1, b=3, c=2, d=3, e=1, f=2 (Continue)",
        "a=1, b=3, c=2, d=3, e=2 (Continue)",
        "a=2, b=1, c=1",
        "a=2, b=1, c=1, d=1, e=1, f=2 (Continue)",
        "a=2, b=1, c=1, d=1, e=2 (Continue)",
        "a=2, b=1, c=1, d=2 (Continue)",
        "a=2, b=1, c=1, d=3, e=1, f=2 (Continue)",
        "a=2, b=1, c=1, d=3, e=2 (Continue)",
        "a=2, b=1, c=2",
        "a=2, b=1, c=2, d=1, e=1, f=2 (Continue)",
        "a=2, b=1, c=2, d=1, e=2 (Continue)",
        "a=2, b=1, c=2, d=2 (Continue)",
        "a=2, b=1, c=2, d=3, e=1, f=2 (Continue)",
        "a=2, b=1, c=2, d=3, e=2 (Continue)",
        "a=2, b=2, c=1 (Break)",
        "a=2, b=3, c=1",
        "a=2, b=3, c=1, d=1, e=1, f=2 (Continue)",
        "a=2, b=3, c=1, d=1, e=2 (Continue)",
        "a=2, b=3, c=1, d=2 (Continue)",
        "a=2, b=3, c=1, d=3, e=1, f=2 (Continue)",
        "a=2, b=3, c=1, d=3, e=2 (Continue)",
        "a=2, b=3, c=2",
        "a=2, b=3, c=2, d=1, e=1, f=2 (Continue)",
        "a=2, b=3, c=2, d=1, e=2 (Continue)",
        "a=2, b=3, c=2, d=2 (Continue)",
        "a=2, b=3, c=2, d=3, e=1, f=2 (Continue)",
        "a=2, b=3, c=2, d=3, e=2 (Continue)"
    ])
    var result5: [String] = []
    do {
        var i: NSNumber = 1
        while(i <= 5){
            var str = """
\(i): 
"""
            if (i % 2 === 0) {
                str += "EVEN"
            } else {
                str += "ODD"
            }
            if (i === 3) {
                result5.push(str + " (Loop Break)")
                break
            }
            do {
                var j: NSNumber = 1
                while(j <= 3){
                    if (j === 2) {
                        str += " (Inner Continue)"
                        j++
                        continue
                    }
                    str += """
 - \(j)
"""
                    result5.push(str)
                    j++
                }
            }
            result5.push(str + " (End of Outer)")
            i++
        }
    }
    var tokens = [
        "heading",
        "paragraph"
    ]
    do {
        var i: NSNumber = 0
        while(i < tokens.length){
            var token = tokens[i]
            switch(token){
                case "heading":
                    i++
                    continue
                case "paragraph":
                    i++
                    continue
                default:
                    break
            }
            i++
        }
    }
    })
    })
}
public func testGlobal() -> Result {
    return describe("Global", {
    () -> Void in
    test("setTimeout", {
    () -> Void in
    var aCount: NSNumber = 0
    setTimeout({
    () -> Void in
    aCount += 1
    expect(aCount > 0).toEqual(true)
    })
    })
    test("setInterval", {
    () -> Void in
    })
    test("btoa", {
    () -> Void in
    expect(btoa("")).toEqual("")
    expect(btoa("hello world")).toEqual("aGVsbG8gd29ybGQ=")
    expect(btoa("@-1234567890qwertyuiopasdfghjklzxcvbnm-QWERTYUIOPASDFGHJKLZXCVBNM@-1234567890qwertyuiopasdfghjklzxcvbnm-QWERTYUIOPASDFGHJKLZXCVBNM@-1234567890qwertyuiopasdfghjklzxcvbnm-QWERTYUIOPASDFGHJKLZXCVBNM@-1234567890qwertyuiopasdfghjklzxcvbnm-QWERTYUIOPASDFGHJKLZXCVBNM@-1234567890qwertyuiopasdfghjklzxcvbnm-QWERTYUIOPASDFGHJKLZXCVBNM")).toEqual("QC0xMjM0NTY3ODkwcXdlcnR5dWlvcGFzZGZnaGprbHp4Y3Zibm0tUVdFUlRZVUlPUEFTREZHSEpLTFpYQ1ZCTk1ALTEyMzQ1Njc4OTBxd2VydHl1aW9wYXNkZmdoamtsenhjdmJubS1RV0VSVFlVSU9QQVNERkdISktMWlhDVkJOTUAtMTIzNDU2Nzg5MHF3ZXJ0eXVpb3Bhc2RmZ2hqa2x6eGN2Ym5tLVFXRVJUWVVJT1BBU0RGR0hKS0xaWENWQk5NQC0xMjM0NTY3ODkwcXdlcnR5dWlvcGFzZGZnaGprbHp4Y3Zibm0tUVdFUlRZVUlPUEFTREZHSEpLTFpYQ1ZCTk1ALTEyMzQ1Njc4OTBxd2VydHl1aW9wYXNkZmdoamtsenhjdmJubS1RV0VSVFlVSU9QQVNERkdISktMWlhDVkJOTQ==")
    })
    test("atob", {
    () -> Void in
    expect(atob("")).toEqual("")
    expect(atob("aGVsbG8gd29ybGQ=")).toEqual("hello world")
    expect(atob("QC0xMjM0NTY3ODkwcXdlcnR5dWlvcGFzZGZnaGprbHp4Y3Zibm0tUVdFUlRZVUlPUEFTREZHSEpLTFpYQ1ZCTk1ALTEyMzQ1Njc4OTBxd2VydHl1aW9wYXNkZmdoamtsenhjdmJubS1RV0VSVFlVSU9QQVNERkdISktMWlhDVkJOTUAtMTIzNDU2Nzg5MHF3ZXJ0eXVpb3Bhc2RmZ2hqa2x6eGN2Ym5tLVFXRVJUWVVJT1BBU0RGR0hKS0xaWENWQk5NQC0xMjM0NTY3ODkwcXdlcnR5dWlvcGFzZGZnaGprbHp4Y3Zibm0tUVdFUlRZVUlPUEFTREZHSEpLTFpYQ1ZCTk1ALTEyMzQ1Njc4OTBxd2VydHl1aW9wYXNkZmdoamtsenhjdmJubS1RV0VSVFlVSU9QQVNERkdISktMWlhDVkJOTQ==")).toEqual("@-1234567890qwertyuiopasdfghjklzxcvbnm-QWERTYUIOPASDFGHJKLZXCVBNM@-1234567890qwertyuiopasdfghjklzxcvbnm-QWERTYUIOPASDFGHJKLZXCVBNM@-1234567890qwertyuiopasdfghjklzxcvbnm-QWERTYUIOPASDFGHJKLZXCVBNM@-1234567890qwertyuiopasdfghjklzxcvbnm-QWERTYUIOPASDFGHJKLZXCVBNM@-1234567890qwertyuiopasdfghjklzxcvbnm-QWERTYUIOPASDFGHJKLZXCVBNM")
    })
    test("parseInt", {
    () -> Void in
    expect(parseInt("123.456")).toEqual(123)
    expect(parseInt("123")).toEqual(123)
    expect(parseInt("123", 10)).toEqual(123)
    expect(parseInt("   123", 10)).toEqual(123)
    expect(parseInt("077")).toEqual(77)
    expect(parseInt("1.9")).toEqual(1)
    expect(parseInt("ff", 16)).toEqual(255)
    expect(parseInt("0xFF", 0)).toEqual(255)
    expect(parseInt("0xFF", 16)).toEqual(255)
    expect(parseInt("0xFF")).toEqual(255)
    expect(parseInt("0xFF", 10)).toEqual(0)
    expect(parseInt("0xF", 16)).toEqual(15)
    expect(parseInt("F", 16)).toEqual(15)
    expect(parseInt("021", 8)).toEqual(17)
    expect(parseInt("015", 10)).toEqual(15)
    expect(parseInt("15,123", 10)).toEqual(15)
    expect(parseInt("FXX123.99", 16)).toEqual(15)
    expect(parseInt("1111", 2)).toEqual(15)
    expect(parseInt("15 * 3", 10)).toEqual(15)
    expect(parseInt("15e2", 10)).toEqual(15)
    expect(parseInt("15px", 10)).toEqual(15)
    expect(parseInt("12", 13)).toEqual(15)
    expect(parseInt("17", 8)).toEqual(15)
    expect(isNaN(parseInt("a"))).toEqual(true)
    expect(parseInt("a", 16)).toEqual(10)
    expect(isNaN(parseInt("345", 2))).toEqual(true)
    expect(isNaN(parseInt("hello"))).toEqual(true)
    expect(parseInt("6.022e23")).toEqual(6)
    expect(parseInt("9223372036854775807")).toEqualNumber(9.223372036854778e+18)
    expect(parseInt("9223372036854775807000")).toEqualNumber(9.223372036854777e+21)
    expect(parseInt("922337203685477580700099999999999999999999999999999999999999999999999999999999999999999")).toEqualNumber(9.223372036854776e+86)
    expect(parseInt("50") / 100).toEqualNumber(0.5)
    expect(parseInt("500") / 100).toEqualNumber(5)
    expect(parseInt("3.0")).toEqual(3)
    expect(parseInt("3.02")).toEqual(3)
    })
    test("parseFloat", {
    () -> Void in
    expect(parseFloat("11.20")).toEqual(11.2)
    expect(parseFloat("3.14")).toEqual(3.14)
    expect(parseFloat("  3.14  ")).toEqual(3.14)
    expect(parseFloat("314e-2")).toEqual(3.14)
    expect(parseFloat("0.0314E+2")).toEqual(3.14)
    expect(parseFloat("3.14some non-digit characters")).toEqual(3.14)
    expect(parseFloat("100") / 50).toEqualNumber(2)
    expect(parseFloat("105") / 50).toEqual(2.1)
    expect(parseFloat("3.0")).toEqual(3)
    expect(parseFloat("3.02").toString()).toEqual("3.02")
    })
    test("encodeURI", {
    () -> Void in
    expect(UTSiOS.consoleDebugError(encodeURI("你好"), " at uni_modules/uts-tests/utssdk/Global.uts:84")).toEqual("%E4%BD%A0%E5%A5%BD")
    expect(UTSiOS.consoleDebugError(encodeURI("你好+22"), " at uni_modules/uts-tests/utssdk/Global.uts:85")).toEqual("%E4%BD%A0%E5%A5%BD+22")
    expect(UTSiOS.consoleDebugError(encodeURI("你;/=好+22"), " at uni_modules/uts-tests/utssdk/Global.uts:86")).toEqual("%E4%BD%A0;/=%E5%A5%BD+22")
    expect(UTSiOS.consoleDebugError(encodeURI("https://demo.dcloud.net.cn/mock/最新/12"), " at uni_modules/uts-tests/utssdk/Global.uts:87")).toEqual("https://demo.dcloud.net.cn/mock/%E6%9C%80%E6%96%B0/12")
    var a1 = UTSiOS.consoleDebugError(decodeURI(UTSiOS.consoleDebugError(encodeURI("123 456+789"), " at uni_modules/uts-tests/utssdk/Global.uts:88")!), " at uni_modules/uts-tests/utssdk/Global.uts:88")
    expect(a1).toEqual("123 456+789")
    var a2 = UTSiOS.consoleDebugError(encodeURI("+-123！@#￥%……&*（）——+"), " at uni_modules/uts-tests/utssdk/Global.uts:90")!
    expect(a2).toEqual("+-123%EF%BC%81@#%EF%BF%A5%25%E2%80%A6%E2%80%A6&*%EF%BC%88%EF%BC%89%E2%80%94%E2%80%94+")
    var a3 = UTSiOS.consoleDebugError(decodeURI(UTSiOS.consoleDebugError(encodeURI("+=&123"), " at uni_modules/uts-tests/utssdk/Global.uts:92")!), " at uni_modules/uts-tests/utssdk/Global.uts:92")
    expect(a3).toEqual("+=&123")
    var a5 = UTSiOS.consoleDebugError(encodeURI(":/?#[]@!$&'()*+,;="), " at uni_modules/uts-tests/utssdk/Global.uts:94")
    expect(a5).toEqual(":/?#%5B%5D@!$&'()*+,;=")
    var b5 = UTSiOS.consoleDebugError(decodeURI(a5!), " at uni_modules/uts-tests/utssdk/Global.uts:96")
    expect(b5).toEqual(":/?#[]@!$&'()*+,;=")
    })
    test("decodeURI", {
    () -> Void in
    expect(UTSiOS.consoleDebugError(decodeURI("%E4%BD%A0%E5%A5%BD"), " at uni_modules/uts-tests/utssdk/Global.uts:102")).toEqual("你好")
    expect(UTSiOS.consoleDebugError(decodeURI("%E4%BD%A0%E5%A5%BD+22"), " at uni_modules/uts-tests/utssdk/Global.uts:103")).toEqual("你好+22")
    expect(UTSiOS.consoleDebugError(decodeURI("%E4%BD%A0;/=%E5%A5%BD+22"), " at uni_modules/uts-tests/utssdk/Global.uts:104")).toEqual("你;/=好+22")
    expect(UTSiOS.consoleDebugError(decodeURI("https://demo.dcloud.net.cn/mock/%E6%9C%80%E6%96%B0/12"), " at uni_modules/uts-tests/utssdk/Global.uts:105")).toEqual("https://demo.dcloud.net.cn/mock/最新/12")
    })
    test("encodeURIComponent", {
    () -> Void in
    expect(UTSiOS.consoleDebugError(encodeURIComponent("你好"), " at uni_modules/uts-tests/utssdk/Global.uts:110")).toEqual("%E4%BD%A0%E5%A5%BD")
    expect(UTSiOS.consoleDebugError(encodeURIComponent("你好+22"), " at uni_modules/uts-tests/utssdk/Global.uts:111")).toEqual("%E4%BD%A0%E5%A5%BD%2B22")
    expect(UTSiOS.consoleDebugError(encodeURIComponent("你;/=好+22"), " at uni_modules/uts-tests/utssdk/Global.uts:112")).toEqual("%E4%BD%A0%3B%2F%3D%E5%A5%BD%2B22")
    expect(UTSiOS.consoleDebugError(encodeURIComponent("https://demo.dcloud.net.cn/mock/最新/12"), " at uni_modules/uts-tests/utssdk/Global.uts:113")).toEqual("https%3A%2F%2Fdemo.dcloud.net.cn%2Fmock%2F%E6%9C%80%E6%96%B0%2F12")
    })
    test("decodeURIComponent", {
    () -> Void in
    expect(UTSiOS.consoleDebugError(decodeURIComponent("%E4%BD%A0%E5%A5%BD"), " at uni_modules/uts-tests/utssdk/Global.uts:118")).toEqual("你好")
    expect(UTSiOS.consoleDebugError(decodeURIComponent("%E4%BD%A0%E5%A5%BD%2B22"), " at uni_modules/uts-tests/utssdk/Global.uts:119")).toEqual("你好+22")
    expect(UTSiOS.consoleDebugError(decodeURIComponent("%E4%BD%A0%3B%2F%3D%E5%A5%BD%2B22"), " at uni_modules/uts-tests/utssdk/Global.uts:120")).toEqual("你;/=好+22")
    expect(UTSiOS.consoleDebugError(decodeURIComponent("https://demo.dcloud.net.cn/mock/%E6%9C%80%E6%96%B0/12"), " at uni_modules/uts-tests/utssdk/Global.uts:121")).toEqual("https://demo.dcloud.net.cn/mock/最新/12")
    })
    })
}
public func testNativeCode() -> Result {
    return describe("mix-native-code-work", {
    () -> Void in
    test("getStrFromNativeCode", {
    () -> Void in
    expect(NativeCode.getNativeStr()).toEqual("iOS-code")
    })
    })
}
public func testPromise() -> Result {
    return describe("Promise", {
    () -> Void in
    test("constructor", {
    () -> Void in
    var p = UTSPromise<NSNumber>({
    (_ resolve, _ reject) -> Void in
    var success = true
    setTimeout({
    () -> Void in
    if (success) {
        resolve(2024 as! NSNumber)
    } else {
        var error = UTSError("something going wrong")
        reject(error)
    }
    }, 10)
    })
    p.then({
    (res: NSNumber) -> Void in
    expect(res).toEqual(2024)
    })
    var p1 = UTSPromise<Any?>({
    (_ resolve: @escaping (_ value: Any?) -> Void, _ _reject) -> Void in
    setTimeout({
    () -> Void in
    resolve(nil)
    }, 10)
    })
    p1.then({
    (res: Any?) -> Void in
    expect(res).toEqual(nil)
    })
    var p2 = UTSPromise({
    (_ resolve: @escaping (_ value: String) -> Void, _ reject: @escaping (_ error: Any?) -> Void) -> Void in
    setTimeout({
    () -> Void in
    reject(nil)
    }, 10)
    })
    p2.then().catch({
    (error: Any?) -> Void in
    expect(error).toEqual(nil)
    })
    })
    test("then", {
    () -> Void in
    var p = UTSPromise<String>({
    (_ reslove, _ reject) -> Void in
    setTimeout({
    () -> Void in
    reslove("hello world")
    }, 13)
    })
    p.then({
    (res: String) -> UTSPromise<String> in
    expect(res).toEqual("hello world")
    var p0 = UTSPromise<String>({
    (_ reslove, _ reject) -> Void in
    var success = true
    setTimeout({
    () -> Void in
    success = true
    if (success) {
        reslove(res + " 2024")
    } else {
        reject("first then p0 reject message")
    }
    }, 8)
    })
    return p0
    }, {
    (err: Any?) -> Void in
    throw UTSError("first then throw error")
    }).catch({
    (err) -> String in
    return "first catch return message"
    }).then({
    (res) -> Void in
    expect(res).toEqual("hello world 2024")
    }).catch({
    (err) -> Void in
    console.log(err, "this is seconded catch", " at uni_modules/uts-tests/utssdk/Promise.uts:88")
    }).finally({
    () -> Void in
    expect("finally").toEqual("finally")
    })
    })
    test("catch", {
    () -> Void in
    var p = UTSPromise<Any>.reject()
    p.then().catch({
    (res: Any?) -> Void in
    expect(res).toEqual(nil)
    })
    UTSPromise<String>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    reject("2024")
    }, 12)
    }).then().catch({
    (res: Any?) -> String in
    expect(res!).toEqual("2024")
    return "hello world"
    }).then({
    (res) -> Void in
    expect(res).toEqual("hello world")
    })
    UTSPromise<String>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    reject("2024")
    }, 12)
    }).then().catch({
    (res: Any?) -> UTSPromise<NSNumber> in
    expect(res!).toEqual("2024")
    var p = UTSPromise<NSNumber>({
    (_ resolve, _ reject) -> Void in
    resolve(1 as! NSNumber)
    })
    return p
    }).then({
    (res) -> Void in
    expect(res).toEqual(1 as! NSNumber)
    })
    })
    test("finally", {
    () -> Void in
    UTSPromise<Any>.resolve(2).finally({
    () -> Void in
    console.log("finally", " at uni_modules/uts-tests/utssdk/Promise.uts:146")
    }).then({
    (res) -> Void in
    expect(res).toEqual(2)
    })
    UTSPromise<Any>.reject(3).finally({
    () -> Void in
    console.log("finally", " at uni_modules/uts-tests/utssdk/Promise.uts:154")
    }).catch({
    (res) -> Void in
    expect(res).toEqual(3)
    })
    UTSPromise<Any>.resolve(2).finally({
    () -> NSNumber in
    console.log("finally", " at uni_modules/uts-tests/utssdk/Promise.uts:162")
    return 88
    }).then({
    (res) -> Void in
    expect(res).toEqual(2)
    })
    UTSPromise<Any>.reject(3).finally({
    () -> Void in
    throw UTSError("99")
    }).catch({
    (res) -> Void in
    expect((res as! UTSError).message).toEqual("99")
    })
    console.log("start", " at uni_modules/uts-tests/utssdk/Promise.uts:176")
    UTSPromise<Any>.reject(4).finally({
    () -> UTSPromise<NSNumber> in
    return UTSPromise({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    resolve(20 as! NSNumber)
    }, 1000)
    })
    }).catch({
    (res) -> Void in
    expect(res).toEqual(4)
    })
    })
    test("resolve", {
    () -> Void in
    UTSPromise<Any>.resolve([
        1,
        2,
        3
    ]).then({
    (res) -> Void in
    expect(res).toEqual([
        1,
        2,
        3
    ])
    })
    UTSPromise<Any>.resolve("成功").then({
    (res) -> Void in
    expect(res).toEqual("成功")
    })
    UTSPromise<Any>.resolve().then({
    (res) -> Void in
    })
    var original = UTSPromise<Any>.resolve(33)
    var cast = UTSPromise<Any>.resolve(original)
    cast.then({
    (res) -> Void in
    expect(res).toEqual(33)
    })
    expect(original === cast).toEqual(true)
    })
    test("reject", {
    () -> Void in
    UTSPromise<Any>.reject([
        1,
        2,
        3
    ]).catch({
    (err) -> Void in
    expect(err).toEqual([
        1,
        2,
        3
    ])
    })
    UTSPromise<Any>.reject(UTSError("this is reject error message")).catch({
    (err) -> Void in
    expect((err as! UTSError).message).toEqual("this is reject error message")
    })
    UTSPromise<Any>.reject().catch({
    (err) -> Void in
    expect(err).toEqual(nil)
    })
    var original = UTSPromise<Any>.reject(33)
    var cast = UTSPromise<Any>.reject(original)
    cast.catch({
    (err) -> Void in
    expect((err as! UTSPromise<Any>) === original).toEqual(true)
    })
    expect(original === cast).toEqual(false)
    })
    test("all", {
    () -> Void in
    var p0 = UTSPromise<String>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    resolve("1")
    }, 10)
    })
    var p1 = UTSPromise<String>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    resolve("2")
    }, 10)
    })
    var p2 = UTSPromise<String>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    resolve("3")
    }, 10)
    })
    var p3 = UTSPromise<String>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    var error = UTSError("p3 reject reason")
    reject(error)
    }, 10)
    })
    UTSPromise<Any>.all([
        p0,
        p1,
        p2
    ]).then({
    (res) -> Void in
    expect(res).toEqual([
        "1",
        "2",
        "3"
    ])
    })
    UTSPromise<Any>.all([
        p1,
        p2,
        p3
    ]).then().catch({
    (error) -> Void in
    console.log(error, " at uni_modules/uts-tests/utssdk/Promise.uts:288")
    expect((error as! UTSError).message).toEqual("p3 reject reason")
    })
    })
    test("allSettled", {
    () -> Void in
    var p0 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    resolve("1")
    }, 10)
    })
    var p1 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    resolve(nil)
    }, 10)
    })
    var p2 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    reject(nil)
    }, 10)
    })
    var p3 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    var error = UTSError("p3 reject reason")
    reject(error)
    }, 10)
    })
    UTSPromise<Any>.allSettled([
        p0,
        p1,
        p2,
        p3
    ]).then({
    (res) -> Void in
    console.log(res, " at uni_modules/uts-tests/utssdk/Promise.uts:323")
    var statusArr: [String] = []
    res.forEach({
    (item, index: NSNumber) -> Void in
    statusArr.push(item.status)
    })
    expect(statusArr).toEqual([
        "fulfilled",
        "fulfilled",
        "rejected",
        "rejected"
    ])
    })
    })
    test("any", {
    () -> Void in
    var p0 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    resolve("1")
    }, 10)
    })
    var p1 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    resolve(nil)
    }, 15)
    })
    var p2 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    reject(nil)
    }, 10)
    })
    var p3 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    reject("error")
    }, 12)
    })
    UTSPromise<Any>.any([
        p0,
        p1,
        p2
    ]).then({
    (res) -> Void in
    console.log(res, " at uni_modules/uts-tests/utssdk/Promise.uts:362")
    expect(res).toEqual("1")
    })
    UTSPromise<Any>.any([
        p2,
        p3
    ]).then().catch({
    (error: Any?) -> Void in
    console.log("test for promise.any error ==> ", error, " at uni_modules/uts-tests/utssdk/Promise.uts:371")
    expect((error as! UTSPromiseAggregateError).name).toEqual("AggregateError")
    expect((error as! UTSPromiseAggregateError).message).toEqual("All promises were rejected")
    expect((error as! UTSPromiseAggregateError).errors).toEqual([
        nil,
        "error"
    ])
    })
    })
    test("race", {
    () -> Void in
    var p0 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    resolve("fast")
    }, 10)
    })
    var p1 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    resolve("slow")
    }, 15)
    })
    var p2 = UTSPromise<String?>({
    (_ resolve, _ reject) -> Void in
    setTimeout({
    () -> Void in
    reject(nil)
    }, 12)
    })
    UTSPromise<Any>.race([
        p0,
        p1
    ]).then({
    (res) -> Void in
    console.log("test for race resolve ===> ", res, " at uni_modules/uts-tests/utssdk/Promise.uts:410")
    expect(res).toEqual("fast")
    })
    UTSPromise<Any>.race([
        p1,
        p2
    ]).then().catch({
    (error) -> Void in
    console.log("test for race reject ===> ", error, " at uni_modules/uts-tests/utssdk/Promise.uts:418")
    expect(error).toEqual(nil)
    })
    })
    })
}
@objc(UTSSDKModulesUtsTestsTDataView)
@objcMembers
public class TDataView : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TDataView", "uni_modules/uts-tests/utssdk/TDataView.uts", 2, 14)
    }
    public func test() {}
    public func setConstructor() {
        var buffer = ArrayBuffer(16)
        var dataview = DataView(buffer)
        dataview.setInt8(1, 12)
        dataview.setFloat32(1, 34)
        expect(dataview.getInt8(1)).toEqual(66)
        expect(self.numberEquals(34, dataview.getFloat32(1))).toEqual(true)
        buffer = ArrayBuffer(16)
        var view = DataView(buffer, 1, 4)
        view.setInt16(1, 42)
        expect(view.getInt16(1)).toEqual(42)
    }
    public func setInt8() {
        var buffer = ArrayBuffer(16)
        var view = DataView(buffer)
        view.setInt8(1, 127)
        var ret = view.getInt8(1)
        console.log(ret, " at uni_modules/uts-tests/utssdk/TDataView.uts:43")
        expect(ret).toEqual(127)
    }
    public func setFloat32() {
        var buffer = ArrayBuffer(16)
        var view = DataView(buffer)
        view.setFloat32(1, 3)
        var ret = view.getFloat32(1)
        console.log(ret, " at uni_modules/uts-tests/utssdk/TDataView.uts:55")
        expect(self.numberEquals(3, ret)).toEqual(true)
    }
    public func setFloat64() {
        var buffer = ArrayBuffer(16)
        var view = DataView(buffer)
        view.setFloat64(1, Math.PI)
        var ret = view.getFloat64(1)
        console.log(ret, " at uni_modules/uts-tests/utssdk/TDataView.uts:67")
        expect(self.numberEquals(3.141592653589793, ret)).toEqual(true)
    }
    public func setInt16() {
        var buffer = ArrayBuffer(16)
        var view = DataView(buffer)
        view.setInt16(1, 32767)
        var ret = view.getInt16(1)
        console.log(ret, " at uni_modules/uts-tests/utssdk/TDataView.uts:79")
        expect(ret).toEqual(32767)
    }
    public func setInt32() {
        var buffer = ArrayBuffer(16)
        var view = DataView(buffer)
        view.setInt32(1, 2147483647)
        var ret = view.getInt32(1)
        console.log(ret, " at uni_modules/uts-tests/utssdk/TDataView.uts:92")
        expect(self.numberEquals(2147483647, ret)).toEqual(true)
    }
    public func setUint16() {
        var buffer = ArrayBuffer(16)
        var view = DataView(buffer)
        view.setUint16(1, 65535)
        var ret = view.getUint16(1)
        console.log(ret, " at uni_modules/uts-tests/utssdk/TDataView.uts:104")
        expect(self.numberEquals(65535, ret)).toEqual(true)
    }
    public func setUint32() {
        var buffer = ArrayBuffer(16)
        var view = DataView(buffer)
        view.setUint32(1, 4294967295)
        var ret = view.getUint32(1)
        console.log(ret, " at uni_modules/uts-tests/utssdk/TDataView.uts:116")
        expect(self.numberEquals(4294967295, ret)).toEqual(true)
    }
    public func setUint8() {
        var buffer = ArrayBuffer(16)
        var view = DataView(buffer)
        view.setUint8(1, 255)
        var ret = view.getUint8(1)
        console.log(ret, " at uni_modules/uts-tests/utssdk/TDataView.uts:128")
        expect(self.numberEquals(255, ret)).toEqual(true)
    }
    public func numberEquals(_ a: NSNumber, _ b: NSNumber) -> Bool {
        return a == b
    }
    public func doTestDataViewBigEndian() {
        self.doIterations(false, true)
    }
    public func doTestDataViewLittleEndian() {
        self.doIterations(true, true)
    }
    public func doTestTypedArrayBigEndian() {
        self.doIterations(false, false)
    }
    public func doTestTypedArrayLittleEndian() {
        self.doIterations(true, false)
    }
    public func doTestDataViewFloats() {
        self.doFloatIterations(true)
    }
    public func doTestTypedArrayFloats() {
        self.doFloatIterations(false)
    }
    public func doIterations(_ littleEndian: Bool, _ dataView: Bool) {
        var buffer = self.makeBuffer(1000, littleEndian)
        var iterations: NSNumber = 10
        if (dataView) {
            do {
                var i: NSNumber = 0
                while(i < iterations){
                    self.doOneIterationDV(buffer, littleEndian)
                    i++
                }
            }
        } else {
            do {
                var i: NSNumber = 0
                while(i < iterations){
                    self.doOneIterationJS(buffer, littleEndian)
                    i++
                }
            }
        }
    }
    public func makeBuffer(_ size: NSNumber, _ littleEndian: Bool) -> ArrayBuffer {
        var buffer = ArrayBuffer(14000)
        var view = DataView(buffer)
        do {
            var i: NSNumber = 0
            while(i < 1000){
                view.setInt8(i * 14, i)
                view.setUint8(i * 14 + 1, i)
                view.setInt16(i * 14 + 2, i * i, littleEndian)
                view.setUint16(i * 14 + 4, i * i, littleEndian)
                view.setInt32(i * 14 + 6, i * i * i, littleEndian)
                view.setUint32(i * 14 + 10, i * i * i, littleEndian)
                ++i
            }
        }
        return buffer
    }
    public func doOneIterationDV(_ buffer: ArrayBuffer, _ littleEndian: Bool) {
        var xor: NSNumber = 0
        var view = DataView(buffer)
        do {
            var i: NSNumber = 0
            while(i < view.byteLength){
                xor = xor ^ view.getInt8(i)
                xor = xor ^ view.getUint8(i + 1)
                xor = xor ^ view.getInt16(i + 2, littleEndian)
                xor = xor ^ view.getUint16(i + 4, littleEndian)
                xor = xor ^ view.getInt32(i + 6, littleEndian)
                xor = xor ^ view.getUint32(i + 10, littleEndian)
                i += 14
            }
        }
        expect(xor).toEqual(0)
    }
    public func doOneIterationJS(_ buffer: ArrayBuffer, _ littleEndian: Bool) {
        var xor: NSNumber = 0
        if (littleEndian) {
            var reader = LittleEndian(buffer)
            do {
                var i: NSNumber = 0
                while(i < buffer.byteLength){
                    xor = xor ^ reader.getInt8(i)
                    xor = xor ^ reader.getUint8(i + 1)
                    xor = xor ^ reader.getInt16(i + 2)
                    xor = xor ^ reader.getUint16(i + 4)
                    xor = xor ^ reader.getInt32(i + 6)
                    xor = xor ^ reader.getUint32(i + 10)
                    i += 14
                }
            }
            expect(xor).toEqual(0)
        } else {
            var reader1 = BigEndian(buffer)
            do {
                var i: NSNumber = 0
                while(i < buffer.byteLength){
                    xor = xor ^ reader1.getInt8(i)
                    xor = xor ^ reader1.getUint8(i + 1)
                    xor = xor ^ reader1.getInt16(i + 2)
                    xor = xor ^ reader1.getUint16(i + 4)
                    xor = xor ^ reader1.getInt32(i + 6)
                    xor = xor ^ reader1.getUint32(i + 10)
                    i += 14
                }
            }
        }
    }
    public func doFloatIterations(_ dataView: Bool) {
        var buffer = self.makeFloatBuffer()
        var iterations: NSNumber = 10
        if (dataView) {
            do {
                var i: NSNumber = 0
                while(i < iterations){
                    self.doOneFloatIterationDV(buffer)
                    i++
                }
            }
        } else {
            do {
                var i: NSNumber = 0
                while(i < iterations){
                    self.doOneFloatIterationJS(buffer)
                    i++
                }
            }
        }
    }
    public func makeFloatBuffer() -> ArrayBuffer {
        var buffer = ArrayBuffer(16000)
        var view = DataView(buffer)
        do {
            var i: NSNumber = 0
            while(i < 1000){
                view.setFloat64(i * 16, Math.log10(i + 1))
                view.setFloat32(i * 16 + 8, Math.sqrt(i))
                view.setFloat32(i * 16 + 12, Math.cos(i))
                i++
            }
        }
        return buffer
    }
    public func doOneFloatIterationDV(_ buffer: ArrayBuffer) {
        var sum: NSNumber = 0
        var view = DataView(buffer)
        do {
            var i: NSNumber = 0
            while(i < view.byteLength){
                sum += view.getFloat64(i)
                sum += view.getFloat32(i + 8)
                sum += view.getFloat32(i + 12)
                i += 16
            }
        }
        expect(sum).toEqual(23634.413356150446)
    }
    public func doOneFloatIterationJS(_ buffer: ArrayBuffer) {
        var sum: NSNumber = 0
        var float32array = Float32Array(buffer)
        var float64array = Float64Array(buffer)
        do {
            var i: NSNumber = 0
            while(i < buffer.byteLength){
                sum += float64array[i / 8]
                sum += float32array[i / 4 + 2]
                sum += float32array[i / 4 + 3]
                i += 16
            }
        }
    }
}
@objc(UTSSDKModulesUtsTestsBigEndian)
@objcMembers
public class BigEndian : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("BigEndian", "uni_modules/uts-tests/utssdk/TDataView.uts", 243, 7)
    }
    private var uint8View_: Uint8Array
    private var int8View_: Int8Array
    public init(_ buffer: ArrayBuffer){
        var offset: NSNumber = 0
        self.uint8View_ = Uint8Array(buffer, offset)
        self.int8View_ = Int8Array(buffer, offset)
    }
    public func getInt8(_ byteOffset: NSNumber) -> NSNumber {
        return self.int8View_[byteOffset]
    }
    public func getUint8(_ byteOffset: NSNumber) -> NSNumber {
        return self.uint8View_[byteOffset]
    }
    public func getInt16(_ byteOffset: NSNumber) -> NSNumber {
        return self.uint8View_[byteOffset + 1] | (self.int8View_[byteOffset] << 8)
    }
    public func getUint16(_ byteOffset: NSNumber) -> NSNumber {
        return self.uint8View_[byteOffset + 1] | (self.uint8View_[byteOffset] << 8)
    }
    public func getInt32(_ byteOffset: NSNumber) -> NSNumber {
        return (self.uint8View_[byteOffset + 3] | (self.uint8View_[byteOffset + 2] << 8) | (self.uint8View_[byteOffset + 1] << 16) | (self.int8View_[byteOffset] << 24))
    }
    public func getUint32(_ byteOffset: NSNumber) -> NSNumber {
        return (self.uint8View_[byteOffset + 3] + (self.uint8View_[byteOffset + 2] << 8) + (self.uint8View_[byteOffset + 1] << 16) + self.uint8View_[byteOffset] * 16777216)
    }
}
@objc(UTSSDKModulesUtsTestsLittleEndian)
@objcMembers
public class LittleEndian : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("LittleEndian", "uni_modules/uts-tests/utssdk/TDataView.uts", 276, 7)
    }
    private var uint8View_: Uint8Array
    private var int8View_: Int8Array
    public init(_ buffer: ArrayBuffer){
        var offset: NSNumber = 0
        self.uint8View_ = Uint8Array(buffer, offset)
        self.int8View_ = Int8Array(buffer, offset)
    }
    public func getInt8(_ byteOffset: NSNumber) -> NSNumber {
        return self.int8View_[byteOffset]
    }
    public func getUint8(_ byteOffset: NSNumber) -> NSNumber {
        return self.uint8View_[byteOffset]
    }
    public func getInt16(_ byteOffset: NSNumber) -> NSNumber {
        return self.uint8View_[byteOffset] | (self.int8View_[byteOffset + 1] << 8)
    }
    public func getUint16(_ byteOffset: NSNumber) -> NSNumber {
        return self.uint8View_[byteOffset] | (self.uint8View_[byteOffset + 1] << 8)
    }
    public func getInt32(_ byteOffset: NSNumber) -> NSNumber {
        return (self.uint8View_[byteOffset] | (self.uint8View_[byteOffset + 1] << 8) | (self.uint8View_[byteOffset + 2] << 16) | (self.int8View_[byteOffset + 3] << 24))
    }
    public func getUint32(_ byteOffset: NSNumber) -> NSNumber {
        return (self.uint8View_[byteOffset] + (self.uint8View_[byteOffset + 1] << 8) + (self.uint8View_[byteOffset + 2] << 16) + self.uint8View_[byteOffset + 3] * 16777216)
    }
}
@objc(UTSSDKModulesUtsTestsTFloat32Array)
@objcMembers
public class TFloat32Array : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TFloat32Array", "uni_modules/uts-tests/utssdk/TFloat32Array.uts", 2, 14)
    }
    public func test() {
        self.testfloat32()
        self.testConstructor()
        self.testSet()
        self.testCopyWith()
        self.testEvery()
        self.testFill()
        self.testFilter()
        self.find()
        self.findIndex()
        self.foreach()
        self.iterator()
        self.includes()
        self.indexOf()
        self.join()
        self.keys()
        self.map()
        self.reduce()
        self.reduceRight()
        self.reverse()
        self.slice()
        self.sort()
        self.subarray()
        self.values()
        self.arrayBufferSlice()
    }
    public func from() {
        var float32Array = Float32Array.from([
            1,
            2,
            3
        ], {
        (_ v: NSNumber, _ _: NSNumber) -> NSNumber in
        return v + v
        })
        console.log(float32Array.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:41")
        expect(float32Array.toString()).toEqual("2,4,6")
    }
    public func of() {
        var float32Array = Float32Array.of(1, 2, 3)
        console.log(float32Array.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:48")
        expect(float32Array.toString()).toEqual("1,2,3")
    }
    public func testfloat32() {
        var float32 = Float32Array(2)
        float32[0] = 42
        expect(float32[0]).toEqual(42)
        expect(float32.length).toEqual(2)
        expect(Float32Array.BYTES_PER_ELEMENT).toEqual(4)
        var x = Float32Array([
            21,
            31,
            3
        ])
        expect(x[1]).toEqual(31)
        var y = Float32Array(x)
        expect(y[0]).toEqual(21)
        var buffer = ArrayBuffer(16)
        var z = Float32Array(buffer, 2, 4)
        expect(z.byteOffset).toEqual(2)
        expect(z.length).toEqual(4)
        var k = Float32Array.of(1, 2, 3)
        expect(k.toString()).toEqual("1,2,3")
    }
    public func testConstructor() {
        var buffer = ArrayBuffer(16)
        var float32 = Float32Array(buffer)
        float32[1] = 42
        expect(float32.toString()).toEqual("0,42,0,0")
    }
    public func testSet() {
        var float32 = Float32Array(8)
        var array: [NSNumber] = [
            1,
            2,
            3
        ]
        float32.set(array, 1)
        console.log(float32.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:88")
        var src: [NSNumber] = [
            1,
            2,
            3,
            4,
            1,
            2,
            3,
            4,
            1,
            2,
            3,
            4,
            1,
            2,
            3,
            4
        ]
        var typed_dest = Float32Array(16)
        typed_dest.set(src)
        console.log(typed_dest.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:93")
        var typed_src = Float32Array(src)
        typed_dest = Float32Array(16)
        typed_dest.set(typed_src)
        console.log(typed_dest.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:99")
        expect(float32.toString()).toEqual("0,1,2,3,0,0,0,0")
        expect(typed_dest.toString()).toEqual("1,2,3,4,1,2,3,4,1,2,3,4,1,2,3,4")
    }
    public func testCopyWith() {
        var float32 = Float32Array(8)
        float32.set([
            1,
            2,
            3
        ], 1)
        float32.copyWithin(3, 0, 3)
        console.log(float32.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:110")
        expect(float32.toString()).toEqual("0,1,2,0,1,2,0,0")
    }
    public func testEvery() {
        var result = Float32Array([
            12,
            5,
            8,
            130,
            44
        ]).every({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float32Array) -> Bool in
        return value < 40
        })
        console.log(result, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:118")
        expect(result).toEqual(false)
    }
    public func testFill() {
        var float32_t1 = Float32Array([
            1,
            2,
            3
        ]).fill(4)
        console.log(float32_t1.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:127")
        var float32_t2 = Float32Array([
            1,
            2,
            3
        ]).fill(4, 1)
        console.log(float32_t2.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:130")
        var float32_t3 = Float32Array([
            1,
            2,
            3
        ]).fill(4, 1, 2)
        console.log(float32_t3.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:134")
        var float32_t4 = Float32Array([
            1,
            2,
            3
        ]).fill(4, 1, 1)
        console.log(float32_t4.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:137")
        var float32 = Float32Array([
            1,
            2,
            3
        ]).fill(4, -3, -2)
        console.log(float32.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:140")
        expect(float32_t4.toString()).toEqual("1,2,3")
        expect(float32_t3.toString()).toEqual("1,4,3")
        expect(float32_t2.toString()).toEqual("1,4,4")
        expect(float32_t1.toString()).toEqual("4,4,4")
        expect(float32.toString()).toEqual("4,2,3")
    }
    public func testFilter() {
        var float32 = Float32Array([
            12,
            5,
            8,
            44
        ]).filter({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float32Array) -> Bool in
        return value >= 10
        })
        console.log(float32.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:153")
        expect(float32.toString()).toEqual("12,44")
    }
    public func find() {
        var float32 = Float32Array([
            4,
            5,
            8,
            12
        ])
        var res = float32.find({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float32Array) -> Bool in
        return value > 5
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:162")
        expect(res).toEqual(8)
    }
    public func findIndex() {
        var float32 = Float32Array([
            4,
            6,
            8,
            12
        ])
        var res1 = float32.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float32Array) -> Bool in
        return value > 100
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:172")
        var ufloat32 = Float32Array([
            4,
            6,
            7,
            120
        ])
        var res = ufloat32.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float32Array) -> Bool in
        return value > 100
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:176")
        expect(res).toEqual(3)
        expect(res1).toEqual(-1)
    }
    public func foreach() {
        Float32Array([
            0,
            1,
            2,
            3
        ]).forEach({
        (value: NSNumber, index: NSNumber, _: Float32Array) -> Void in
        console.log("""
a[\(index)] = \(value)
""", " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:185")
        })
    }
    public func iterator() {
        var arr = Float32Array([
            10,
            20,
            30,
            40,
            50
        ])
        var entries = arr.entries()
        var value1 = entries.next().value![1]
        var value2 = entries.next().value![1]
        console.log(value1, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:203")
        console.log(value2, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:204")
        expect(value1).toEqual(10)
        expect(value2).toEqual(20)
    }
    public func includes() {
        var float32 = Float32Array([
            1,
            2,
            3
        ])
        var res1 = float32.includes(2.0)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:214")
        var res2 = float32.includes(4.0)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:216")
        var res = float32.includes(3.0, 3)
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:218")
        expect(res2).toEqual(false)
        expect(res1).toEqual(true)
        expect(res).toEqual(false)
    }
    public func indexOf() {
        var float32 = Float32Array([
            2,
            5,
            9
        ])
        var res = float32.indexOf(2)
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:229")
        var res1 = float32.indexOf(7)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:232")
        var res2 = float32.indexOf(9, 2)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:236")
        var res3 = float32.indexOf(2, -1)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:240")
        var res4 = float32.indexOf(2, -3)
        console.log(res4, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:244")
        expect(res4).toEqual(0)
        expect(res1).toEqual(-1)
        expect(res2).toEqual(2)
        expect(res3).toEqual(-1)
    }
    public func join() {
        var float32 = Float32Array([
            1,
            2,
            3
        ])
        var res = float32.join()
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:256")
        var res1 = float32.join(" / ")
        console.log(res1, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:259")
        var res2 = float32.join("")
        console.log(res2, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:262")
        expect(res).toEqual("1,2,3")
        expect(res2).toEqual("123")
        expect(res1).toEqual("1 / 2 / 3")
    }
    public func keys() {
        var arr = Float32Array([
            10,
            20,
            30,
            40,
            50
        ])
        var keys = arr.keys()
        var ret = keys.next().value
        console.log(ret, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:274")
        expect(ret).toEqual(0)
    }
    public func map() {
        var numbers = Float32Array([
            1,
            4,
            9
        ])
        var doubles = numbers.map({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float32Array) -> NSNumber in
        return value * 2
        })
        console.log(doubles.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:283")
        expect(doubles.toString()).toEqual("2,8,18")
    }
    public func reduce() {
        var total = Float32Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Float32Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:294")
        total = Float32Array([
            0,
            1,
            2,
            3
        ])
        var res2 = total.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Float32Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:300")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reduceRight() {
        var total = Float32Array([
            0,
            1,
            2,
            3
        ])
        var res = total.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Float32Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:311")
        expect(res).toEqual(6)
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:317")
    }
    public func reverse() {
        var float32 = Float32Array([
            1,
            2,
            3
        ])
        float32.reverse()
        console.log(float32.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:325")
        expect(float32.toString()).toEqual("3,2,1")
    }
    public func slice() {
        var float32 = Float32Array([
            1,
            2,
            3
        ])
        var res = float32.slice(1)
        console.log(res.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:334")
        var res1 = float32.slice(2)
        console.log(res1.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:337")
        var res2 = float32.slice(-2)
        console.log(res2.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:340")
        var res3 = float32.slice(0, 1)
        console.log(res3.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:343")
        expect(res.toString()).toEqual("2,3")
        expect(res1.toString()).toEqual("3")
        expect(res3.toString()).toEqual("1")
        expect(res2.toString()).toEqual("2,3")
    }
    public func sort() {
        var numbers = Float32Array([
            40,
            1,
            5
        ])
        numbers.sort()
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:355")
        var ret = numbers.toString()
        numbers.sort({
        (a, b) -> NSNumber in
        return a - b
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:359")
        expect(numbers.toString()).toEqual("1,5,40")
        expect(ret).toEqual("1,5,40")
    }
    public func subarray() {
        var buffer = ArrayBuffer(16)
        var float32 = Float32Array(buffer)
        float32.set([
            1,
            2,
            3
        ])
        console.log(float32.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:371")
        var sub = float32.subarray(0, 4)
        console.log(sub.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:374")
        expect(sub.toString()).toEqual("1,2,3,0")
    }
    public func values() {
        var arr = Float32Array([
            1,
            2,
            3
        ])
        var values = arr.values().next().value
        console.log(values, " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:383")
        expect(values).toEqual(1)
    }
    public func arrayBufferSlice() {
        var buffer = ArrayBuffer(16)
        var float32 = Float32Array(buffer)
        float32[3] = 42
        console.log(float32.toString(), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:393")
        var res = buffer.slice(8)
        var sliced = Float32Array(res)
        console.log(sliced[1], " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:396")
        expect(sliced[1]).toEqual(42)
    }
    public func testSome() {
        var float32 = Float32Array([
            -10,
            20,
            -30,
            40,
            -50
        ])
        var positives = Float32Array([
            10,
            20,
            30,
            40,
            50
        ])
        console.log(float32.some({
        (element: NSNumber, index: NSNumber, array: Float32Array) -> Bool in
        return element < 0
        }), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:406")
        console.log(positives.some({
        (element: NSNumber, index: NSNumber, array: Float32Array) -> Bool in
        return element < 0
        }), " at uni_modules/uts-tests/utssdk/TFloat32Array.uts:410")
        expect(positives.some({
        (element: NSNumber, index: NSNumber, array: Float32Array) -> Bool in
        return element < 0
        })).toEqual(false)
        expect(float32.some({
        (element: NSNumber, index: NSNumber, array: Float32Array) -> Bool in
        return element < 0
        })).toEqual(true)
    }
}
@objc(UTSSDKModulesUtsTestsTFloat64Array)
@objcMembers
public class TFloat64Array : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TFloat64Array", "uni_modules/uts-tests/utssdk/TFloat64Array.uts", 2, 14)
    }
    public func test() {
        self.testfloat64()
        self.testConstructor()
        self.testSet()
        self.testCopyWith()
        self.testEvery()
        self.testFill()
        self.testFilter()
        self.find()
        self.findIndex()
        self.foreach()
        self.iterator()
        self.includes()
        self.indexOf()
        self.join()
        self.keys()
        self.map()
        self.reduce()
        self.reduceRight()
        self.reverse()
        self.slice()
        self.sort()
        self.subarray()
        self.values()
        self.arrayBufferSlice()
    }
    public func from() {
        var float64Array = Float64Array.from([
            1,
            2,
            3
        ], {
        (_ v: NSNumber, _ _: NSNumber) -> NSNumber in
        return v + v
        })
        console.log(float64Array.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:40")
        expect(float64Array.toString()).toEqual("2,4,6")
    }
    public func of() {
        var float64Array = Float64Array.of(1, 2, 3)
        console.log(float64Array.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:47")
        expect(float64Array.toString()).toEqual("1,2,3")
    }
    public func testfloat64() {
        var float64 = Float64Array(2)
        float64[0] = 42
        expect(float64[0]).toEqual(42)
        expect(float64.length).toEqual(2)
        expect(Float64Array.BYTES_PER_ELEMENT).toEqual(8)
        var x = Float64Array([
            21,
            31,
            3
        ])
        expect(x[1]).toEqual(31)
        var y = Float64Array(x)
        expect(y[0]).toEqual(21)
        var buffer = ArrayBuffer(16)
        var z = Float64Array(buffer, 2, 4)
        expect(z.byteOffset).toEqual(2)
        expect(z.length).toEqual(4)
    }
    public func testConstructor() {
        var buffer = ArrayBuffer(16)
        var float64 = Float64Array(buffer)
        float64[1] = 42
        expect(float64.toString()).toEqual("0,42")
    }
    public func testSet() {
        var float64 = Float64Array(8)
        var array: [NSNumber] = [
            1,
            2,
            3
        ]
        float64.set(array, 1)
        console.log(float64.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:82")
        expect(float64.toString()).toEqual("0,1,2,3,0,0,0,0")
    }
    public func testCopyWith() {
        var float64 = Float64Array(8)
        float64.set([
            1,
            2,
            3
        ], 1)
        float64.copyWithin(3, 0, 3)
        console.log(float64.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:92")
        expect(float64.toString()).toEqual("0,1,2,0,1,2,0,0")
    }
    public func testEvery() {
        var result = Float64Array([
            -10,
            -20,
            -30,
            -40,
            -50
        ]).every({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float64Array) -> Bool in
        return value < 0
        })
        console.log(result, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:100")
        expect(result).toEqual(true)
    }
    public func testFill() {
        var float64_t1 = Float64Array([
            1,
            2,
            3
        ]).fill(4)
        console.log(float64_t1.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:108")
        var float64_t2 = Float64Array([
            1,
            2,
            3
        ]).fill(4, 1)
        console.log(float64_t2.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:111")
        var float64_t3 = Float64Array([
            1,
            2,
            3
        ]).fill(4, 1, 2)
        console.log(float64_t3.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:114")
        var float64_t4 = Float64Array([
            1,
            2,
            3
        ]).fill(4, 1, 1)
        console.log(float64_t4.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:117")
        var float64_t5 = Float64Array([
            1,
            2,
            3
        ]).fill(4, -3, -2)
        console.log(float64_t5.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:120")
        expect(float64_t4.toString()).toEqual("1,2,3")
        expect(float64_t3.toString()).toEqual("1,4,3")
        expect(float64_t2.toString()).toEqual("1,4,4")
        expect(float64_t1.toString()).toEqual("4,4,4")
        expect(float64_t5.toString()).toEqual("4,2,3")
    }
    public func testFilter() {
        var float64 = Float64Array([
            12,
            5,
            8,
            44
        ]).filter({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float64Array) -> Bool in
        return value >= 10
        })
        console.log(float64.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:133")
        expect(float64.toString()).toEqual("12,44")
    }
    public func find() {
        var float64 = Float64Array([
            4,
            5,
            8,
            12
        ])
        var res = float64.find({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float64Array) -> Bool in
        return value > 5
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:142")
        expect(res).toEqual(8)
    }
    public func findIndex() {
        var float64 = Float64Array([
            4,
            6,
            8,
            12
        ])
        var res = float64.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float64Array) -> Bool in
        return value > 100
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:151")
        var ufloat64 = Float64Array([
            4,
            6,
            7,
            120
        ])
        res = ufloat64.findIndex({
        (value: NSNumber, _: NSNumber, _a: Float64Array) -> Bool in
        return value > 100
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:155")
        expect(res).toEqual(3)
        expect(float64.findIndex({
        (value: NSNumber, _: NSNumber, _a: Float64Array) -> Bool in
        return value > 100
        })).toEqual(-1)
    }
    public func foreach() {
        Float64Array([
            0,
            1,
            2,
            3
        ]).forEach({
        (value: NSNumber, index: NSNumber, _: Float64Array) -> Void in
        console.log("""
a[\(index)] = \(value)
""", " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:166")
        })
    }
    public func iterator() {
        var arr = Float64Array([
            10,
            20,
            30,
            40,
            50
        ])
        var entries = arr.entries()
        var value1 = entries.next().value![1]
        var value2 = entries.next().value![1]
        expect(value1).toEqual(10)
        expect(value2).toEqual(20)
        expect(entries.next().value![1]).toEqual(30)
        expect(entries.next().value![1]).toEqual(40)
    }
    public func includes() {
        var float64 = Float64Array([
            1,
            2,
            3
        ])
        var res = float64.includes(2)
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:206")
        res = float64.includes(4)
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:209")
        res = float64.includes(3, 3)
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:212")
        expect(res).toEqual(false)
        expect(float64.includes(4)).toEqual(false)
        expect(float64.includes(2)).toEqual(true)
    }
    public func indexOf() {
        var float64 = Float64Array([
            2,
            5,
            9
        ])
        var res = float64.indexOf(2)
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:225")
        var res1 = float64.indexOf(7)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:229")
        var res2 = float64.indexOf(9, 2)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:232")
        var res3 = float64.indexOf(2, -1)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:236")
        var res4 = float64.indexOf(2, -3)
        console.log(res4, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:240")
        expect(res).toEqual(0)
        expect(res4).toEqual(0)
        expect(res1).toEqual(-1)
        expect(res2).toEqual(2)
        expect(res3).toEqual(-1)
    }
    public func join() {
        var float64 = Float64Array([
            1,
            2,
            3
        ])
        var res = float64.join()
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:253")
        var res1 = float64.join(" / ")
        console.log(res1, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:257")
        var res2 = float64.join("")
        console.log(res2, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:261")
        expect(res2).toEqual("123")
        expect(res).toEqual("1,2,3")
        expect(res1).toEqual("1 / 2 / 3")
    }
    public func keys() {
        var arr = Float64Array([
            10,
            20,
            30,
            40,
            50
        ])
        var keys = arr.keys()
        var value = keys.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:273")
        console.log(keys.next().value, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:274")
        console.log(keys.next().value, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:275")
        console.log(keys.next().value, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:276")
        console.log(keys.next().value, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:277")
        expect(value).toEqual(0)
    }
    public func map() {
        var numbers = Float64Array([
            1,
            4,
            9
        ])
        var doubles = numbers.map({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Float64Array) -> NSNumber in
        return value * 2
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:286")
        console.log(doubles.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:287")
        expect(numbers.toString()).toEqual("1,4,9")
        expect(doubles.toString()).toEqual("2,8,18")
    }
    public func reduce() {
        var total = Float64Array([
            0,
            1,
            2,
            3
        ])
        var res = total.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Float64Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:297")
        total = Float64Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Float64Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:302")
        expect(res1).toEqual(14)
        expect(res).toEqual(6)
    }
    public func reduceRight() {
        var total = Float64Array([
            0,
            1,
            2,
            3
        ])
        var res = total.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Float64Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:312")
        total = Float64Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Float64Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:317")
        expect(res).toEqual(6)
        expect(res1).toEqual(14)
    }
    public func reverse() {
        var float64 = Float64Array([
            1,
            2,
            3
        ])
        float64.reverse()
        console.log(float64.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:327")
        expect(float64.toString()).toEqual("3,2,1")
    }
    public func slice() {
        var float64 = Float64Array([
            1,
            2,
            3
        ])
        var res = float64.slice(1)
        var ret1 = res.toString()
        console.log(ret1, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:337")
        res = float64.slice(2)
        var ret2 = res.toString()
        console.log(ret2, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:342")
        res = float64.slice(-2)
        var ret3 = res.toString()
        console.log(ret3, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:346")
        res = float64.slice(0, 1)
        var ret4 = res.toString()
        console.log(ret4, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:350")
        var size: NSNumber = 1000
        var initialFloat64Array = Float64Array(size)
        do {
            var i: NSNumber = 0
            while(i < size){
                initialFloat64Array[i] = Math.random()
                ++i
            }
        }
        var arr: Float64Array
        var new_arr: Float64Array
        arr = Float64Array(initialFloat64Array)
        new_arr = arr.slice(1, -1)
        var ret5 = true
        do {
            var i: NSNumber = 1
            while(i < size - 1){
                if (arr[i] !== new_arr[i - 1]) {
                    ret5 = false
                    break
                }
                ++i
            }
        }
        console.log(ret5, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:369")
        expect(ret4).toEqual("1")
        expect(ret3.toString()).toEqual("2,3")
        expect(ret2).toEqual("3")
        expect(ret1.toString()).toEqual("2,3")
        expect(true).toEqual(ret5)
    }
    public func sort() {
        var numbers = Float64Array([
            40,
            1,
            5
        ])
        numbers.sort()
        var ret = numbers.toString()
        console.log(ret, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:384")
        numbers.sort({
        (a, b) -> NSNumber in
        return a - b
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:387")
        expect(ret).toEqual("1,5,40")
        expect(numbers.toString()).toEqual("1,5,40")
    }
    public func subarray() {
        var buffer = ArrayBuffer(32)
        var float64 = Float64Array(buffer)
        float64.set([
            1,
            2,
            3
        ])
        console.log(float64.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:398")
        var sub = float64.subarray(0, 4)
        console.log(sub.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:401")
        var size: NSNumber = 1000
        var initialFloat64Array = Float64Array(size)
        do {
            var i: NSNumber = 0
            while(i < size){
                initialFloat64Array[i] = Math.random()
                ++i
            }
        }
        var arr = Float64Array(initialFloat64Array)
        var new_arr = arr.subarray(1, size - 1)
        var ret = true
        do {
            var i: NSNumber = 1
            while(i < size - 1){
                if (arr[i] !== new_arr[i - 1]) {
                    ret = false
                    break
                }
                ++i
            }
        }
        expect(true).toEqual(ret)
    }
    public func values() {
        var arr = Float64Array([
            1,
            2,
            3
        ])
        var values = arr.values()
        var value = values.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:426")
        console.log(values.next().value, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:427")
        console.log(values.next().value, " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:428")
        expect(value).toEqual(1)
    }
    public func arrayBufferSlice() {
        var buffer = ArrayBuffer(16)
        var float64 = Float64Array(buffer)
        float64[1] = 42
        console.log(float64.toString(), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:438")
        var res = buffer.slice(8)
        var sliced = Float64Array(res)
        console.log(sliced[0], " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:442")
        expect(sliced[0]).toEqual(42)
    }
    public func testSome() {
        var float64 = Float64Array([
            -10,
            20,
            -30,
            40,
            -50
        ])
        var positives = Float64Array([
            10,
            20,
            30,
            40,
            50
        ])
        console.log(float64.some({
        (element: NSNumber, index: NSNumber, array: Float64Array) -> Bool in
        return element < 0
        }), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:452")
        console.log(positives.some({
        (element: NSNumber, index: NSNumber, array: Float64Array) -> Bool in
        return element < 0
        }), " at uni_modules/uts-tests/utssdk/TFloat64Array.uts:456")
        expect(float64.some({
        (element: NSNumber, index: NSNumber, array: Float64Array) -> Bool in
        return element < 0
        })).toEqual(true)
        expect(positives.some({
        (element: NSNumber, index: NSNumber, array: Float64Array) -> Bool in
        return element < 0
        })).toEqual(false)
    }
}
@objc(UTSSDKModulesUtsTestsTInt8Array)
@objcMembers
public class TInt8Array : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TInt8Array", "uni_modules/uts-tests/utssdk/TInt8Array.uts", 2, 14)
    }
    public func test() {
        self.testConstructor()
        self.testSet()
        self.testCopyWith()
        self.testEvery()
        self.testFill()
        self.testFilter()
        self.find()
        self.findIndex()
        self.foreach()
        self.iterator()
        self.includes()
        self.indexOf()
        self.join()
        self.keys()
        self.map()
        self.reduce()
        self.reduceRight()
        self.reverse()
        self.slice()
        self.sort()
        self.subarray()
        self.values()
        self.arrayBufferSlice()
    }
    public func from() {
        var array = Int8Array.from([
            1,
            2,
            3
        ], {
        (_ v: NSNumber, _ _: NSNumber) -> NSNumber in
        return v + v
        })
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:40")
        expect(array.toString()).toEqual("2,4,6")
    }
    public func of() {
        var array = Int8Array.of(1, 2, 3)
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:47")
        expect(array.toString()).toEqual("1,2,3")
    }
    public func testConstructor() {
        var buffer = ArrayBuffer(16)
        var int8View = Int8Array(buffer)
        int8View[5] = 42
        expect(int8View.toString()).toEqual("0,0,0,0,0,42,0,0,0,0,0,0,0,0,0,0")
    }
    public func testSet() {
        var int8 = Int8Array(8)
        var array: [NSNumber] = [
            1,
            2,
            3
        ]
        int8.set(array, 1)
        console.log(int8.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:63")
        expect(int8.toString()).toEqual("0,1,2,3,0,0,0,0")
    }
    public func testCopyWith() {
        var int8 = Int8Array(8)
        int8.set([
            1,
            2,
            3
        ], 1)
        int8.copyWithin(3, 0, 3)
        console.log(int8.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:73")
        expect(int8.toString()).toEqual("0,1,2,0,1,2,0,0")
    }
    public func testEvery() {
        var result = Int8Array([
            12,
            5,
            8,
            130,
            44
        ]).every({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int8Array) -> Bool in
        return value < 40
        })
        console.log(result, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:84")
        expect(result).toEqual(false)
    }
    public func testFill() {
        var int8 = Int8Array([
            1,
            2,
            3
        ]).fill(4)
        console.log(int8.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:92")
        var int8_t1 = Int8Array([
            1,
            2,
            3
        ]).fill(4, 1)
        console.log(int8_t1.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:95")
        var int8_t2 = Int8Array([
            1,
            2,
            3
        ]).fill(4, 1, 2)
        console.log(int8_t2.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:98")
        var int8_t3 = Int8Array([
            1,
            2,
            3
        ]).fill(4, 1, 1)
        console.log(int8_t3.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:101")
        var int8_t4 = Int8Array([
            1,
            2,
            3
        ]).fill(4, -3, -2)
        console.log(int8_t4.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:104")
        expect(int8_t4.toString()).toEqual("4,2,3")
        expect(int8.toString()).toEqual("4,4,4")
        expect(int8_t1.toString()).toEqual("1,4,4")
        expect(int8_t2.toString()).toEqual("1,4,3")
        expect(int8_t3.toString()).toEqual("1,2,3")
    }
    public func testFilter() {
        var int8 = Int8Array([
            12,
            5,
            8,
            44
        ]).filter({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int8Array) -> Bool in
        return value >= 10
        })
        console.log(int8.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:120")
        expect(int8.toString()).toEqual("12,44")
    }
    public func find() {
        var int8 = Int8Array([
            4,
            5,
            8,
            12
        ])
        var res = int8.find({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int8Array) -> Bool in
        return value > 5
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:130")
        expect(res).toEqual(8)
    }
    public func findIndex() {
        var int8 = Int8Array([
            4,
            6,
            8,
            12
        ])
        var res = int8.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int8Array) -> Bool in
        return value > 100
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:139")
        int8 = Int8Array([
            4,
            6,
            7,
            120
        ])
        var res1 = int8.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int8Array) -> Bool in
        return value > 100
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:144")
        expect(res1).toEqual(3)
        expect(res).toEqual(-1)
    }
    public func foreach() {
        Int8Array([
            0,
            1,
            2,
            3
        ]).forEach({
        (value: NSNumber, index: NSNumber, _a: Int8Array) -> Void in
        console.log("""
a[\(index)] = \(value)
""", " at uni_modules/uts-tests/utssdk/TInt8Array.uts:153")
        })
    }
    public func iterator() {
        var arr = Int8Array([
            10,
            20,
            30,
            40,
            50
        ])
        var entries = arr.entries()
        var ret1 = entries.next().value![1]
        var ret2 = entries.next().value![1]
        console.log(ret1, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:169")
        console.log(ret2, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:170")
        expect(ret1).toEqual(10)
        expect(ret2).toEqual(20)
    }
    public func includes() {
        var int8 = Int8Array([
            1,
            2,
            3
        ])
        var res = int8.includes(2)
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:180")
        var res1 = int8.includes(4)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:183")
        var res2 = int8.includes(3, 3)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:187")
        expect(res).toEqual(true)
        expect(res1).toEqual(false)
        expect(res2).toEqual(false)
    }
    public func indexOf() {
        var int8 = Int8Array([
            2,
            5,
            9
        ])
        var res = int8.indexOf(2)
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:199")
        var res1 = int8.indexOf(7)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:203")
        var res2 = int8.indexOf(9, 2)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:207")
        var res3 = int8.indexOf(2, -1)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:211")
        var res4 = int8.indexOf(2, -3)
        console.log(res4, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:215")
        expect(res).toEqual(0)
        expect(res1).toEqual(-1)
        expect(res2).toEqual(2)
        expect(res3).toEqual(-1)
        expect(res4).toEqual(0)
    }
    public func join() {
        var int8 = Int8Array([
            1,
            2,
            3
        ])
        var res = int8.join()
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:231")
        var res1 = int8.join(" / ")
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:234")
        var res2 = int8.join("")
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:238")
        expect(res2).toEqual("123")
        expect(res).toEqual("1,2,3")
        expect(res1).toEqual("1 / 2 / 3")
    }
    public func keys() {
        var arr = Int8Array([
            10,
            20,
            30,
            40,
            50
        ])
        var keys = arr.keys()
        var value1 = keys.next().value
        var value2 = keys.next().value
        var value3 = keys.next().value
        var value4 = keys.next().value
        var value5 = keys.next().value
        console.log(value1, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:254")
        console.log(value2, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:255")
        console.log(value3, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:256")
        console.log(value4, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:257")
        console.log(value5, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:258")
        expect(value1).toEqual(0)
        expect(value2).toEqual(1)
        expect(value3).toEqual(2)
        expect(value4).toEqual(3)
        expect(value5).toEqual(4)
    }
    public func map() {
        var numbers = Int8Array([
            1,
            4,
            9
        ])
        var doubles = numbers.map({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int8Array) -> NSNumber in
        return value * 2
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:271")
        console.log(doubles.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:272")
        expect(numbers.toString()).toEqual("1,4,9")
        expect(doubles.toString()).toEqual("2,8,18")
    }
    public func reduce() {
        var total = Int8Array([
            0,
            1,
            2,
            3
        ])
        var res = total.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Int8Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:283")
        total = Int8Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Int8Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:289")
        expect(res1).toEqual(14)
        expect(res).toEqual(6)
    }
    public func reduceRight() {
        var total = Int8Array([
            0,
            1,
            2,
            3
        ])
        var res = total.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Int8Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:300")
        total = Int8Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Int8Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:305")
        expect(res1).toEqual(14)
        expect(res).toEqual(6)
    }
    public func reverse() {
        var int8 = Int8Array([
            1,
            2,
            3
        ])
        int8.reverse()
        console.log(int8.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:315")
        expect(int8.toString()).toEqual("3,2,1")
    }
    public func slice() {
        var int8 = Int8Array([
            1,
            2,
            3
        ])
        var res = int8.slice(1)
        console.log(res.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:324")
        var res1 = int8.slice(2)
        console.log(res1.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:327")
        var res2 = int8.slice(-2)
        console.log(res2.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:330")
        var res3 = int8.slice(0, 1)
        console.log(res3.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:333")
        expect(res3.toString()).toEqual("1")
        expect(res.toString()).toEqual("2,3")
        expect(res1.toString()).toEqual("3")
        expect(res2.toString()).toEqual("2,3")
    }
    public func sort() {
        var numbers = Int8Array([
            40,
            1,
            5
        ])
        numbers.sort()
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:345")
        var res = numbers.toString()
        numbers.sort({
        (a, b) -> NSNumber in
        return a - b
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:349")
        expect(numbers.toString()).toEqual("1,5,40")
        expect(res).toEqual("1,5,40")
    }
    public func subarray() {
        var buffer = ArrayBuffer(8)
        var int8 = Int8Array(buffer)
        int8.set([
            1,
            2,
            3
        ])
        console.log(int8.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:360")
        var sub = int8.subarray(0, 4)
        console.log(sub.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:364")
        expect(sub.toString()).toEqual("1,2,3,0")
        expect(int8.toString()).toEqual("1,2,3,0,0,0,0,0")
    }
    public func values() {
        var arr = Int8Array([
            1,
            2,
            3
        ])
        var values = arr.values()
        var value1 = values.next().value
        var value2 = values.next().value
        var value3 = values.next().value
        console.log(value1, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:377")
        console.log(value2, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:378")
        console.log(value3, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:379")
        expect(value1).toEqual(1)
        expect(value2).toEqual(2)
        expect(value3).toEqual(3)
    }
    public func arrayBufferSlice() {
        var buffer = ArrayBuffer(16)
        var int8 = Int8Array(buffer)
        int8[4] = 42
        console.log(int8.toString(), " at uni_modules/uts-tests/utssdk/TInt8Array.uts:391")
        var res = buffer.slice(4, 5)
        var sliced = Int8Array(res)
        console.log(sliced[0], " at uni_modules/uts-tests/utssdk/TInt8Array.uts:395")
        expect(sliced[0]).toEqual(42)
        expect(int8.toString()).toEqual("0,0,0,0,42,0,0,0,0,0,0,0,0,0,0,0")
    }
    public func testSome() {
        var int8 = Int8Array([
            -10,
            20,
            -30,
            40,
            -50
        ])
        var positives = Int8Array([
            10,
            20,
            30,
            40,
            50
        ])
        var res = int8.some({
        (_ element: NSNumber, _ index: NSNumber, _ array: Int8Array) -> Bool in
        return element < 0
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:409")
        var res1 = positives.some({
        (_ element: NSNumber, _ index: NSNumber, _ array: Int8Array) -> Bool in
        return element < 0
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt8Array.uts:415")
        expect(res1).toEqual(false)
        expect(res).toEqual(true)
    }
}
@objc(UTSSDKModulesUtsTestsTInt16Array)
@objcMembers
public class TInt16Array : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TInt16Array", "uni_modules/uts-tests/utssdk/TInt16Array.uts", 2, 14)
    }
    public func test() {
        self.testConstructor()
        self.testSet()
        self.testCopyWith()
        self.testEvery()
        self.testFill()
        self.testFilter()
        self.find()
        self.findIndex()
        self.foreach()
        self.iterator()
        self.includes()
        self.indexOf()
        self.join()
        self.keys()
        self.map()
        self.reduce()
        self.reduceRight()
        self.reverse()
        self.slice()
        self.sort()
        self.subarray()
        self.values()
        self.arrayBufferSlice()
    }
    public func from() {
        var array = Int16Array.from([
            1,
            2,
            3
        ], {
        (_ v: NSNumber, _ _: NSNumber) -> NSNumber in
        return v + v
        })
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:41")
        expect(array.toString()).toEqual("2,4,6")
    }
    public func of() {
        var array = Int16Array.of(1, 2, 3)
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:48")
        expect(array.toString()).toEqual("1,2,3")
    }
    public func testConstructor() {
        var buffer = ArrayBuffer(16)
        var int16 = Int16Array(buffer)
        int16[5] = 42
        expect(int16.toString()).toEqual("0,0,0,0,0,42,0,0")
    }
    public func testSet() {
        var int16 = Int16Array(8)
        var array: [NSNumber] = [
            1,
            2,
            3
        ]
        int16.set(array, 1)
        console.log(int16.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:64")
        expect(int16.toString()).toEqual("0,1,2,3,0,0,0,0")
    }
    public func testCopyWith() {
        var int16 = Int16Array(8)
        int16.set([
            1,
            2,
            3
        ], 1)
        int16.copyWithin(3, 0, 3)
        console.log(int16.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:74")
        expect(int16.toString()).toEqual("0,1,2,0,1,2,0,0")
    }
    public func testEvery() {
        var result = Int16Array([
            12,
            5,
            8,
            130,
            44
        ]).every({
        (_ value, _ _, _ _a: Int16Array) -> Bool in
        return value < 40
        })
        console.log(result, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:82")
        expect(result).toEqual(false)
    }
    public func testFill() {
        var int16_t1 = Int16Array([
            1,
            2,
            3
        ]).fill(4)
        console.log(int16_t1.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:90")
        var int16_t2 = Int16Array([
            1,
            2,
            3
        ]).fill(4, 1)
        console.log(int16_t2.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:93")
        var int16_t3 = Int16Array([
            1,
            2,
            3
        ]).fill(4, 1, 2)
        console.log(int16_t3.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:96")
        var int16_t4 = Int16Array([
            1,
            2,
            3
        ]).fill(4, 1, 1)
        console.log(int16_t4.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:99")
        var int16_t5 = Int16Array([
            1,
            2,
            3
        ]).fill(4, -3, -2)
        console.log(int16_t5.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:102")
        expect(int16_t1.toString()).toEqual("4,4,4")
        expect(int16_t2.toString()).toEqual("1,4,4")
        expect(int16_t3.toString()).toEqual("1,4,3")
        expect(int16_t4.toString()).toEqual("1,2,3")
        expect(int16_t5.toString()).toEqual("4,2,3")
    }
    public func testFilter() {
        var int16 = Int16Array([
            12,
            5,
            8,
            44
        ]).filter({
        (_ value, _ _, _ _a: Int16Array) -> Bool in
        return value >= 10
        })
        console.log(int16.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:116")
        expect(int16.toString()).toEqual("12,44")
    }
    public func find() {
        var int16 = Int16Array([
            4,
            5,
            8,
            12
        ])
        var res = int16.find({
        (_ value, _ _, _ _a: Int16Array) -> Bool in
        return value > 5
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:125")
        expect(res).toEqual(8)
    }
    public func findIndex() {
        var int16 = Int16Array([
            4,
            6,
            8,
            12
        ])
        var res = int16.findIndex({
        (_ value, _ _, _ _a: Int16Array) -> Bool in
        return value > 100
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:134")
        int16 = Int16Array([
            4,
            6,
            7,
            120
        ])
        var res1 = int16.findIndex({
        (_ value, _ _, _ _a: Int16Array) -> Bool in
        return value > 100
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:139")
        expect(res1).toEqual(3)
        expect(res).toEqual(-1)
    }
    public func foreach() {
        Int16Array([
            0,
            1,
            2,
            3
        ]).forEach({
        (value, index, _: Int16Array) -> Void in
        console.log("""
a[\(index)] = \(value)
""", " at uni_modules/uts-tests/utssdk/TInt16Array.uts:148")
        })
    }
    public func iterator() {
        var arr = Int16Array([
            10,
            20,
            30,
            40,
            50
        ])
        var entries = arr.entries()
        var firstEntry = entries.next().value![1]
        console.log(firstEntry, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:164")
        expect(firstEntry).toEqual(10)
    }
    public func includes() {
        var int16 = Int16Array([
            1,
            2,
            3
        ])
        var res = int16.includes(2)
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:173")
        var res1 = int16.includes(4)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:177")
        var res2 = int16.includes(3, 3)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:181")
        expect(res2).toEqual(false)
        expect(res).toEqual(true)
        expect(res1).toEqual(false)
    }
    public func indexOf() {
        var int16 = Int16Array([
            2,
            5,
            9
        ])
        var res = int16.indexOf(2)
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:192")
        var res1 = int16.indexOf(7)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:196")
        var res2 = int16.indexOf(9, 2)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:200")
        var res3 = int16.indexOf(2, -1)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:204")
        var res4 = int16.indexOf(2, -3)
        console.log(res4, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:208")
        expect(res4).toEqual(0)
        expect(res).toEqual(0)
        expect(res1).toEqual(-1)
        expect(res2).toEqual(2)
        expect(res3).toEqual(-1)
    }
    public func join() {
        var int16 = Int16Array([
            1,
            2,
            3
        ])
        var res = int16.join()
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:221")
        var res1 = int16.join(" / ")
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:224")
        var res2 = int16.join("")
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:227")
        expect(res2).toEqual("123")
        expect(res).toEqual("1,2,3")
        expect(res1).toEqual("1 / 2 / 3")
    }
    public func keys() {
        var arr = Int16Array([
            10,
            20,
            30,
            40,
            50
        ])
        var keys = arr.keys()
        var value1 = keys.next().value
        console.log(value1, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:239")
        console.log(keys.next().value, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:240")
        console.log(keys.next().value, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:241")
        console.log(keys.next().value, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:242")
        console.log(keys.next().value, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:243")
        expect(value1).toEqual(0)
    }
    public func map() {
        var numbers = Int16Array([
            1,
            4,
            9
        ])
        var doubles = numbers.map({
        (_ value, _ _, _ _a: Int16Array) -> NSNumber in
        return value * 2
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:252")
        console.log(doubles.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:253")
        expect(numbers.toString()).toEqual("1,4,9")
        expect(doubles.toString()).toEqual("2,8,18")
    }
    public func reduce() {
        var total = Int16Array([
            0,
            1,
            2,
            3
        ])
        var res = total.reduce({
        (_ accumulator, _ currentValue, _ _, _ _a: Int16Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:265")
        total = Int16Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduce({
        (_ accumulator, _ currentValue, _ _, _ _a: Int16Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:270")
        expect(res1).toEqual(14)
        expect(res).toEqual(6)
    }
    public func reduceRight() {
        var total = Int16Array([
            0,
            1,
            2,
            3
        ])
        var res = total.reduceRight({
        (_ accumulator, _ currentValue, _ _, _ _a: Int16Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:280")
        total = Int16Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduceRight({
        (_ accumulator, _ currentValue, _ _, _ _a: Int16Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:285")
        expect(res1).toEqual(14)
        expect(res).toEqual(6)
    }
    public func reverse() {
        var int16 = Int16Array([
            1,
            2,
            3
        ])
        int16.reverse()
        console.log(int16.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:295")
        expect(int16.toString()).toEqual("3,2,1")
    }
    public func slice() {
        var int16 = Int16Array([
            1,
            2,
            3
        ])
        var res = int16.slice(1)
        console.log(res.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:304")
        var res1 = int16.slice(2)
        console.log(res1.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:308")
        var res2 = int16.slice(-2)
        console.log(res2.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:312")
        var res3 = int16.slice(0, 1)
        console.log(res3.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:316")
        expect(res3.toString()).toEqual("1")
        expect(res.toString()).toEqual("2,3")
        expect(res1.toString()).toEqual("3")
        expect(res2.toString()).toEqual("2,3")
    }
    public func sort() {
        var numbers = Int16Array([
            40,
            1,
            5
        ])
        numbers.sort()
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:331")
        var res = numbers.toString()
        numbers.sort({
        (a, b) -> NSNumber in
        return a - b
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:336")
        expect(numbers.toString()).toEqual("1,5,40")
        expect(res).toEqual("1,5,40")
    }
    public func subarray() {
        var buffer = ArrayBuffer(16)
        var int16 = Int16Array(buffer)
        int16.set([
            1,
            2,
            3
        ])
        var res = int16.toString()
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:349")
        var sub = int16.subarray(0, 4)
        console.log(sub.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:353")
        expect(sub.toString()).toEqual("1,2,3,0")
        expect(res).toEqual("1,2,3,0,0,0,0,0")
    }
    public func values() {
        var arr = Int16Array([
            1,
            2,
            3
        ])
        var values = arr.values()
        var res = values.next().value
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt16Array.uts:364")
        expect(res).toEqual(1)
    }
    public func arrayBufferSlice() {
        var buffer = ArrayBuffer(16)
        var int16 = Int16Array(buffer)
        int16[4] = 42
        console.log(int16.toString(), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:374")
        var res = buffer.slice(8, 12)
        var sliced = Int16Array(res)
        console.log(sliced[0], " at uni_modules/uts-tests/utssdk/TInt16Array.uts:378")
        expect(sliced[0]).toEqual(42)
        expect(int16.toString()).toEqual("0,0,0,0,42,0,0,0")
    }
    public func testSome() {
        var int16 = Int16Array([
            -10,
            20,
            -30,
            40,
            -50
        ])
        var positives = Int16Array([
            10,
            20,
            30,
            40,
            50
        ])
        console.log(int16.some({
        (element: NSNumber, index: NSNumber, array: Int16Array) -> Bool in
        return element < 0
        }), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:390")
        console.log(positives.some({
        (element: NSNumber, index: NSNumber, array: Int16Array) -> Bool in
        return element < 0
        }), " at uni_modules/uts-tests/utssdk/TInt16Array.uts:392")
        expect(positives.some({
        (element: NSNumber, index: NSNumber, array: Int16Array) -> Bool in
        return element < 0
        })).toEqual(false)
        expect(int16.some({
        (element: NSNumber, index: NSNumber, array: Int16Array) -> Bool in
        return element < 0
        })).toEqual(true)
    }
}
@objc(UTSSDKModulesUtsTestsTInt32Array)
@objcMembers
public class TInt32Array : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TInt32Array", "uni_modules/uts-tests/utssdk/TInt32Array.uts", 2, 14)
    }
    public func test() {
        self.testInt32Array()
        self.testConstructor()
        self.testSet()
        self.testCopyWith()
        self.testEvery()
        self.testFill()
        self.testFilter()
        self.find()
        self.findIndex()
        self.foreach()
        self.iterator()
        self.includes()
        self.indexOf()
        self.join()
        self.keys()
        self.map()
        self.reduce()
        self.reduceRight()
        self.reverse()
        self.slice()
        self.sort()
        self.subarray()
        self.values()
        self.arrayBufferSlice()
    }
    public func from() {
        var array = Int32Array.from([
            1,
            2,
            3
        ], {
        (_ v: NSNumber, _ _: NSNumber) -> NSNumber in
        return v + v
        })
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:43")
        expect(array.toString()).toEqual("2,4,6")
    }
    public func of() {
        var array = Int32Array.of(1, 2, 3)
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:50")
        expect(array.toString()).toEqual("1,2,3")
    }
    public func testInt32Array() {
        var int32 = Int32Array(2)
        int32[0] = 42
        expect(int32[0]).toEqual(42)
        expect(int32.length).toEqual(2)
        expect(Int32Array.BYTES_PER_ELEMENT).toEqual(4)
        var x = Int32Array([
            21,
            31,
            3
        ])
        expect(x[1]).toEqual(31)
        var y = Int32Array(x)
        expect(y[0]).toEqual(21)
        var buffer = ArrayBuffer(16)
        var z = Int32Array(buffer, 2, 4)
        expect(z.byteOffset).toEqual(2)
        expect(z.length).toEqual(4)
    }
    public func testConstructor() {
        var buffer = ArrayBuffer(16)
        var int32 = Int32Array(buffer)
        int32[1] = 42
        expect(int32.toString()).toEqual("0,42,0,0")
    }
    public func testSet() {
        var int32 = Int32Array(8)
        var array: [NSNumber] = [
            1,
            2,
            3
        ]
        int32.set(array, 1)
        console.log(int32.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:85")
        expect(int32.toString()).toEqual("0,1,2,3,0,0,0,0")
    }
    public func testCopyWith() {
        console.log("testCopyWith start", " at uni_modules/uts-tests/utssdk/TInt32Array.uts:92")
        var int32 = Int32Array(8)
        int32.set([
            1,
            2,
            3
        ], 1)
        console.log(int32.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:95")
        int32.copyWithin(3, 0, 3)
        console.log(int32.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:97")
        expect(int32.toString()).toEqual("0,1,2,0,1,2,0,0")
    }
    public func testEvery() {
        var result = Int32Array([
            12,
            5,
            8,
            130,
            44
        ]).every({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int32Array) -> Bool in
        return value < 40
        })
        console.log(result, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:105")
        expect(result).toEqual(false)
    }
    public func testFill() {
        var int32_t1 = Int32Array([
            1,
            2,
            3
        ]).fill(4)
        console.log(int32_t1.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:112")
        var int32_t2 = Int32Array([
            1,
            2,
            3
        ]).fill(4, 1)
        console.log(int32_t2.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:115")
        var int32_t3 = Int32Array([
            1,
            2,
            3
        ]).fill(4, 1, 2)
        console.log(int32_t3.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:118")
        var int32_t4 = Int32Array([
            1,
            2,
            3
        ]).fill(4, 1, 1)
        console.log(int32_t4.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:121")
        var int32_t5 = Int32Array([
            1,
            2,
            3
        ]).fill(4, -3, -2)
        console.log(int32_t5.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:124")
        expect(int32_t1.toString()).toEqual("4,4,4")
        expect(int32_t2.toString()).toEqual("1,4,4")
        expect(int32_t3.toString()).toEqual("1,4,3")
        expect(int32_t4.toString()).toEqual("1,2,3")
        expect(int32_t5.toString()).toEqual("4,2,3")
    }
    public func testFilter() {
        var int32 = Int32Array([
            12,
            5,
            8,
            44
        ]).filter({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int32Array) -> Bool in
        return value >= 10
        })
        console.log(int32.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:137")
        expect(int32.toString()).toEqual("12,44")
    }
    public func find() {
        var int32 = Int32Array([
            4,
            5,
            8,
            12
        ])
        var res = int32.find({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int32Array) -> Bool in
        return value > 5
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:146")
        expect(res).toEqual(8)
    }
    public func findIndex() {
        var int32_t1 = Int32Array([
            4,
            6,
            8,
            12
        ])
        var res1 = int32_t1.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int32Array) -> Bool in
        return value > 100
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:154")
        var int32_t2 = Int32Array([
            4,
            6,
            7,
            120
        ])
        var res2 = int32_t2.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int32Array) -> Bool in
        return value > 100
        })
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:158")
        expect(res1).toEqual(-1)
        expect(res2).toEqual(3)
    }
    public func foreach() {
        Int32Array([
            0,
            1,
            2,
            3
        ]).forEach({
        (value: NSNumber, index: NSNumber, _: Int32Array) -> Void in
        console.log("""
a[\(index)] = \(value)
""", " at uni_modules/uts-tests/utssdk/TInt32Array.uts:169")
        })
    }
    public func iterator() {
        var arr = Int32Array([
            10,
            20,
            30,
            40,
            50
        ])
        var entries = arr.entries()
        var entry = entries.next()
        console.log(entry.value![1], " at uni_modules/uts-tests/utssdk/TInt32Array.uts:183")
        expect(entry.value![1]).toEqual(10)
    }
    public func includes() {
        var int32_t1 = Int32Array([
            1,
            2,
            3
        ])
        var res1 = int32_t1.includes(2)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:200")
        var res2 = int32_t1.includes(4)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:203")
        var res3 = int32_t1.includes(3, 3)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:206")
        expect(res1).toEqual(true)
        expect(res2).toEqual(false)
        expect(res3).toEqual(false)
    }
    public func indexOf() {
        var int32_t1 = Int32Array([
            2,
            5,
            9
        ])
        var res1 = int32_t1.indexOf(2)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:219")
        var res2 = int32_t1.indexOf(7)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:222")
        var res3 = int32_t1.indexOf(9, 2)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:225")
        var res4 = int32_t1.indexOf(2, -1)
        console.log(res4, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:228")
        var res5 = int32_t1.indexOf(2, -3)
        console.log(res5, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:231")
        expect(res1).toEqual(0)
        expect(res2).toEqual(-1)
        expect(res3).toEqual(2)
        expect(res4).toEqual(-1)
        expect(res5).toEqual(0)
    }
    public func join() {
        var int32_t1 = Int32Array([
            1,
            2,
            3
        ])
        var res1 = int32_t1.join()
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:246")
        var res2 = int32_t1.join(" / ")
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:249")
        var res3 = int32_t1.join("")
        console.log(res3, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:252")
        expect(res1).toEqual("1,2,3")
        expect(res2).toEqual("1 / 2 / 3")
        expect(res3).toEqual("123")
    }
    public func keys() {
        var arr = Int32Array([
            10,
            20,
            30,
            40,
            50
        ])
        var keys = arr.keys()
        var key = keys.next()
        console.log(key.value, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:265")
        expect(key.value).toEqual(0)
    }
    public func map() {
        var numbers = Int32Array([
            1,
            4,
            9
        ])
        var doubles = numbers.map({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Int32Array) -> NSNumber in
        return value * 2
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:274")
        console.log(doubles.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:275")
        expect(numbers.toString()).toEqual("1,4,9")
        expect(doubles.toString()).toEqual("2,8,18")
    }
    public func reduce() {
        var total_t1 = Int32Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total_t1.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Int32Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:287")
        var total_t2 = Int32Array([
            0,
            1,
            2,
            3
        ])
        var res2 = total_t2.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Int32Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:293")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reduceRight() {
        var total_t1 = Int32Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total_t1.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Int32Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:306")
        var total_t2 = Int32Array([
            0,
            1,
            2,
            3
        ])
        var res2 = total_t2.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Int32Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:312")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reverse() {
        var int32 = Int32Array([
            1,
            2,
            3
        ])
        int32.reverse()
        console.log(int32.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:324")
        expect(int32.toString()).toEqual("3,2,1")
    }
    public func slice() {
        var int32_t1 = Int32Array([
            1,
            2,
            3
        ])
        var res1 = int32_t1.slice(1)
        console.log(res1.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:333")
        var res2 = int32_t1.slice(2)
        console.log(res2.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:336")
        var res3 = int32_t1.slice(-2)
        console.log(res3.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:339")
        var res4 = int32_t1.slice(0, 1)
        console.log(res4.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:342")
        expect(res1.toString()).toEqual("2,3")
        expect(res2.toString()).toEqual("3")
        expect(res3.toString()).toEqual("2,3")
        expect(res4.toString()).toEqual("1")
    }
    public func sort() {
        var numbers_t1 = Int32Array([
            40,
            1,
            5
        ])
        numbers_t1.sort()
        console.log(numbers_t1.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:356")
        var numbers_t2 = Int32Array([
            40,
            1,
            5
        ])
        numbers_t2.sort({
        (a, b) -> NSNumber in
        return a - b
        })
        console.log(numbers_t2.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:360")
        expect(numbers_t1.toString()).toEqual("1,5,40")
        expect(numbers_t2.toString()).toEqual("1,5,40")
    }
    public func subarray() {
        var buffer = ArrayBuffer(16)
        var int32 = Int32Array(buffer)
        int32.set([
            1,
            2,
            3
        ])
        console.log(int32.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:373")
        var sub = int32.subarray(0, 4)
        console.log(sub.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:376")
        expect(sub.toString()).toEqual("1,2,3,0")
    }
    public func values() {
        var arr = Int32Array([
            1,
            2,
            3
        ])
        var values = arr.values()
        var value = values.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TInt32Array.uts:386")
        expect(value).toEqual(1)
    }
    public func arrayBufferSlice() {
        var buffer = ArrayBuffer(16)
        var int32 = Int32Array(buffer)
        int32[3] = 42
        console.log(int32.toString(), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:396")
        var res = buffer.slice(8)
        var sliced = Int32Array(res)
        console.log(sliced[1], " at uni_modules/uts-tests/utssdk/TInt32Array.uts:400")
        expect(sliced[1]).toEqual(42)
    }
    public func testSome() {
        var int32 = Int32Array([
            -10,
            20,
            -30,
            40,
            -50
        ])
        var positives = Int32Array([
            10,
            20,
            30,
            40,
            50
        ])
        console.log(int32.some({
        (element: NSNumber, index: NSNumber, array: Int32Array) -> Bool in
        return element < 0
        }), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:410")
        console.log(positives.some({
        (element: NSNumber, index: NSNumber, array: Int32Array) -> Bool in
        return element < 0
        }), " at uni_modules/uts-tests/utssdk/TInt32Array.uts:413")
        expect(positives.some({
        (element: NSNumber, index: NSNumber, array: Int32Array) -> Bool in
        return element < 0
        })).toEqual(false)
        expect(int32.some({
        (element: NSNumber, index: NSNumber, array: Int32Array) -> Bool in
        return element < 0
        })).toEqual(true)
    }
}
@objc(UTSSDKModulesUtsTestsTUint8Array)
@objcMembers
public class TUint8Array : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TUint8Array", "uni_modules/uts-tests/utssdk/TUInt8Array.uts", 2, 14)
    }
    public func test() {
        self.testMAX()
        self.testConstructor()
        self.testSet()
        self.testCopyWith()
        self.testEvery()
        self.testFill()
        self.testFilter()
        self.find()
        self.findIndex()
        self.foreach()
        self.iterator()
        self.includes()
        self.indexOf()
        self.join()
        self.keys()
        self.map()
        self.reduce()
        self.reduceRight()
        self.reverse()
        self.slice()
        self.sort()
        self.subarray()
        self.values()
        self.arrayBufferSlice()
    }
    public func of() {
        var array = Uint8Array.of(1, 2, 3)
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:41")
        expect(array.toString()).toEqual("1,2,3")
    }
    public func from() {
        var s = UTSSet([
            1,
            2,
            3
        ])
        var unit8 = Uint8Array.from(s)
        console.log(unit8.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:49")
        expect(unit8.toString()).toEqual("1,2,3")
    }
    public func testMAX() {
        var uint8 = Uint8Array(16)
        uint8[0] = 255
        expect(uint8[0]).toEqual(255)
    }
    public func testConstructor() {
        var buffer = ArrayBuffer(16)
        var uint8 = Uint8Array(buffer)
        uint8[5] = 42
        expect(uint8.toString()).toEqual("0,0,0,0,0,42,0,0,0,0,0,0,0,0,0,0")
    }
    public func testSet() {
        var uint8 = Uint8Array(8)
        var array: [NSNumber] = [
            1,
            2,
            3
        ]
        uint8.set(array, 1)
        console.log(uint8.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:71")
        expect(uint8.toString()).toEqual("0,1,2,3,0,0,0,0")
    }
    public func testCopyWith() {
        console.log("testCopyWith 1", " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:78")
        var uint8 = Uint8Array(8)
        uint8.set([
            1,
            2,
            3
        ], 1)
        uint8.copyWithin(3, 0, 3)
        console.log(uint8.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:82")
        expect(uint8.toString()).toEqual("0,1,2,0,1,2,0,0")
    }
    public func testEvery() {
        var result = Uint8Array([
            12,
            5,
            8,
            130,
            44
        ]).every({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8Array) -> Bool in
        return value < 40
        })
        console.log(result, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:91")
        expect(result).toEqual(false)
    }
    public func testFill() {
        var uint8_t1 = Uint8Array([
            1,
            2,
            3
        ]).fill(4)
        console.log(uint8_t1.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:99")
        var uint8_t2 = Uint8Array([
            1,
            2,
            3
        ]).fill(4, 1)
        console.log(uint8_t2.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:102")
        var uint8_t3 = Uint8Array([
            1,
            2,
            3
        ]).fill(4, 1, 2)
        console.log(uint8_t3.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:105")
        var uint8_t4 = Uint8Array([
            1,
            2,
            3
        ]).fill(4, 1, 1)
        console.log(uint8_t4.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:108")
        var uint8_t5 = Uint8Array([
            1,
            2,
            3
        ]).fill(4, -3, -2)
        console.log(uint8_t5.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:111")
        expect(uint8_t1.toString()).toEqual("4,4,4")
        expect(uint8_t2.toString()).toEqual("1,4,4")
        expect(uint8_t3.toString()).toEqual("1,4,3")
        expect(uint8_t4.toString()).toEqual("1,2,3")
        expect(uint8_t5.toString()).toEqual("4,2,3")
    }
    public func testFilter() {
        var uint8 = Uint8Array([
            12,
            5,
            8,
            44
        ]).filter({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8Array) -> Bool in
        return value >= 10
        })
        console.log(uint8.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:125")
        expect(uint8.toString()).toEqual("12,44")
    }
    public func find() {
        var uint8 = Uint8Array([
            4,
            5,
            8,
            12
        ])
        var res = uint8.find({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8Array) -> Bool in
        return value > 5
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:134")
        expect(res).toEqual(8)
    }
    public func findIndex() {
        var uint8_t1 = Uint8Array([
            4,
            6,
            8,
            12
        ])
        var res1 = uint8_t1.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8Array) -> Bool in
        return value > 100
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:142")
        var uint8_t2 = Uint8Array([
            4,
            6,
            7,
            120
        ])
        var res2 = uint8_t2.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8Array) -> Bool in
        return value > 100
        })
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:146")
        expect(res1).toEqual(-1)
        expect(res2).toEqual(3)
    }
    public func foreach() {
        Uint8Array([
            0,
            1,
            2,
            3
        ]).forEach({
        (value: NSNumber, index: NSNumber, _: Uint8Array) -> Void in
        console.log("""
a[\(index)] = \(value)
""", " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:157")
        })
    }
    public func iterator() {
        var arr = Uint8Array([
            10,
            20,
            30,
            40,
            50
        ])
        var entries = arr.entries()
        var entry = entries.next().value
        console.log(entry![1], " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:171")
        expect(entry![1]).toEqual(10)
    }
    public func includes() {
        var uint8_t1 = Uint8Array([
            1,
            2,
            3
        ])
        var res1 = uint8_t1.includes(2)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:185")
        var res2 = uint8_t1.includes(4)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:188")
        var res3 = uint8_t1.includes(3, 3)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:191")
        expect(res1).toEqual(true)
        expect(res2).toEqual(false)
        expect(res3).toEqual(false)
    }
    public func indexOf() {
        var uint8_t1 = Uint8Array([
            2,
            5,
            9
        ])
        var res1 = uint8_t1.indexOf(2)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:204")
        var res2 = uint8_t1.indexOf(7)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:207")
        var res3 = uint8_t1.indexOf(9, 2)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:210")
        var res4 = uint8_t1.indexOf(2, -1)
        console.log(res4, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:213")
        var res5 = uint8_t1.indexOf(2, -3)
        console.log(res5, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:216")
        expect(res1).toEqual(0)
        expect(res2).toEqual(-1)
        expect(res3).toEqual(2)
        expect(res4).toEqual(-1)
        expect(res5).toEqual(0)
    }
    public func join() {
        var uint8_t1 = Uint8Array([
            1,
            2,
            3
        ])
        var res1 = uint8_t1.join()
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:231")
        var res2 = uint8_t1.join(" / ")
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:234")
        var res3 = uint8_t1.join("")
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:237")
        expect(res1).toEqual("1,2,3")
        expect(res2).toEqual("1 / 2 / 3")
        expect(res3).toEqual("123")
    }
    public func keys() {
        var arr = Uint8Array([
            10,
            20,
            30,
            40,
            50
        ])
        var keys = arr.keys()
        var value = keys.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:251")
        expect(value).toEqual(0)
    }
    public func map() {
        var numbers = Uint8Array([
            1,
            4,
            9
        ])
        var doubles = numbers.map({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8Array) -> NSNumber in
        return value * 2
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:260")
        console.log(doubles.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:261")
        expect(numbers.toString()).toEqual("1,4,9")
        expect(doubles.toString()).toEqual("2,8,18")
    }
    public func reduce() {
        var uint8_t1 = Uint8Array([
            0,
            1,
            2,
            3
        ])
        var res1 = uint8_t1.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint8Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:271")
        var res2 = uint8_t1.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint8Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:275")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reduceRight() {
        var uint8_t1 = Uint8Array([
            0,
            1,
            2,
            3
        ])
        var res1 = uint8_t1.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint8Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:287")
        var res2 = uint8_t1.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint8Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:291")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reverse() {
        var uint8 = Uint8Array([
            1,
            2,
            3
        ])
        uint8.reverse()
        console.log(uint8.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:303")
        expect(uint8.toString()).toEqual("3,2,1")
    }
    public func slice() {
        var uint8_t1 = Uint8Array([
            1,
            2,
            3
        ])
        var res1 = uint8_t1.slice(1)
        console.log(res1.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:312")
        var res2 = uint8_t1.slice(2)
        console.log(res2.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:315")
        var res3 = uint8_t1.slice(-2)
        console.log(res3.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:318")
        var res4 = uint8_t1.slice(0, 1)
        console.log(res4.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:321")
        expect(res1.toString()).toEqual("2,3")
        expect(res2.toString()).toEqual("3")
        expect(res3.toString()).toEqual("2,3")
        expect(res4.toString()).toEqual("1")
    }
    public func sort() {
        var numbers_t1 = Uint8Array([
            40,
            1,
            5
        ])
        numbers_t1.sort()
        console.log(numbers_t1.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:335")
        var numbers_t2 = Uint8Array([
            40,
            1,
            5
        ])
        numbers_t2.sort({
        (a, b) -> NSNumber in
        return a - b
        })
        console.log(numbers_t2.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:339")
        expect(numbers_t1.toString()).toEqual("1,5,40")
        expect(numbers_t2.toString()).toEqual("1,5,40")
    }
    public func subarray() {
        var buffer = ArrayBuffer(16)
        var uint8_t1 = Uint8Array(buffer)
        uint8_t1.set([
            1,
            2,
            3
        ])
        console.log(uint8_t1.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:352")
        var sub_t1 = uint8_t1.subarray(0, 4)
        console.log(sub_t1.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:355")
        expect(uint8_t1.toString()).toEqual("1,2,3,0,0,0,0,0,0,0,0,0,0,0,0,0")
        expect(sub_t1.toString()).toEqual("1,2,3,0")
    }
    public func values() {
        var arr = Uint8Array([
            1,
            2,
            3
        ])
        var values = arr.values()
        var value = values.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:367")
        expect(value).toEqual(1)
    }
    public func arrayBufferSlice() {
        var buffer = ArrayBuffer(16)
        var uint8 = Uint8Array(buffer)
        uint8[4] = 42
        console.log(uint8.toString(), " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:377")
        var res = buffer.slice(4, 12)
        var sliced = Uint8Array(res)
        console.log(sliced[0], " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:381")
        expect(sliced[0]).toEqual(42)
    }
    public func testSome() {
        var uint8_t1 = Uint8Array([
            8,
            20,
            30,
            40,
            50
        ])
        var positives_t1 = Uint8Array([
            10,
            20,
            30,
            40,
            50
        ])
        var res_t1 = uint8_t1.some({
        (_ element: NSNumber, _ index: NSNumber, _ array: Uint8Array) -> Bool in
        return element < 10
        })
        console.log("uint8_t1", res_t1, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:394")
        var res_t2 = positives_t1.some({
        (_ element: NSNumber, _ index: NSNumber, _ array: Uint8Array) -> Bool in
        return element < 0
        })
        console.log("positives_t1", res_t2, " at uni_modules/uts-tests/utssdk/TUInt8Array.uts:399")
        expect(res_t1).toEqual(true)
        expect(res_t2).toEqual(false)
    }
}
@objc(UTSSDKModulesUtsTestsTUint8ClampedArray)
@objcMembers
public class TUint8ClampedArray : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TUint8ClampedArray", "uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts", 2, 14)
    }
    public func test() {
        self.testMAX()
        self.testConstructor()
        self.testSet()
        self.testCopyWith()
        self.testEvery()
        self.testFill()
        self.testFilter()
        self.find()
        self.findIndex()
        self.foreach()
        self.iterator()
        self.includes()
        self.indexOf()
        self.join()
        self.keys()
        self.map()
        self.reduce()
        self.reduceRight()
        self.reverse()
        self.slice()
        self.sort()
        self.subarray()
        self.values()
        self.arrayBufferSlice()
    }
    public func from() {
        var array = Uint8ClampedArray.from([
            1,
            2,
            3
        ], {
        (_ v: NSNumber, _ _: NSNumber) -> NSNumber in
        return v + v
        })
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:42")
        expect(array.toString()).toEqual("2,4,6")
    }
    public func of() {
        var array = Uint8ClampedArray.of(1, 2, 3)
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:49")
        expect(array.toString()).toEqual("1,2,3")
    }
    public func testMAX() {
        var uint8Clamped = Uint8ClampedArray(16)
        uint8Clamped[0] = 255
        expect(uint8Clamped[0]).toEqual(255)
    }
    public func testConstructor() {
        var buffer = ArrayBuffer(16)
        var uint8Clamped = Uint8ClampedArray(buffer)
        uint8Clamped[5] = 42
        expect(uint8Clamped.toString()).toEqual("0,0,0,0,0,42,0,0,0,0,0,0,0,0,0,0")
    }
    public func testSet() {
        var uint8Clamped = Uint8ClampedArray(8)
        var array: [NSNumber] = [
            1,
            2,
            3
        ]
        uint8Clamped.set(array, 1)
        console.log(uint8Clamped.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:71")
        expect(uint8Clamped.toString()).toEqual("0,1,2,3,0,0,0,0")
    }
    public func testCopyWith() {
        console.log("testCopyWith 1", " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:78")
        var uint8Clamped = Uint8ClampedArray(8)
        uint8Clamped.set([
            1,
            2,
            3
        ], 1)
        uint8Clamped.copyWithin(3, 0, 3)
        console.log(uint8Clamped.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:82")
        expect(uint8Clamped.toString()).toEqual("0,1,2,0,1,2,0,0")
    }
    public func testEvery() {
        var result = Uint8ClampedArray([
            12,
            5,
            8,
            130,
            44
        ]).every({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8ClampedArray) -> Bool in
        return value < 40
        })
        console.log(result, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:92")
        expect(result).toEqual(false)
    }
    public func testFill() {
        var uint8Clamped_t1 = Uint8ClampedArray([
            1,
            2,
            3
        ]).fill(4)
        console.log(uint8Clamped_t1.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:100")
        var uint8Clamped_t2 = Uint8ClampedArray([
            1,
            2,
            3
        ]).fill(4, 1)
        console.log(uint8Clamped_t2.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:103")
        var uint8Clamped_t3 = Uint8ClampedArray([
            1,
            2,
            3
        ]).fill(4, 1, 2)
        console.log(uint8Clamped_t3.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:106")
        var uint8Clamped_t4 = Uint8ClampedArray([
            1,
            2,
            3
        ]).fill(4, 1, 1)
        console.log(uint8Clamped_t4.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:109")
        var uint8Clamped_t5 = Uint8ClampedArray([
            1,
            2,
            3
        ]).fill(4, -3, -2)
        console.log(uint8Clamped_t5.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:112")
        expect(uint8Clamped_t1.toString()).toEqual("4,4,4")
        expect(uint8Clamped_t2.toString()).toEqual("1,4,4")
        expect(uint8Clamped_t3.toString()).toEqual("1,4,3")
        expect(uint8Clamped_t4.toString()).toEqual("1,2,3")
        expect(uint8Clamped_t5.toString()).toEqual("4,2,3")
    }
    public func testFilter() {
        var uint8Clamped = Uint8ClampedArray([
            12,
            5,
            8,
            44
        ]).filter({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8ClampedArray) -> Bool in
        return value >= 10
        })
        console.log(uint8Clamped.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:130")
        expect(uint8Clamped.toString()).toEqual("12,44")
    }
    public func find() {
        var uint8Clamped = Uint8ClampedArray([
            4,
            5,
            8,
            12
        ])
        var res = uint8Clamped.find({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8ClampedArray) -> Bool in
        return value > 5
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:139")
        expect(res).toEqual(8)
    }
    public func findIndex() {
        var uint8Clamped_t1 = Uint8ClampedArray([
            4,
            6,
            8,
            12
        ])
        var res1 = uint8Clamped_t1.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8ClampedArray) -> Bool in
        return value > 100
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:148")
        var uint8Clamped_t2 = Uint8ClampedArray([
            4,
            6,
            7,
            120
        ])
        var res2 = uint8Clamped_t2.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8ClampedArray) -> Bool in
        return value > 100
        })
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:152")
        expect(res1).toEqual(-1)
        expect(res2).toEqual(3)
    }
    public func foreach() {
        Uint8ClampedArray([
            0,
            1,
            2,
            3
        ]).forEach({
        (value: NSNumber, index: NSNumber, _: Uint8ClampedArray) -> Void in
        console.log("""
a[\(index)] = \(value)
""", " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:163")
        })
    }
    public func iterator() {
        var arr = Uint8ClampedArray([
            10,
            20,
            30,
            40,
            50
        ])
        var entries = arr.entries()
        var entry = entries.next().value
        console.log(entry![1], " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:177")
        expect(entry![1]).toEqual(10)
    }
    public func includes() {
        var uint8Clamped_t1 = Uint8ClampedArray([
            1,
            2,
            3
        ])
        var res1 = uint8Clamped_t1.includes(2)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:192")
        var uint8Clamped_t2 = Uint8ClampedArray([
            1,
            2,
            3
        ])
        var res2 = uint8Clamped_t2.includes(4)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:196")
        var uint8Clamped_t3 = Uint8ClampedArray([
            1,
            2,
            3
        ])
        var res3 = uint8Clamped_t3.includes(3, 3)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:200")
        expect(res1).toEqual(true)
        expect(res2).toEqual(false)
        expect(res3).toEqual(false)
    }
    public func indexOf() {
        var uint8Clamped_t1 = Uint8ClampedArray([
            2,
            5,
            9
        ])
        var res1 = uint8Clamped_t1.indexOf(2)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:212")
        var uint8Clamped_t2 = Uint8ClampedArray([
            2,
            5,
            9
        ])
        var res2 = uint8Clamped_t2.indexOf(7)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:216")
        var uint8Clamped_t3 = Uint8ClampedArray([
            2,
            5,
            9
        ])
        var res3 = uint8Clamped_t3.indexOf(9, 2)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:220")
        var uint8Clamped_t4 = Uint8ClampedArray([
            2,
            5,
            9
        ])
        var res4 = uint8Clamped_t4.indexOf(2, -1)
        console.log(res4, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:224")
        var uint8Clamped_t5 = Uint8ClampedArray([
            2,
            5,
            9
        ])
        var res5 = uint8Clamped_t5.indexOf(2, -3)
        console.log(res5, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:228")
        expect(res1).toEqual(0)
        expect(res2).toEqual(-1)
        expect(res3).toEqual(2)
        expect(res4).toEqual(-1)
        expect(res5).toEqual(0)
    }
    public func join() {
        var uint8Clamped_t1 = Uint8ClampedArray([
            1,
            2,
            3
        ])
        var res1 = uint8Clamped_t1.join()
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:243")
        var uint8Clamped_t2 = Uint8ClampedArray([
            1,
            2,
            3
        ])
        var res2 = uint8Clamped_t2.join(" / ")
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:247")
        var uint8Clamped_t3 = Uint8ClampedArray([
            1,
            2,
            3
        ])
        var res3 = uint8Clamped_t3.join("")
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:251")
        expect(res1).toEqual("1,2,3")
        expect(res2).toEqual("1 / 2 / 3")
        expect(res3).toEqual("123")
    }
    public func keys() {
        var arr = Uint8ClampedArray([
            10,
            20,
            30,
            40,
            50
        ])
        var keys = arr.keys()
        var value = keys.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:264")
        expect(value).toEqual(0)
    }
    public func map() {
        var numbers = Uint8ClampedArray([
            1,
            4,
            9
        ])
        var doubles = numbers.map({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint8ClampedArray) -> NSNumber in
        return value * 2
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:273")
        console.log(doubles.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:274")
        expect(doubles.toString()).toEqual("2,8,18")
    }
    public func reduce() {
        var total_t1 = Uint8ClampedArray([
            0,
            1,
            2,
            3
        ])
        var res1 = total_t1.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint8ClampedArray) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:284")
        var total_t2 = Uint8ClampedArray([
            0,
            1,
            2,
            3
        ])
        var res2 = total_t2.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint8ClampedArray) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:289")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reduceRight() {
        var total_t1 = Uint8ClampedArray([
            0,
            1,
            2,
            3
        ])
        var res1 = total_t1.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint8ClampedArray) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:301")
        var total_t2 = Uint8ClampedArray([
            0,
            1,
            2,
            3
        ])
        var res2 = total_t2.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint8ClampedArray) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:306")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reverse() {
        var uint8Clamped = Uint8ClampedArray([
            1,
            2,
            3
        ])
        uint8Clamped.reverse()
        console.log(uint8Clamped.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:318")
        expect(uint8Clamped.toString()).toEqual("3,2,1")
    }
    public func slice() {
        var uint8Clamped_t1 = Uint8ClampedArray([
            1,
            2,
            3
        ])
        var res1 = uint8Clamped_t1.slice(1)
        console.log(res1.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:327")
        var res2 = uint8Clamped_t1.slice(2)
        console.log(res2.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:330")
        var res3 = uint8Clamped_t1.slice(-2)
        console.log(res3.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:333")
        var res4 = uint8Clamped_t1.slice(0, 1)
        console.log(res4.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:336")
        expect(res1.toString()).toEqual("2,3")
        expect(res2.toString()).toEqual("3")
        expect(res3.toString()).toEqual("2,3")
        expect(res4.toString()).toEqual("1")
    }
    public func sort() {
        var uint8Clamped_t1 = Uint8ClampedArray([
            40,
            1,
            5
        ])
        uint8Clamped_t1.sort()
        var res1 = uint8Clamped_t1.toString()
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:348")
        uint8Clamped_t1.sort({
        (a, b) -> NSNumber in
        return a - b
        })
        var res2 = uint8Clamped_t1.toString()
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:352")
        expect(res1).toEqual("1,5,40")
        expect(res2).toEqual("1,5,40")
    }
    public func subarray() {
        var buffer = ArrayBuffer(16)
        var uint8Clamped_t1 = Uint8ClampedArray(buffer)
        uint8Clamped_t1.set([
            1,
            2,
            3
        ])
        var res1 = uint8Clamped_t1.toString()
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:365")
        var sub = uint8Clamped_t1.subarray(0, 4)
        var res2 = sub.toString()
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:369")
        expect(res1).toEqual("1,2,3,0,0,0,0,0,0,0,0,0,0,0,0,0")
        expect(res2).toEqual("1,2,3,0")
    }
    public func values() {
        var arr = Uint8ClampedArray([
            1,
            2,
            3
        ])
        var values = arr.values()
        var value = values.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:381")
        expect(value).toEqual(1)
    }
    public func arrayBufferSlice() {
        var buffer = ArrayBuffer(16)
        var uint8Clamped = Uint8ClampedArray(buffer)
        uint8Clamped[4] = 42
        console.log(uint8Clamped.toString(), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:391")
        var res = buffer.slice(4, 12)
        var sliced = Uint8ClampedArray(res)
        console.log(sliced[0], " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:395")
        expect(sliced[0]).toEqual(42)
    }
    public func testSome() {
        var uint8Clamped = Uint8ClampedArray([
            8,
            20,
            30,
            40,
            50
        ])
        var positives = Uint8ClampedArray([
            10,
            20,
            30,
            40,
            50
        ])
        console.log(uint8Clamped.some({
        (element: NSNumber, index: NSNumber, array: Uint8ClampedArray) -> Bool in
        return element < 10
        }), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:405")
        console.log(positives.some({
        (element: NSNumber, index: NSNumber, array: Uint8ClampedArray) -> Bool in
        return element < 0
        }), " at uni_modules/uts-tests/utssdk/TUInt8ClampedArray.uts:410")
        expect(positives.some({
        (element: NSNumber, index: NSNumber, array: Uint8ClampedArray) -> Bool in
        return element < 0
        })).toEqual(false)
        expect(uint8Clamped.some({
        (element: NSNumber, index: NSNumber, array: Uint8ClampedArray) -> Bool in
        return element < 10
        })).toEqual(true)
    }
}
@objc(UTSSDKModulesUtsTestsTUint16Array)
@objcMembers
public class TUint16Array : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TUint16Array", "uni_modules/uts-tests/utssdk/TUint16Array.uts", 2, 14)
    }
    public func test() {
        self.testuint16()
        self.testConstructor()
        self.testSet()
        self.testCopyWith()
        self.testEvery()
        self.testFill()
        self.testFilter()
        self.find()
        self.findIndex()
        self.foreach()
        self.iterator()
        self.includes()
        self.indexOf()
        self.join()
        self.keys()
        self.map()
        self.reduce()
        self.reduceRight()
        self.reverse()
        self.slice()
        self.sort()
        self.subarray()
        self.values()
        self.arrayBufferSlice()
    }
    public func from() {
        var array = Uint16Array.from([
            1,
            2,
            3
        ], {
        (_ v: NSNumber, _ _: NSNumber) -> NSNumber in
        return v + v
        })
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:41")
        expect(array.toString()).toEqual("2,4,6")
    }
    public func of() {
        var array = Uint16Array.of(1, 2, 3)
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:48")
        expect(array.toString()).toEqual("1,2,3")
    }
    public func testuint16() {
        var uint16 = Uint16Array(2)
        uint16[0] = 42
        expect(uint16[0]).toEqual(42)
        expect(uint16.length).toEqual(2)
        expect(Uint16Array.BYTES_PER_ELEMENT).toEqual(4)
        var x = Uint16Array([
            21,
            31,
            3
        ])
        expect(x[1]).toEqual(31)
        var y = Uint16Array(x)
        expect(y[0]).toEqual(21)
        var buffer = ArrayBuffer(16)
        var z = Uint16Array(buffer, 2, 4)
        expect(z.byteOffset).toEqual(2)
        expect(z.length).toEqual(4)
    }
    public func testConstructor() {
        var buffer = ArrayBuffer(16)
        var uint16 = Uint16Array(buffer)
        uint16[1] = 42
        expect(uint16.toString()).toEqual("0,42,0,0,0,0,0,0")
    }
    public func testSet() {
        var uint16 = Uint16Array(8)
        var array: [NSNumber] = [
            1,
            2,
            3
        ]
        uint16.set(array, 1)
        console.log(uint16.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:83")
        expect(uint16.toString()).toEqual("0,1,2,3,0,0,0,0")
    }
    public func testCopyWith() {
        console.log("testCopyWith 1", " at uni_modules/uts-tests/utssdk/TUint16Array.uts:90")
        var uint16 = Uint16Array(8)
        uint16.set([
            1,
            2,
            3
        ], 1)
        console.log("testCopyWith 2", " at uni_modules/uts-tests/utssdk/TUint16Array.uts:93")
        uint16.copyWithin(3, 0, 3)
        console.log("testCopyWith 3", " at uni_modules/uts-tests/utssdk/TUint16Array.uts:95")
        console.log(uint16.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:96")
        expect(uint16.toString()).toEqual("0,1,2,0,1,2,0,0")
    }
    public func testEvery() {
        var result = Uint16Array([
            12,
            5,
            8,
            130,
            44
        ]).every({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint16Array) -> Bool in
        return value < 40
        })
        console.log(result, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:105")
        expect(result).toEqual(false)
    }
    public func testFill() {
        var uint16 = Uint16Array([
            1,
            2,
            3
        ]).fill(4)
        console.log(uint16.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:113")
        var uint16_t1 = Uint16Array([
            1,
            2,
            3
        ]).fill(4, 1)
        console.log(uint16_t1.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:116")
        var uint16_t2 = Uint16Array([
            1,
            2,
            3
        ]).fill(4, 1, 2)
        console.log(uint16_t2.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:119")
        var uint16_t3 = Uint16Array([
            1,
            2,
            3
        ]).fill(4, 1, 1)
        console.log(uint16_t3.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:122")
        var uint16_t4 = Uint16Array([
            1,
            2,
            3
        ]).fill(4, -3, -2)
        console.log(uint16_t4.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:125")
        expect(uint16_t4.toString()).toEqual("4,2,3")
        expect(uint16.toString()).toEqual("4,4,4")
        expect(uint16_t1.toString()).toEqual("1,4,4")
        expect(uint16_t2.toString()).toEqual("1,4,3")
        expect(uint16_t3.toString()).toEqual("1,2,3")
    }
    public func testFilter() {
        var uint16 = Uint16Array([
            12,
            5,
            8,
            44
        ]).filter({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint16Array) -> Bool in
        return value >= 10
        })
        console.log(uint16.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:138")
        expect(uint16.toString()).toEqual("12,44")
    }
    public func find() {
        var uint16 = Uint16Array([
            4,
            5,
            8,
            12
        ])
        var res = uint16.find({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint16Array) -> Bool in
        return value > 5
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:147")
        expect(res).toEqual(8)
    }
    public func findIndex() {
        var uint16 = Uint16Array([
            4,
            6,
            8,
            12
        ])
        var res = uint16.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint16Array) -> Bool in
        return value > 100
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:156")
        var uuint16 = Uint16Array([
            4,
            6,
            7,
            120
        ])
        var res1 = uuint16.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint16Array) -> Bool in
        return value > 100
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:161")
        expect(res1).toEqual(3)
        expect(res).toEqual(-1)
    }
    public func foreach() {
        Uint16Array([
            0,
            1,
            2,
            3
        ]).forEach({
        (value: NSNumber, index: NSNumber, _a: Uint16Array) -> Void in
        console.log("""
a[\(index)] = \(value)
""", " at uni_modules/uts-tests/utssdk/TUint16Array.uts:171")
        })
    }
    public func iterator() {
        var arr = Uint16Array([
            10,
            20,
            30,
            40,
            50
        ])
        var entries = arr.entries()
        var entry = entries.next().value
        console.log(entry![1], " at uni_modules/uts-tests/utssdk/TUint16Array.uts:185")
        expect(entry![1]).toEqual(10)
    }
    public func includes() {
        var uint16 = Uint16Array([
            1,
            2,
            3
        ])
        var res = uint16.includes(2)
        console.log(res, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:201")
        var res1 = uint16.includes(4)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:204")
        var res2 = uint16.includes(3, 3)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:207")
        expect(res2).toEqual(false)
        expect(res1).toEqual(false)
        expect(res).toEqual(true)
    }
    public func indexOf() {
        var uint16 = Uint16Array([
            2,
            5,
            9
        ])
        var res1 = uint16.indexOf(2)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:219")
        var res2 = uint16.indexOf(7)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:222")
        var res3 = uint16.indexOf(9, 2)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:225")
        var res4 = uint16.indexOf(2, -1)
        console.log(res4, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:228")
        var res5 = uint16.indexOf(2, -3)
        console.log(res5, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:231")
        expect(res1).toEqual(0)
        expect(res2).toEqual(-1)
        expect(res3).toEqual(2)
        expect(res4).toEqual(-1)
        expect(res5).toEqual(0)
    }
    public func join() {
        var uint16 = Uint16Array([
            1,
            2,
            3
        ])
        var res1 = uint16.join()
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:244")
        var res2 = uint16.join(" / ")
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:247")
        var res3 = uint16.join("")
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:250")
        expect(res1).toEqual("1,2,3")
        expect(res2).toEqual("1 / 2 / 3")
        expect(res3).toEqual("123")
    }
    public func keys() {
        var arr = Uint16Array([
            10,
            20,
            30,
            40,
            50
        ])
        var keys = arr.keys()
        var value = keys.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:263")
        expect(value).toEqual(0)
    }
    public func map() {
        var numbers = Uint16Array([
            1,
            4,
            9
        ])
        var doubles = numbers.map({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint16Array) -> NSNumber in
        return value * 2
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:272")
        console.log(doubles.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:273")
        expect(numbers.toString()).toEqual("1,4,9")
        expect(doubles.toString()).toEqual("2,8,18")
    }
    public func reduce() {
        var total = Uint16Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint16Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:284")
        total = Uint16Array([
            0,
            1,
            2,
            3
        ])
        var res2 = total.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint16Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:290")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reduceRight() {
        var total = Uint16Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint16Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:303")
        total = Uint16Array([
            0,
            1,
            2,
            3
        ])
        var res2 = total.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint16Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:309")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reverse() {
        var uint16 = Uint16Array([
            1,
            2,
            3
        ])
        uint16.reverse()
        console.log(uint16.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:320")
        expect(uint16.toString()).toEqual("3,2,1")
    }
    public func slice() {
        var uint16 = Uint16Array([
            1,
            2,
            3
        ])
        var res1 = uint16.slice(1)
        console.log(res1.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:329")
        var res2 = uint16.slice(2)
        console.log(res2.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:332")
        var res3 = uint16.slice(-2)
        console.log(res3.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:335")
        var res4 = uint16.slice(0, 1)
        console.log(res4.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:338")
        expect(res1.toString()).toEqual("2,3")
        expect(res2.toString()).toEqual("3")
        expect(res3.toString()).toEqual("2,3")
        expect(res4.toString()).toEqual("1")
    }
    public func sort() {
        var numbers = Uint16Array([
            40,
            1,
            5
        ])
        numbers.sort()
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:352")
        numbers.sort({
        (a, b) -> NSNumber in
        return a - b
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:355")
        expect(numbers.toString()).toEqual("1,5,40")
        expect(numbers.toString()).toEqual("1,5,40")
    }
    public func subarray() {
        var buffer = ArrayBuffer(16)
        var uint16 = Uint16Array(buffer)
        uint16.set([
            1,
            2,
            3
        ])
        console.log(uint16.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:368")
        var sub = uint16.subarray(0, 4)
        console.log(sub.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:371")
        expect(uint16.toString()).toEqual("1,2,3,0,0,0,0,0")
        expect(sub.toString()).toEqual("1,2,3,0")
    }
    public func values() {
        var arr = Uint16Array([
            1,
            2,
            3
        ])
        var values = arr.values()
        var value = values.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:384")
        expect(value).toEqual(1)
    }
    public func arrayBufferSlice() {
        var buffer = ArrayBuffer(16)
        var uint16 = Uint16Array(buffer)
        uint16[4] = 42
        console.log(uint16.toString(), " at uni_modules/uts-tests/utssdk/TUint16Array.uts:394")
        var res = buffer.slice(8)
        var sliced = Uint16Array(res)
        console.log(sliced[0], " at uni_modules/uts-tests/utssdk/TUint16Array.uts:398")
        expect(uint16.toString()).toEqual("0,0,0,0,42,0,0,0")
        expect(sliced[0]).toEqual(42)
    }
    public func testSome() {
        var uint16 = Uint16Array([
            8,
            20,
            30,
            40,
            50
        ])
        var positives = Uint16Array([
            10,
            20,
            30,
            40,
            50
        ])
        var res1 = uint16.some({
        (_ element: NSNumber, _ index: NSNumber, _ array: Uint16Array) -> Bool in
        return element < 10
        })
        console.log("uint16", res1, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:414")
        var res2 = positives.some({
        (_ element: NSNumber, _ index: NSNumber, _ array: Uint16Array) -> Bool in
        return element < 0
        })
        console.log("positives", res2, " at uni_modules/uts-tests/utssdk/TUint16Array.uts:419")
        expect(res1).toEqual(true)
        expect(res2).toEqual(false)
    }
}
@objc(UTSSDKModulesUtsTestsTUint32Array)
@objcMembers
public class TUint32Array : NSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TUint32Array", "uni_modules/uts-tests/utssdk/TUint32Array.uts", 2, 14)
    }
    public func test() {
        self.testuint32()
        self.testConstructor()
        self.testSet()
        self.testCopyWith()
        self.testEvery()
        self.testFill()
        self.testFilter()
        self.find()
        self.findIndex()
        self.foreach()
        self.iterator()
        self.includes()
        self.indexOf()
        self.join()
        self.keys()
        self.map()
        self.reduce()
        self.reduceRight()
        self.reverse()
        self.slice()
        self.sort()
        self.subarray()
        self.values()
        self.arrayBufferSlice()
    }
    public func from() {
        var array = Uint32Array.from([
            1,
            2,
            3
        ], {
        (_ v: NSNumber, _ _: NSNumber) -> NSNumber in
        return v + v
        })
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TUint32Array.uts:41")
        expect(array.toString()).toEqual("2,4,6")
    }
    public func of() {
        var array = Uint32Array.of(1, 2, 3)
        console.log(array.toString(), " at uni_modules/uts-tests/utssdk/TUint32Array.uts:48")
        expect(array.toString()).toEqual("1,2,3")
    }
    public func testuint32() {
        var uint32 = Uint32Array(2)
        uint32[0] = 42
        expect(uint32[0]).toEqual(42)
        expect(uint32.length).toEqual(2)
        expect(Uint32Array.BYTES_PER_ELEMENT).toEqual(4)
        var x = Uint32Array([
            21,
            31,
            3
        ])
        expect(x[1]).toEqual(31)
        var y = Uint32Array(x)
        expect(y[0]).toEqual(21)
        var buffer = ArrayBuffer(16)
        var z = Uint32Array(buffer, 2, 4)
        expect(z.byteOffset).toEqual(2)
        expect(z.length).toEqual(4)
    }
    public func testConstructor() {
        var buffer = ArrayBuffer(16)
        var uint32 = Uint32Array(buffer)
        uint32[1] = 42
        expect(uint32.toString()).toEqual("0,42,0,0")
    }
    public func testSet() {
        var uint32 = Uint32Array(8)
        var array: [NSNumber] = [
            1,
            2,
            3
        ]
        uint32.set(array, 1)
        console.log(uint32.toString(), " at uni_modules/uts-tests/utssdk/TUint32Array.uts:83")
        expect(uint32.toString()).toEqual("0,1,2,3,0,0,0,0")
    }
    public func testCopyWith() {
        var uint32 = Uint32Array(8)
        uint32.set([
            1,
            2,
            3
        ], 1)
        uint32.copyWithin(3, 0, 3)
        var result2 = uint32.toString()
        console.log(result2, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:94")
        expect(result2).toEqual("0,1,2,0,1,2,0,0")
    }
    public func testEvery() {
        var result = Uint32Array([
            12,
            5,
            8,
            130,
            44
        ]).every({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint32Array) -> Bool in
        return value < 40
        })
        console.log(result, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:103")
        expect(result).toEqual(false)
    }
    public func testFill() {
        var uint32 = Uint32Array([
            1,
            2,
            3
        ]).fill(4)
        var result1 = uint32.toString()
        console.log(result1, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:111")
        uint32 = Uint32Array([
            1,
            2,
            3
        ]).fill(4, 1)
        var result2 = uint32.toString()
        console.log(result2, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:115")
        uint32 = Uint32Array([
            1,
            2,
            3
        ]).fill(4, 1, 2)
        var result3 = uint32.toString()
        console.log(result3, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:119")
        uint32 = Uint32Array([
            1,
            2,
            3
        ]).fill(4, 1, 1)
        var result4 = uint32.toString()
        console.log(result4, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:123")
        uint32 = Uint32Array([
            1,
            2,
            3
        ]).fill(4, -3, -2)
        var result5 = uint32.toString()
        console.log(result5, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:127")
        expect(result1).toEqual("4,4,4")
        expect(result2).toEqual("1,4,4")
        expect(result3).toEqual("1,4,3")
        expect(result4).toEqual("1,2,3")
        expect(result5).toEqual("4,2,3")
    }
    public func testFilter() {
        var uint32 = Uint32Array([
            12,
            5,
            8,
            44
        ]).filter({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint32Array) -> Bool in
        return value >= 10
        })
        console.log(uint32.toString(), " at uni_modules/uts-tests/utssdk/TUint32Array.uts:141")
        expect(uint32.toString()).toEqual("12,44")
    }
    public func find() {
        var uint32 = Uint32Array([
            4,
            5,
            8,
            12
        ])
        var res = uint32.find({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint32Array) -> Bool in
        return value > 5
        })
        console.log(res, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:150")
        expect(res).toEqual(8)
    }
    public func findIndex() {
        var uint32 = Uint32Array([
            4,
            6,
            8,
            12
        ])
        var res1 = uint32.findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint32Array) -> Bool in
        return value > 100
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:160")
        var res2 = Uint32Array([
            4,
            6,
            7,
            120
        ]).findIndex({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint32Array) -> Bool in
        return value > 100
        })
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:163")
        expect(res1).toEqual(-1)
        expect(res2).toEqual(3)
    }
    public func foreach() {
        Uint32Array([
            0,
            1,
            2,
            3
        ]).forEach({
        (value: NSNumber, index: NSNumber, _a: Uint32Array) -> Void in
        console.log("""
a[\(index)] = \(value)
""", " at uni_modules/uts-tests/utssdk/TUint32Array.uts:174")
        })
    }
    public func iterator() {
        var arr = Uint32Array([
            10,
            20,
            30,
            40,
            50
        ])
        var entries = arr.entries()
        var entry = entries.next().value
        console.log(entry![1], " at uni_modules/uts-tests/utssdk/TUint32Array.uts:188")
        expect(entry![1]).toEqual(10)
    }
    public func includes() {
        var uint32 = Uint32Array([
            1,
            2,
            3
        ])
        var res1 = uint32.includes(2)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:204")
        var res2 = uint32.includes(4)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:207")
        var res3 = uint32.includes(3, 3)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:210")
        expect(res1).toEqual(true)
        expect(res2).toEqual(false)
        expect(res3).toEqual(false)
    }
    public func indexOf() {
        var uint32 = Uint32Array([
            2,
            5,
            9
        ])
        var res1 = uint32.indexOf(2)
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:224")
        var res2 = uint32.indexOf(7)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:227")
        var res3 = uint32.indexOf(9, 2)
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:230")
        var res4 = uint32.indexOf(2, -1)
        console.log(res4, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:233")
        var res5 = uint32.indexOf(2, -3)
        console.log(res5, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:236")
        expect(res1).toEqual(0)
        expect(res2).toEqual(-1)
        expect(res3).toEqual(2)
        expect(res4).toEqual(-1)
        expect(res5).toEqual(0)
    }
    public func join() {
        var uint32 = Uint32Array([
            1,
            2,
            3
        ])
        var res1 = uint32.join()
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:251")
        var res2 = uint32.join(" / ")
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:254")
        var res3 = uint32.join("")
        console.log(res3, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:257")
        expect(res1).toEqual("1,2,3")
        expect(res2).toEqual("1 / 2 / 3")
        expect(res3).toEqual("123")
    }
    public func keys() {
        var arr = Uint32Array([
            10,
            20,
            30,
            40,
            50
        ])
        var keys = arr.keys()
        var value = keys.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:271")
        expect(value).toEqual(0)
    }
    public func map() {
        var numbers = Uint32Array([
            1,
            4,
            9
        ])
        var doubles = numbers.map({
        (_ value: NSNumber, _ _: NSNumber, _ _a: Uint32Array) -> NSNumber in
        return value * 2
        })
        console.log(numbers.toString(), " at uni_modules/uts-tests/utssdk/TUint32Array.uts:281")
        console.log(doubles.toString(), " at uni_modules/uts-tests/utssdk/TUint32Array.uts:282")
        expect(doubles.toString()).toEqual("2,8,18")
    }
    public func reduce() {
        var total = Uint32Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint32Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:292")
        total = Uint32Array([
            0,
            1,
            2,
            3
        ])
        var res2 = total.reduce({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint32Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:296")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reduceRight() {
        var total = Uint32Array([
            0,
            1,
            2,
            3
        ])
        var res1 = total.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint32Array) -> NSNumber in
        return accumulator + currentValue
        })
        console.log(res1, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:308")
        total = Uint32Array([
            0,
            1,
            2,
            3
        ])
        var res2 = total.reduceRight({
        (_ accumulator: NSNumber, _ currentValue: NSNumber, _ _: NSNumber, _ _a: Uint32Array) -> NSNumber in
        return accumulator + currentValue
        }, 8)
        console.log(res2, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:312")
        expect(res1).toEqual(6)
        expect(res2).toEqual(14)
    }
    public func reverse() {
        var uint32 = Uint32Array([
            1,
            2,
            3
        ])
        uint32.reverse()
        console.log(uint32.toString(), " at uni_modules/uts-tests/utssdk/TUint32Array.uts:323")
        expect(uint32.toString()).toEqual("3,2,1")
    }
    public func slice() {
        var uint32 = Uint32Array([
            1,
            2,
            3
        ])
        var res1 = uint32.slice(1)
        var res1String = res1.toString()
        console.log(res1String, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:335")
        var res2 = uint32.slice(2)
        var res2String = res2.toString()
        console.log(res2String, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:339")
        var res3 = uint32.slice(-2)
        var res3String = res3.toString()
        console.log(res3String, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:343")
        var res4 = uint32.slice(0, 1)
        var res4String = res4.toString()
        console.log(res4String, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:347")
        expect(res1String).toEqual("2,3")
        expect(res2String).toEqual("3")
        expect(res3String).toEqual("2,3")
        expect(res4String).toEqual("1")
    }
    public func sort() {
        var numbers = Uint32Array([
            40,
            1,
            5
        ])
        var numbersString = numbers.toString()
        console.log(numbersString, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:360")
        numbers.sort({
        (a, b) -> NSNumber in
        return a - b
        })
        var sortedString = numbers.toString()
        console.log(sortedString, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:364")
        expect(numbersString).toEqual("40,1,5")
        expect(sortedString).toEqual("1,5,40")
    }
    public func subarray() {
        var buffer = ArrayBuffer(16)
        var uint32 = Uint32Array(buffer)
        uint32.set([
            1,
            2,
            3
        ])
        var uint32String = uint32.toString()
        console.log(uint32String, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:376")
        var sub = uint32.subarray(0, 4)
        var subString = sub.toString()
        console.log(subString, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:380")
        expect(uint32String).toEqual("1,2,3,0")
        expect(subString).toEqual("1,2,3,0")
    }
    public func values() {
        var arr = Uint32Array([
            1,
            2,
            3
        ])
        var values = arr.values()
        var value = values.next().value
        console.log(value, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:393")
        expect(value).toEqual(1)
    }
    public func arrayBufferSlice() {
        var buffer = ArrayBuffer(16)
        var uint32 = Uint32Array(buffer)
        uint32[3] = 42
        console.log(uint32.toString(), " at uni_modules/uts-tests/utssdk/TUint32Array.uts:402")
        var res = buffer.slice(8)
        var sliced = Uint32Array(res)
        console.log(sliced[1], " at uni_modules/uts-tests/utssdk/TUint32Array.uts:406")
        expect(uint32.toString()).toEqual("0,0,0,42")
        expect(sliced[1]).toEqual(42)
    }
    public func testSome() {
        var uint32 = Uint32Array([
            8,
            20,
            30,
            40,
            50
        ])
        var positives = Uint32Array([
            10,
            20,
            30,
            40,
            50
        ])
        var result1 = uint32.some({
        (_ element: NSNumber, _ index: NSNumber, _ array: Uint32Array) -> Bool in
        return element < 10
        })
        console.log(result1, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:421")
        var result2 = positives.some({
        (_ element: NSNumber, _ index: NSNumber, _ array: Uint32Array) -> Bool in
        return element < 0
        })
        console.log(result2, " at uni_modules/uts-tests/utssdk/TUint32Array.uts:426")
        expect(result1).toEqual(true)
        expect(result2).toEqual(false)
    }
}
public var tDataView = TDataView()
public var float32 = TFloat32Array()
public var float64 = TFloat64Array()
public var int8 = TInt8Array()
public var int32 = TInt32Array()
public var uint8 = TUint8Array()
public var uint8Clamped = TUint8ClampedArray()
public var uint16 = TUint16Array()
public var uint32 = TUint32Array()
public var int16 = TInt16Array()
public func testArrayBuffer() -> Result {
    return describe("ArrayBuffer", {
    () -> Void in
    test("arraybuffer_isview", {
    () -> Void in
    var arrayBuffer = ArrayBuffer(16)
    var float64 = Float64Array(arrayBuffer)
    var isView = ArrayBuffer.isView(float64)
    console.log(isView, " at uni_modules/uts-tests/utssdk/ArrayBuffer.uts:34")
    var a: NSNumber = 1
    var isViewA = ArrayBuffer.isView(a)
    console.log(isViewA, " at uni_modules/uts-tests/utssdk/ArrayBuffer.uts:38")
    expect(isView).toEqual(true)
    expect(isViewA).toEqual(false)
    })
    test("arraybuffer_toData", {
    () -> Void in
    var str = "hello world"
    var data = str.data(using: String.Encoding.utf8)!
    var arrayBuffer = ArrayBuffer.fromData(data)
    var uint8Array = Uint8Array(arrayBuffer)
    console.log(uint8Array, " at uni_modules/uts-tests/utssdk/ArrayBuffer.uts:77")
    var td = arrayBuffer.toData()
    var content = String(decoding: td, as: UTF8.self)
    console.log(content, " at uni_modules/uts-tests/utssdk/ArrayBuffer.uts:81")
    expect(uint8Array.toString()).toEqual("104,101,108,108,111,32,119,111,114,108,100")
    expect(content).toEqual("hello world")
    })
    test("dataview_constructor", {
    () -> Void in
    tDataView.setConstructor()
    })
    test("dataview_setInt8", {
    () -> Void in
    tDataView.setInt8()
    })
    test("dataview_setFloat32", {
    () -> Void in
    tDataView.setFloat32()
    })
    test("dataview_setFloat64", {
    () -> Void in
    tDataView.setFloat64()
    })
    test("dataview_setInt16", {
    () -> Void in
    tDataView.setInt16()
    })
    test("dataview_setInt32", {
    () -> Void in
    tDataView.setInt32()
    })
    test("dataview_setUint16", {
    () -> Void in
    tDataView.setUint16()
    })
    test("dataview_setUint32", {
    () -> Void in
    tDataView.setUint32()
    })
    test("dataview_setUint8", {
    () -> Void in
    tDataView.setUint8()
    })
    test("doTestDataViewBigEndian", {
    () -> Void in
    tDataView.doTestDataViewBigEndian()
    })
    test("doTestDataViewLittleEndian", {
    () -> Void in
    tDataView.doTestDataViewLittleEndian()
    })
    test("doTestTypedArrayBigEndian", {
    () -> Void in
    tDataView.doTestTypedArrayBigEndian()
    })
    test("doTestTypedArrayLittleEndian", {
    () -> Void in
    tDataView.doTestTypedArrayLittleEndian()
    })
    test("doTestDataViewFloats", {
    () -> Void in
    tDataView.doTestDataViewFloats()
    })
    test("typedarray_testConstructor", {
    () -> Void in
    var arr: [NSNumber] = [
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        15,
        16
    ]
    var int32 = Int32Array(arr)
    expect(int32.toString()).toEqual("1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16")
    var buffer = ArrayBuffer(64)
    int32 = Int32Array(buffer)
    expect(int32.byteLength).toEqual(64)
    var length: NSNumber = 1024
    var arrUnit8 = Uint8Array(length)
    do {
        var i: NSNumber = 0
        while(i < length){
            arrUnit8[i] = i
            i++
        }
    }
    var uint8 = Uint8Array(arrUnit8)
    expect(uint8.byteLength).toEqual(1024)
    length = 1024
    uint8 = Uint8Array(length)
    do {
        var i: NSNumber = 0
        while(i < length){
            uint8[i] = i
            i++
        }
    }
    var float64 = Float64Array(uint8)
    expect(float64.length).toEqual(1024)
    int32 = Int32Array(16)
    expect(int32.length).toEqual(16)
    })
    test("typedarray_from_different_type", {
    () -> Void in
    var length: NSNumber = 16
    var dest_arrays = [
        Uint8Array(length),
        Int8Array(length),
        Uint16Array(length),
        Int16Array(length),
        Uint32Array(length),
        Int32Array(length),
        Float32Array(length),
        Float64Array(length),
        Uint8ClampedArray(length)
    ]
    var uint8_array = Uint8Array(length)
    var int32_array = Int32Array(length)
    var float32_array = Float32Array(length)
    var float64_array = Float64Array(length)
    do {
        var i: NSNumber = 0
        while(i < length){
            uint8_array[i] = i
            int32_array[i] = i
            float32_array[i] = i
            float64_array[i] = i
            i++
        }
    }
    do {
        var i: NSNumber = 0
        while(i < dest_arrays.length){
            var typed_dest = dest_arrays[i]
            typed_dest.set(uint8_array)
            expect(typed_dest.length).toEqual(16)
            typed_dest.set(int32_array)
            expect(typed_dest.length).toEqual(16)
            typed_dest.set(float32_array)
            expect(typed_dest.length).toEqual(16)
            typed_dest.set(float64_array)
            expect(typed_dest.length).toEqual(16)
            i++
        }
    }
    })
    test("float32_testConstructor", {
    () -> Void in
    float32.testConstructor()
    })
    test("float32_testSet", {
    () -> Void in
    float32.testSet()
    })
    test("float32_testSome", {
    () -> Void in
    float32.testSome()
    })
    test("float32_testFrom", {
    () -> Void in
    float32.from()
    })
    test("float32_testCopyWith", {
    () -> Void in
    float32.testCopyWith()
    })
    test("float32_testEvery", {
    () -> Void in
    float32.testEvery()
    })
    test("float32_testFill", {
    () -> Void in
    float32.testFill()
    })
    test("float32_testFilter", {
    () -> Void in
    float32.testFilter()
    })
    test("float32_find", {
    () -> Void in
    float32.find()
    })
    test("float32_findIndex", {
    () -> Void in
    float32.findIndex()
    })
    test("float32_foreach", {
    () -> Void in
    float32.foreach()
    })
    test("float32_iterator", {
    () -> Void in
    float32.iterator()
    })
    test("float32_includes", {
    () -> Void in
    float32.includes()
    })
    test("float32_indexOf", {
    () -> Void in
    float32.indexOf()
    })
    test("float32_join", {
    () -> Void in
    float32.join()
    })
    test("float32_keys", {
    () -> Void in
    float32.keys()
    })
    test("float32_map", {
    () -> Void in
    float32.map()
    })
    test("float32_reduce", {
    () -> Void in
    float32.reduce()
    })
    test("float32_reduceRight", {
    () -> Void in
    float32.reduceRight()
    })
    test("float32_reverse", {
    () -> Void in
    float32.reverse()
    })
    test("float32_slice", {
    () -> Void in
    float32.slice()
    })
    test("float32_sort", {
    () -> Void in
    float32.sort()
    })
    test("float32_subarray", {
    () -> Void in
    float32.subarray()
    })
    test("float32_values", {
    () -> Void in
    float32.values()
    })
    test("float32_arrayBufferSlice", {
    () -> Void in
    float32.arrayBufferSlice()
    })
    test("float64_testConstructor", {
    () -> Void in
    float64.testConstructor()
    })
    test("float64_testSet", {
    () -> Void in
    float64.testSet()
    })
    test("float64_testCopyWith", {
    () -> Void in
    float64.testCopyWith()
    })
    test("float64_testEvery", {
    () -> Void in
    float64.testEvery()
    })
    test("float64_testFill", {
    () -> Void in
    float64.testFill()
    })
    test("float64_testFilter", {
    () -> Void in
    float64.testFilter()
    })
    test("float64_find", {
    () -> Void in
    float64.find()
    })
    test("float64_findIndex", {
    () -> Void in
    float64.findIndex()
    })
    test("float64_foreach", {
    () -> Void in
    float64.foreach()
    })
    test("float64_iterator", {
    () -> Void in
    float64.iterator()
    })
    test("float64_includes", {
    () -> Void in
    float64.includes()
    })
    test("float64_indexOf", {
    () -> Void in
    float64.indexOf()
    })
    test("float64_join", {
    () -> Void in
    float64.join()
    })
    test("float64_keys", {
    () -> Void in
    float64.keys()
    })
    test("float64_map", {
    () -> Void in
    float64.map()
    })
    test("float64_reduce", {
    () -> Void in
    float64.reduce()
    })
    test("float64_reduceRight", {
    () -> Void in
    float64.reduceRight()
    })
    test("float64_reverse", {
    () -> Void in
    float64.reverse()
    })
    test("float64_slice", {
    () -> Void in
    float64.slice()
    })
    test("float64_sort", {
    () -> Void in
    float64.sort()
    })
    test("float64_subarray", {
    () -> Void in
    float64.subarray()
    })
    test("float64_values", {
    () -> Void in
    float64.values()
    })
    test("float64_arrayBufferSlice", {
    () -> Void in
    float64.arrayBufferSlice()
    })
    test("float64_testSome", {
    () -> Void in
    float64.testSome()
    })
    test("int8_testConstructor", {
    () -> Void in
    int8.testConstructor()
    })
    test("int8_testSet", {
    () -> Void in
    int8.testSet()
    })
    test("int8_testCopyWith", {
    () -> Void in
    int8.testCopyWith()
    })
    test("int8_testEvery", {
    () -> Void in
    int8.testEvery()
    })
    test("int8_testFill", {
    () -> Void in
    int8.testFill()
    })
    test("int8_testFilter", {
    () -> Void in
    int8.testFilter()
    })
    test("int8_find", {
    () -> Void in
    int8.find()
    })
    test("int8_findIndex", {
    () -> Void in
    int8.findIndex()
    })
    test("int8_foreach", {
    () -> Void in
    int8.foreach()
    })
    test("int8_iterator", {
    () -> Void in
    int8.iterator()
    })
    test("int8_includes", {
    () -> Void in
    int8.includes()
    })
    test("int8_indexOf", {
    () -> Void in
    int8.indexOf()
    })
    test("int8_join", {
    () -> Void in
    int8.join()
    })
    test("int8_keys", {
    () -> Void in
    int8.keys()
    })
    test("int8_map", {
    () -> Void in
    int8.map()
    })
    test("int8_reduce", {
    () -> Void in
    int8.reduce()
    })
    test("int8_reduceRight", {
    () -> Void in
    int8.reduceRight()
    })
    test("int8_reverse", {
    () -> Void in
    int8.reverse()
    })
    test("int8_slice", {
    () -> Void in
    int8.slice()
    })
    test("int8_sort", {
    () -> Void in
    int8.sort()
    })
    test("int8_subarray", {
    () -> Void in
    int8.subarray()
    })
    test("int8_values", {
    () -> Void in
    int8.values()
    })
    test("int8_arrayBufferSlice", {
    () -> Void in
    int8.arrayBufferSlice()
    })
    test("int8_testSome", {
    () -> Void in
    int8.testSome()
    })
    test("int16_testConstructor", {
    () -> Void in
    int16.testConstructor()
    })
    test("int16_testSet", {
    () -> Void in
    int16.testSet()
    })
    test("int16_testCopyWith", {
    () -> Void in
    int16.testCopyWith()
    })
    test("int16_testEvery", {
    () -> Void in
    int16.testEvery()
    })
    test("int16_testFill", {
    () -> Void in
    int16.testFill()
    })
    test("int16_testFilter", {
    () -> Void in
    int16.testFilter()
    })
    test("int16_find", {
    () -> Void in
    int16.find()
    })
    test("int16_findIndex", {
    () -> Void in
    int16.findIndex()
    })
    test("int16_foreach", {
    () -> Void in
    int16.foreach()
    })
    test("int16_iterator", {
    () -> Void in
    int16.iterator()
    })
    test("int16_includes", {
    () -> Void in
    int16.includes()
    })
    test("int16_indexOf", {
    () -> Void in
    int16.indexOf()
    })
    test("int16_join", {
    () -> Void in
    int16.join()
    })
    test("int16_keys", {
    () -> Void in
    int16.keys()
    })
    test("int16_map", {
    () -> Void in
    int16.map()
    })
    test("int16_reduce", {
    () -> Void in
    int16.reduce()
    })
    test("int16_reduceRight", {
    () -> Void in
    int16.reduceRight()
    })
    test("int16_reverse", {
    () -> Void in
    int16.reverse()
    })
    test("int16_slice", {
    () -> Void in
    int16.slice()
    })
    test("int16_sort", {
    () -> Void in
    int16.sort()
    })
    test("int16_subarray", {
    () -> Void in
    int16.subarray()
    })
    test("int16_values", {
    () -> Void in
    int16.values()
    })
    test("int16_arrayBufferSlice", {
    () -> Void in
    int16.arrayBufferSlice()
    })
    test("int16_testSome", {
    () -> Void in
    int16.testSome()
    })
    test("int32_testConstructor", {
    () -> Void in
    int32.testConstructor()
    })
    test("int32_testSet", {
    () -> Void in
    int32.testSet()
    })
    test("int32_testCopyWith", {
    () -> Void in
    int32.testCopyWith()
    })
    test("int32_testEvery", {
    () -> Void in
    int32.testEvery()
    })
    test("int32_testFill", {
    () -> Void in
    int32.testFill()
    })
    test("int32_testFilter", {
    () -> Void in
    int32.testFilter()
    })
    test("int32_find", {
    () -> Void in
    int32.find()
    })
    test("int32_findIndex", {
    () -> Void in
    int32.findIndex()
    })
    test("int32_foreach", {
    () -> Void in
    int32.foreach()
    })
    test("int32_iterator", {
    () -> Void in
    int32.iterator()
    })
    test("int32_includes", {
    () -> Void in
    int32.includes()
    })
    test("int32_indexOf", {
    () -> Void in
    int32.indexOf()
    })
    test("int32_join", {
    () -> Void in
    int32.join()
    })
    test("int32_keys", {
    () -> Void in
    int32.keys()
    })
    test("int32_map", {
    () -> Void in
    int32.map()
    })
    test("int32_reduce", {
    () -> Void in
    int32.reduce()
    })
    test("int32_reduceRight", {
    () -> Void in
    int32.reduceRight()
    })
    test("int32_reverse", {
    () -> Void in
    int32.reverse()
    })
    test("int32_slice", {
    () -> Void in
    int32.slice()
    })
    test("int32_sort", {
    () -> Void in
    int32.sort()
    })
    test("int32_subarray", {
    () -> Void in
    int32.subarray()
    })
    test("int32_values", {
    () -> Void in
    int32.values()
    })
    test("int32_arrayBufferSlice", {
    () -> Void in
    int32.arrayBufferSlice()
    })
    test("int32_testSome", {
    () -> Void in
    int32.testSome()
    })
    test("uint8_testConstructor", {
    () -> Void in
    uint8.testConstructor()
    })
    test("uint8_from", {
    () -> Void in
    uint8.from()
    })
    test("uint8_testSet", {
    () -> Void in
    uint8.testSet()
    })
    test("uint8_testCopyWith", {
    () -> Void in
    uint8.testCopyWith()
    })
    test("uint8_testEvery", {
    () -> Void in
    uint8.testEvery()
    })
    test("uint8_testFill", {
    () -> Void in
    uint8.testFill()
    })
    test("uint8_testFilter", {
    () -> Void in
    uint8.testFilter()
    })
    test("uint8_find", {
    () -> Void in
    uint8.find()
    })
    test("uint8_findIndex", {
    () -> Void in
    uint8.findIndex()
    })
    test("uint8_foreach", {
    () -> Void in
    uint8.foreach()
    })
    test("uint8_iterator", {
    () -> Void in
    uint8.iterator()
    })
    test("uint8_includes", {
    () -> Void in
    uint8.includes()
    })
    test("uint8_indexOf", {
    () -> Void in
    uint8.indexOf()
    })
    test("uint8_join", {
    () -> Void in
    uint8.join()
    })
    test("uint8_keys", {
    () -> Void in
    uint8.keys()
    })
    test("uint8_map", {
    () -> Void in
    uint8.map()
    })
    test("uint8_reduce", {
    () -> Void in
    uint8.reduce()
    })
    test("uint8_reduceRight", {
    () -> Void in
    uint8.reduceRight()
    })
    test("uint8_reverse", {
    () -> Void in
    uint8.reverse()
    })
    test("uint8_slice", {
    () -> Void in
    uint8.slice()
    })
    test("uint8_sort", {
    () -> Void in
    uint8.sort()
    })
    test("uint8_subarray", {
    () -> Void in
    uint8.subarray()
    })
    test("uint8_values", {
    () -> Void in
    uint8.values()
    })
    test("uint8_arrayBufferSlice", {
    () -> Void in
    uint8.arrayBufferSlice()
    })
    test("uint8_testSome", {
    () -> Void in
    uint8.testSome()
    })
    test("uint8Clamped_testConstructor", {
    () -> Void in
    uint8Clamped.testConstructor()
    })
    test("uint8Clamped_testSet", {
    () -> Void in
    uint8Clamped.testSet()
    })
    test("uint8Clamped_testCopyWith", {
    () -> Void in
    uint8Clamped.testCopyWith()
    })
    test("uint8Clamped_testEvery", {
    () -> Void in
    uint8Clamped.testEvery()
    })
    test("uint8Clamped_testFill", {
    () -> Void in
    uint8Clamped.testFill()
    })
    test("uint8Clamped_testFilter", {
    () -> Void in
    uint8Clamped.testFilter()
    })
    test("uint8Clamped_find", {
    () -> Void in
    uint8Clamped.find()
    })
    test("uint8Clamped_findIndex", {
    () -> Void in
    uint8Clamped.findIndex()
    })
    test("uint8Clamped_foreach", {
    () -> Void in
    uint8Clamped.foreach()
    })
    test("uint8Clamped_iterator", {
    () -> Void in
    uint8Clamped.iterator()
    })
    test("uint8Clamped_includes", {
    () -> Void in
    uint8Clamped.includes()
    })
    test("uint8Clamped_indexOf", {
    () -> Void in
    uint8Clamped.indexOf()
    })
    test("uint8Clamped_join", {
    () -> Void in
    uint8Clamped.join()
    })
    test("uint8Clamped_keys", {
    () -> Void in
    uint8Clamped.keys()
    })
    test("uint8Clamped_map", {
    () -> Void in
    uint8Clamped.map()
    })
    test("uint8Clamped_reduce", {
    () -> Void in
    uint8Clamped.reduce()
    })
    test("uint8Clamped_reduceRight", {
    () -> Void in
    uint8Clamped.reduceRight()
    })
    test("uint8Clamped_reverse", {
    () -> Void in
    uint8Clamped.reverse()
    })
    test("uint8Clamped_slice", {
    () -> Void in
    uint8Clamped.slice()
    })
    test("uint8Clamped_sort", {
    () -> Void in
    uint8Clamped.sort()
    })
    test("uint8Clamped_subarray", {
    () -> Void in
    uint8Clamped.subarray()
    })
    test("uint8Clamped_values", {
    () -> Void in
    uint8Clamped.values()
    })
    test("uint8Clamped_arrayBufferSlice", {
    () -> Void in
    uint8Clamped.arrayBufferSlice()
    })
    test("uint8Clamped_testSome", {
    () -> Void in
    uint8Clamped.testSome()
    })
    test("uint16_testConstructor", {
    () -> Void in
    uint16.testConstructor()
    })
    test("uint16_testSet", {
    () -> Void in
    uint16.testSet()
    })
    test("uint16_testCopyWith", {
    () -> Void in
    uint16.testCopyWith()
    })
    test("uint16_testEvery", {
    () -> Void in
    uint16.testEvery()
    })
    test("uint16_testFill", {
    () -> Void in
    uint16.testFill()
    })
    test("uint16_testFilter", {
    () -> Void in
    uint16.testFilter()
    })
    test("uint16_find", {
    () -> Void in
    uint16.find()
    })
    test("uint16_findIndex", {
    () -> Void in
    uint16.findIndex()
    })
    test("uint16_foreach", {
    () -> Void in
    uint16.foreach()
    })
    test("uint16_iterator", {
    () -> Void in
    uint16.iterator()
    })
    test("uint16_includes", {
    () -> Void in
    uint16.includes()
    })
    test("uint16_indexOf", {
    () -> Void in
    uint16.indexOf()
    })
    test("uint16_join", {
    () -> Void in
    uint16.join()
    })
    test("uint16_keys", {
    () -> Void in
    uint16.keys()
    })
    test("uint16_map", {
    () -> Void in
    uint16.map()
    })
    test("uint16_reduce", {
    () -> Void in
    uint16.reduce()
    })
    test("uint16_reduceRight", {
    () -> Void in
    uint16.reduceRight()
    })
    test("uint16_reverse", {
    () -> Void in
    uint16.reverse()
    })
    test("uint16_slice", {
    () -> Void in
    uint16.slice()
    })
    test("uint16_sort", {
    () -> Void in
    uint16.sort()
    })
    test("uint16_subarray", {
    () -> Void in
    uint16.subarray()
    })
    test("uint16_values", {
    () -> Void in
    uint16.values()
    })
    test("uint16_arrayBufferSlice", {
    () -> Void in
    uint16.arrayBufferSlice()
    })
    test("uint16_testSome", {
    () -> Void in
    uint16.testSome()
    })
    test("uint32_testConstructor", {
    () -> Void in
    uint32.testConstructor()
    })
    test("uint32_testSet", {
    () -> Void in
    uint32.testSet()
    })
    test("uint32_testCopyWith", {
    () -> Void in
    uint32.testCopyWith()
    })
    test("uint32_testEvery", {
    () -> Void in
    uint32.testEvery()
    })
    test("uint32_testFill", {
    () -> Void in
    uint32.testFill()
    })
    test("uint32_testFilter", {
    () -> Void in
    uint32.testFilter()
    })
    test("uint32_find", {
    () -> Void in
    uint32.find()
    })
    test("uint32_findIndex", {
    () -> Void in
    uint32.findIndex()
    })
    test("uint32_foreach", {
    () -> Void in
    uint32.foreach()
    })
    test("uint32_iterator", {
    () -> Void in
    uint32.iterator()
    })
    test("uint32_includes", {
    () -> Void in
    uint32.includes()
    })
    test("uint32_indexOf", {
    () -> Void in
    uint32.indexOf()
    })
    test("uint32_join", {
    () -> Void in
    uint32.join()
    })
    test("uint32_keys", {
    () -> Void in
    uint32.keys()
    })
    test("uint32_map", {
    () -> Void in
    uint32.map()
    })
    test("uint32_reduce", {
    () -> Void in
    uint32.reduce()
    })
    test("uint32_reduceRight", {
    () -> Void in
    uint32.reduceRight()
    })
    test("uint32_reverse", {
    () -> Void in
    uint32.reverse()
    })
    test("uint32_slice", {
    () -> Void in
    uint32.slice()
    })
    test("uint32_sort", {
    () -> Void in
    uint32.sort()
    })
    test("uint32_subarray", {
    () -> Void in
    uint32.subarray()
    })
    test("uint32_values", {
    () -> Void in
    uint32.values()
    })
    test("uint32_arrayBufferSlice", {
    () -> Void in
    uint32.arrayBufferSlice()
    })
    test("uint32_testSome", {
    () -> Void in
    uint32.testSome()
    })
    })
}
@objc(UTSSDKModulesUtsTestsTestChild)
@objcMembers
public class TestChild : NSObject, UTSValueIterable, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestChild", "uni_modules/uts-tests/utssdk/iterator.uts", 10, 7)
    }
    public var a: String = ""
    public var b: NSNumber = 1
    public var c: Bool = false
    public var holderArray = [
        11,
        22,
        nil,
        33,
        44,
        nil
    ] as! [Any?]
    public func ignoredKeys() -> [String] {
        return [
            "holderArray"
        ]
    }
    public func valueIterator() -> UTSIterator<Any?> {
        var holderIndex: NSNumber = 0
        var obj = UTSIterator<Any?>(UTSJSONObject([
            "next": {
            () -> UTSIteratorResult<Any?> in
            var done = holderIndex == self.holderArray.length
            return UTSIteratorResult<Any?>(UTSJSONObject([
                "done": done,
                "value": done ? nil : self.holderArray[holderIndex++]
            ]))
            }
        ]))
        return obj
    }
}
@objc(UTSSDKModulesUtsTestsTestClass)
@objcMembers
public class TestClass : NSObject, UTSValueIterable, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestClass", "uni_modules/uts-tests/utssdk/iterator.uts", 34, 7)
    }
    public var holderArray = [
        nil,
        nil
    ] as! [Any?]
    public func valueIterator() -> UTSIterator<Any?> {
        var holderIndex: NSNumber = 0
        var arr = self.holderArray.filter({
        (_ value) -> Bool in
        return value != nil
        })
        var obj = UTSIterator<Any?>(UTSJSONObject([
            "next": {
            () -> UTSIteratorResult<Any?> in
            var done = holderIndex == arr.length
            return UTSIteratorResult<Any?>(UTSJSONObject([
                "done": done,
                "value": done ? nil : arr[holderIndex++]
            ]))
            }
        ]))
        return obj
    }
}
@objc(UTSSDKModulesUtsTestsTestClass2)
@objcMembers
public class TestClass2 : NSObject, UTSValueIterable, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestClass2", "uni_modules/uts-tests/utssdk/iterator.uts", 53, 7)
    }
    public var holderArray = [
        11,
        22,
        nil,
        33,
        44,
        nil
    ] as! [Any?]
    public func valueIterator() -> UTSIterator<Any?> {
        var holderIndex: NSNumber = 0
        var arr = self.holderArray.filter({
        (_ value) -> Bool in
        return value != nil
        })
        var obj = UTSIterator<Any?>(UTSJSONObject([
            "next": {
            () -> UTSIteratorResult<Any?> in
            var done = holderIndex == arr.length
            return UTSIteratorResult<Any?>(UTSJSONObject([
                "done": done,
                "value": done ? nil : arr[holderIndex++]
            ]))
            }
        ]))
        return obj
    }
}
@objc(UTSSDKModulesUtsTestsTestClass3)
@objcMembers
public class TestClass3 : NSObject, UTSValueIterable, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("TestClass3", "uni_modules/uts-tests/utssdk/iterator.uts", 72, 7)
    }
    public var holderArray = [
        11,
        22,
        nil,
        33,
        44,
        nil
    ] as! [Any?]
    public func valueIterator() -> UTSIterator<Any?> {
        var holderIndex: NSNumber = 0
        var obj = UTSIterator<Any?>(UTSJSONObject([
            "next": {
            () -> UTSIteratorResult<Any?> in
            var done = holderIndex == self.holderArray.length
            return UTSIteratorResult<Any?>(UTSJSONObject([
                "done": done,
                "value": done ? nil : self.holderArray[holderIndex++]
            ]))
            }
        ]))
        return obj
    }
}
public func testIterator() -> Result {
    return describe("Iterator", {
    () -> Void in
    test("for...of", {
    () -> Void in
    var arr = [
        "a",
        "b",
        "c",
        "d"
    ]
    var result1: [String] = []
    for item in resolveUTSValueIterator(arr){
        result1.push(item)
    }
    expect(result1).toEqual([
        "a",
        "b",
        "c",
        "d"
    ])
    var dic = Map<String, Any>()
    dic.set("a", 1)
    dic.set("b", 2)
    dic.set("c", 3)
    var result2: Array<Any> = []
    for item in resolveUTSValueIterator(dic){
        result2.push(item)
    }
    var set = UTSSet()
    set.add("a")
    set.add("b")
    set.add("c")
    var result3: [Any] = []
    for item in resolveUTSValueIterator(set){
        result3.push(item)
    }
    expect(result3).toEqual([
        "a",
        "b",
        "c"
    ])
    var test = TestChild()
    var result4: [Any?] = []
    for item in resolveUTSValueIterator(test){
        result4.push(item)
    }
    expect(result4).toEqual([
        11,
        22,
        nil,
        33,
        44,
        nil
    ])
    var test221 = TestClass()
    var forofRet: Array<Any?> = []
    for item in resolveUTSValueIterator(test221){
        forofRet.push(item)
    }
    expect(forofRet).toEqual([])
    var test222 = TestClass2()
    var forofRet2: Array<Any?> = []
    for item in resolveUTSValueIterator(test222){
        forofRet2.push(item)
    }
    expect(forofRet2).toEqual([
        11,
        22,
        33,
        44
    ])
    var test223 = TestClass3()
    var forofRet3: Array<Any?> = []
    for item in resolveUTSValueIterator(test223){
        forofRet3.push(item)
    }
    expect(forofRet3).toEqual([
        11,
        22,
        nil,
        33,
        44,
        nil
    ])
    })
    })
}
public func testType() -> Result {
    return describe("Type", {
    () -> Void in
    test("Object literal to type instance", {
    () -> Void in
    class Person : UTSObject, IUTSSourceMap {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("Person", "uni_modules/uts-tests/utssdk/Type.uts", 5, 18)
        }
        var age: NSNumber!
        public subscript(_ key: String) -> Any? {
            get {
                return utsSubscriptGetValue(key)
            }
            set {
                switch(key){
                    case "age":
                        self.age = try! utsSubscriptCheckValue(newValue)
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.age = obj["age"] as! NSNumber
        }
    }
    var a = Person(UTSJSONObject([
        "age": 1 as NSNumber
    ]))
    var b = Person(UTSJSONObject([
        "age": 2 as NSNumber
    ]))
    expect(UTSiOS.instanceof(a, Person.self)).toEqual(true)
    expect(UTSiOS.instanceof(b, Person.self)).toEqual(true)
    })
    test("Type with any[]", {
    () -> Void in
    class Person : UTSObject, IUTSSourceMap {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("Person", "uni_modules/uts-tests/utssdk/Type.uts", 18, 18)
        }
        var age: NSNumber!
        var friends: [Any]!
        public subscript(_ key: String) -> Any? {
            get {
                return utsSubscriptGetValue(key)
            }
            set {
                switch(key){
                    case "age":
                        self.age = try! utsSubscriptCheckValue(newValue)
                    case "friends":
                        self.friends = try! utsSubscriptCheckValue(newValue)
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.age = obj["age"] as! NSNumber
            self.friends = obj["friends"] as! [Any]
        }
    }
    var a = Person(UTSJSONObject([
        "age": 1 as NSNumber,
        "friends": [
            "b"
        ]
    ]))
    var b = Person(UTSJSONObject([
        "age": 2 as NSNumber,
        "friends": [
            "a"
        ]
    ]))
    expect(UTSiOS.instanceof(a, Person.self)).toEqual(true)
    expect(UTSiOS.instanceof(b, Person.self)).toEqual(true)
    })
    test("destructure default value should override null", {
    () -> Void in
    class Options : UTSObject, IUTSSourceMap {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("Options", "uni_modules/uts-tests/utssdk/Type.uts", 34, 18)
        }
        var name: String?
        var age: NSNumber?
        var gender: NSNumber?
        public subscript(_ key: String) -> Any? {
            get {
                return utsSubscriptGetValue(key)
            }
            set {
                switch(key){
                    case "name":
                        self.name = try! utsSubscriptCheckValueIfPresent(newValue)
                    case "age":
                        self.age = try! utsSubscriptCheckValueIfPresent(newValue)
                    case "gender":
                        self.gender = try! utsSubscriptCheckValueIfPresent(newValue)
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.name = obj["name"] as! String?
            self.age = obj["age"] as! NSNumber?
            self.gender = obj["gender"] as! NSNumber?
        }
    }
    var options = Options(UTSJSONObject([
        "name": "Tom"
    ]))
    var _options_name = options.name
    var name = _options_name == nil ? "testName" : _options_name
    var _options_age = options.age
    var age = _options_age == nil ? 20 : _options_age
    var gender = options.gender
    expect(name).toEqual("Tom")
    expect(age).toEqual(20)
    expect(gender).toEqual(nil)
    })
    test("infer element type", {
    () -> Void in
    class Ta : UTSObject, IUTSSourceMap {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("Ta", "uni_modules/uts-tests/utssdk/Type.uts", 48, 18)
        }
        var id: NSNumber!
        public subscript(_ key: String) -> Any? {
            get {
                return utsSubscriptGetValue(key)
            }
            set {
                switch(key){
                    case "id":
                        self.id = try! utsSubscriptCheckValue(newValue)
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.id = obj["id"] as! NSNumber
        }
    }
    class Tb : UTSObject, IUTSSourceMap {
        func __$getOriginalPosition() -> UTSSourceMapPosition? {
            return UTSSourceMapPosition("Tb", "uni_modules/uts-tests/utssdk/Type.uts", 51, 18)
        }
        var group: NSNumber!
        var list: [Ta]!
        public subscript(_ key: String) -> Any? {
            get {
                return utsSubscriptGetValue(key)
            }
            set {
                switch(key){
                    case "group":
                        self.group = try! utsSubscriptCheckValue(newValue)
                    case "list":
                        self.list = try! utsSubscriptCheckValue(newValue)
                    default:
                        break
                }
            }
        }
        public init(_ obj: UTSJSONObject) {
            self.group = obj["group"] as! NSNumber
            self.list = obj["list"] as! [Ta]
        }
    }
    var groups = [] as! [Tb]
    var items = [] as! [Ta]
    groups.push(Tb(UTSJSONObject([
        "group": 1 as NSNumber,
        "list": items
    ])))
    groups.push(Tb(UTSJSONObject([
        "group": 1 as NSNumber,
        "list": []
    ])))
    items.push(Ta(UTSJSONObject([
        "id": 1 as NSNumber
    ])))
    items.push(Ta(UTSJSONObject([
        "id": 1 as NSNumber
    ])))
    expect(UTSiOS.instanceof(groups[0], Tb.self)).toEqual(true)
    expect(UTSiOS.instanceof(groups[1], Tb.self)).toEqual(true)
    })
    })
}
public func testUTSXXX() -> Result {
    return describe("KeyWord", {
    () -> Void in
    test("UTSAndroid_setPrivacyAgree", {
    () -> Void in
    })
    test("UTSAndroid_getKotlinClass", {
    () -> Void in
    })
    })
}
public func runTests() -> UTSJSONObject {
    var ArrayRes = testArray()
    var DateRes = testDate()
    var StringRes = testString()
    var ErrorRes = testError()
    var NumberRes = testNumber()
    var MapRes = testMap()
    var SetRes = testSet()
    var OperatorsRes = testOperators()
    var MathRes = testMath()
    var RegExpRes = testRegExp()
    var KeyWordRes = testKeyWord()
    var ForLoopRes = testForLoop()
    var GlobalRes = testGlobal()
    var JsonRes = testJSON()
    var JSONLargeRes = testJSONLarge()
    var UTSJSONObjectRes = testUTSJSONObject()
    var consoleRes = testConsole()
    var NativeCodeRes = testNativeCode()
    var PromiseRes = testPromise()
    var ArrayBufferRes = testArrayBuffer()
    var IteratorRes = testIterator()
    var TypeRes = testType()
    var testUTSXXXRes = testUTSXXX()
    return UTSJSONObject([
        "Array": ArrayRes,
        "Date": DateRes,
        "String": StringRes,
        "UTSError": ErrorRes,
        "NSNumber": NumberRes,
        "Map": MapRes,
        "UTSSet": SetRes,
        "Operators": OperatorsRes,
        "Math": MathRes,
        "UTSRegExp": RegExpRes,
        "KeyWord": KeyWordRes,
        "ForLoop": ForLoopRes,
        "Global": GlobalRes,
        "console": consoleRes,
        "Json": JsonRes,
        "JSONLarge": JSONLargeRes,
        "UTSJSONObject": UTSJSONObjectRes,
        "Primise": PromiseRes,
        "NativeCode": NativeCodeRes,
        "ArrayBuffer": ArrayBufferRes,
        "Iterator": IteratorRes,
        "Type": TypeRes,
        "UTSXXX": testUTSXXXRes
    ])
}
@objc(UTSSDKModulesUtsTestsResultByJs)
@objcMembers
public class ResultByJs : Result {
}
public func runTestsByJs() -> UTSJSONObject {
    return runTests()
}
@objc(UTSSDKModulesUtsTestsIndexSwift)
@objcMembers
public class UTSSDKModulesUtsTestsIndexSwift : NSObject {
    public static func s_runTestsByJs() -> UTSJSONObject {
        return runTestsByJs()
    }
}
