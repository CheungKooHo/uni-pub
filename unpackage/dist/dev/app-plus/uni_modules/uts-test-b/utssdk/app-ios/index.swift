import DCloudUTSFoundation
import unimoduleUtsTestA
public func testb() {
    var res = testa()
    if (res == "a1") {
        console.log("uts-test-a pulgin testa function be called", " at uni_modules/uts-test-b/utssdk/index.uts:6")
    }
    console.log("uts-test-b plugin testb function be called", " at uni_modules/uts-test-b/utssdk/index.uts:8")
}
public func testbByJs() {
    return testb()
}
@objc(UTSSDKModulesUtsTestBIndexSwift)
@objcMembers
public class UTSSDKModulesUtsTestBIndexSwift : NSObject {
    public static func s_testbByJs() {
        return testbByJs()
    }
}
