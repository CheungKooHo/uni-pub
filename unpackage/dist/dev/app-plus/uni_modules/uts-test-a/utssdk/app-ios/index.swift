import DCloudUTSFoundation
public func testa() -> String {
    return "a1"
}
public func testaByJs() -> String {
    return testa()
}
@objc(UTSSDKModulesUtsTestAIndexSwift)
@objcMembers
public class UTSSDKModulesUtsTestAIndexSwift : NSObject {
    public static func s_testaByJs() -> String {
        return testaByJs()
    }
}
