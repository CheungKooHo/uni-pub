import CoreLocation
import DCloudUTSFoundation
import Foundation
import TencentLBS
@objc(UTSSDKModulesUtsTencentgeolocationLocationOptions)
@objcMembers
public class LocationOptions : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("LocationOptions", "uni_modules/uts-tencentgeolocation/utssdk/interface.uts", 4, 13)
    }
    public var geocode: Bool = false
    public var success: ((_ response: LocationResponse) -> Void)!
    public var fail: ((_ msg: String) -> Void)!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "geocode":
                    self.geocode = try! utsSubscriptCheckValue(newValue)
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
        self.geocode = obj["geocode"] as! Bool
        self.success = obj["success"] as! ((_ response: LocationResponse) -> Void)
        self.fail = obj["fail"] as! ((_ msg: String) -> Void)
    }
}
@objc(UTSSDKModulesUtsTencentgeolocationLocationResponse)
@objcMembers
public class LocationResponse : NSObject, UTSObject, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("LocationResponse", "uni_modules/uts-tencentgeolocation/utssdk/interface.uts", 12, 13)
    }
    public var name: String!
    public var address: String!
    public var latitude: NSNumber!
    public var longitude: NSNumber!
    public subscript(_ key: String) -> Any? {
        get {
            return utsSubscriptGetValue(key)
        }
        set {
            switch(key){
                case "name":
                    self.name = try! utsSubscriptCheckValue(newValue)
                case "address":
                    self.address = try! utsSubscriptCheckValue(newValue)
                case "latitude":
                    self.latitude = try! utsSubscriptCheckValue(newValue)
                case "longitude":
                    self.longitude = try! utsSubscriptCheckValue(newValue)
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
        self.address = obj["address"] as! String
        self.latitude = obj["latitude"] as! NSNumber
        self.longitude = obj["longitude"] as! NSNumber
    }
}
public func checkHasIntegration() -> Bool {
    return true
}
@objc(UTSSDKModulesUtsTencentgeolocationLBSLocation)
@objcMembers
public class LBSLocation : NSObject, TencentLBSLocationManagerDelegate, IUTSSourceMap {
    public func __$getOriginalPosition() -> UTSSourceMapPosition? {
        return UTSSourceMapPosition("LBSLocation", "uni_modules/uts-tencentgeolocation/utssdk/app-ios/index.uts", 15, 7)
    }
    public var locationManager: TencentLBSLocationManager!
    public var locationOptions: LocationOptions?
    public func configLocationManager() -> Bool {
        if (self.locationManager == nil) {
            var apiKey = Bundle.main.infoDictionary?["TencentLBSAPIKey"]
            if (apiKey == nil) {
                console.log("apiKey 未配置", " at uni_modules/uts-tencentgeolocation/utssdk/app-ios/index.uts:34")
                return false
            }
            TencentLBSLocationManager.setUserAgreePrivacy(true)
            self.locationManager = TencentLBSLocationManager()
            self.locationManager.apiKey = apiKey! as! String
            self.locationManager.delegate = self
        }
        return true
    }
    public func requestPremission() {
        if (self.configLocationManager()) {
            var status = CLLocationManager.authorizationStatus()
            if (status == CLAuthorizationStatus.notDetermined) {
                self.locationManager.requestWhenInUseAuthorization()
            }
        }
    }
    public func getLocation(_ locationOptions: LocationOptions) -> Bool {
        if (!self.configLocationManager()) {
            return false
        }
        var requestLevel = TencentLBSRequestLevel.geo
        if (locationOptions.geocode) {
            requestLevel = TencentLBSRequestLevel.name
        }
        self.locationManager.requestLocation(with: requestLevel, locationTimeout: 10, completionBlock: {
        (location: TencentLBSLocation?, err: Error?) -> Void in
        if (location != nil) {
            var name = ""
            var address = ""
            if (location!.name != nil) {
                name = location!.name!
            }
            if (location!.address != nil) {
                address = location!.address!
            }
            var response = LocationResponse(UTSJSONObject([
                "name": name,
                "address": address,
                "latitude": NSNumber(location!.location.coordinate.latitude),
                "longitude": NSNumber(location!.location.coordinate.longitude)
            ]))
            locationOptions.success(response)
        } else {
            locationOptions.fail(err!.localizedDescription)
        }
        })
        return true
    }
    public func watchPosition(_ locationOptions: LocationOptions) {
        if (!self.configLocationManager()) {
            return
        }
        if (locationOptions.geocode) {
            self.locationManager.requestLevel = TencentLBSRequestLevel.name
        } else {
            self.locationManager.requestLevel = TencentLBSRequestLevel.geo
        }
        self.locationOptions = locationOptions
        self.locationManager.startUpdatingLocation()
    }
    public func clearWatch() {
        if (!self.configLocationManager()) {
            return
        }
        self.locationManager.stopUpdatingLocation()
    }
    public func tencentLBSLocationManager(_ manager: TencentLBSLocationManager, didFailWithError error: Error) {
        self.locationOptions?.fail(error.localizedDescription)
    }
    public func tencentLBSLocationManager(_ manager: TencentLBSLocationManager, didUpdate location: TencentLBSLocation) {
        var name = ""
        var address = ""
        if (location.name != nil) {
            name = location.name!
        }
        if (location.address != nil) {
            address = location.address!
        }
        var response = LocationResponse(UTSJSONObject([
            "name": name,
            "address": address,
            "latitude": NSNumber(location.location.coordinate.latitude),
            "longitude": NSNumber(location.location.coordinate.longitude)
        ]))
        self.locationOptions?.success(response)
    }
}
public var LBSLocationTool: LBSLocation = LBSLocation()
public func requestPremission() {
    LBSLocationTool.requestPremission()
}
public func getLocation(_ locationOptions: LocationOptions) -> Bool {
    return LBSLocationTool.getLocation(locationOptions)
}
public func watchPosition(_ locationOptions: LocationOptions) {
    LBSLocationTool.watchPosition(locationOptions)
}
public func clearWatch() {
    LBSLocationTool.clearWatch()
}
@objc(UTSSDKModulesUtsTencentgeolocationLocationOptionsJSONObject)
@objcMembers
public class LocationOptionsJSONObject : NSObject {
    public var geocode: Bool = false
    public var success: UTSCallback!
    public var fail: UTSCallback!
}
public func checkHasIntegrationByJs() -> Bool {
    return checkHasIntegration()
}
public func requestPremissionByJs() {
    return requestPremission()
}
public func getLocationByJs(_ locationOptions: LocationOptionsJSONObject) -> Bool {
    return getLocation(LocationOptions(UTSJSONObject([
        "geocode": locationOptions.geocode,
        "success": {
        (response: LocationResponse) -> Void in
        locationOptions.success(response)
        },
        "fail": {
        (msg: String) -> Void in
        locationOptions.fail(msg)
        }
    ])))
}
public func watchPositionByJs(_ locationOptions: LocationOptionsJSONObject) {
    return watchPosition(LocationOptions(UTSJSONObject([
        "geocode": locationOptions.geocode,
        "success": {
        (response: LocationResponse) -> Void in
        locationOptions.success(response)
        },
        "fail": {
        (msg: String) -> Void in
        locationOptions.fail(msg)
        }
    ])))
}
public func clearWatchByJs() {
    return clearWatch()
}
@objc(UTSSDKModulesUtsTencentgeolocationIndexSwift)
@objcMembers
public class UTSSDKModulesUtsTencentgeolocationIndexSwift : NSObject {
    public static func s_checkHasIntegrationByJs() -> Bool {
        return checkHasIntegrationByJs()
    }
    public static func s_requestPremissionByJs() {
        return requestPremissionByJs()
    }
    public static func s_getLocationByJs(_ locationOptions: LocationOptionsJSONObject) -> Bool {
        return getLocationByJs(locationOptions)
    }
    public static func s_watchPositionByJs(_ locationOptions: LocationOptionsJSONObject) {
        return watchPositionByJs(locationOptions)
    }
    public static func s_clearWatchByJs() {
        return clearWatchByJs()
    }
}
