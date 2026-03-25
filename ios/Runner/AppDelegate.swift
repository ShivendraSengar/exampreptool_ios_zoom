import CommonCrypto
import Flutter
import UIKit
import MobileRTC

@main
@objc class AppDelegate: FlutterAppDelegate {
  var zoomChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    
    let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
    zoomChannel = FlutterMethodChannel(
      name: "zoom_meeting", binaryMessenger: controller.binaryMessenger)
    
    zoomChannel?.setMethodCallHandler { [weak self] (call, result) in
      self?.handleMethodCall(call: call, result: result)
    }
    
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func handleMethodCall(call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "initZoom":
      guard let args = call.arguments as? [String: Any],
        let sdkKey = args["sdkKey"] as? String,
        let sdkSecret = args["sdkSecret"] as? String
      else {
        result(FlutterError(code: "INVALID_ARGS", message: "SDK credentials missing", details: nil))
        return
      }

      let context = MobileRTCSDKInitContext()
      context.domain = "https://zoom.us"
      context.enableLog = true
      MobileRTC.shared().initialize(context)

      let jwtToken = generateJWT(clientId: sdkKey, clientSecret: sdkSecret)

      if let auth = MobileRTC.shared().getAuthService() {
        auth.delegate = self
        auth.jwtToken = jwtToken
        auth.sdkAuth()
        result("Authenticating...")
      } else {
        result(FlutterError(code: "AUTH_SERVICE_NULL", message: "Auth service not available", details: nil))
      }

    case "joinMeeting":
      guard let args = call.arguments as? [String: Any],
        let meetingNumber = args["meetingNumber"] as? String,
        let displayName = args["displayName"] as? String
      else {
        result(FlutterError(code: "INVALID_ARGS", message: "Meeting details missing", details: nil))
        return
      }
      let password = args["password"] as? String ?? ""

      let params = MobileRTCMeetingJoinParam()
      params.meetingNumber = meetingNumber
      params.userName = displayName
      params.password = password

      if let service = MobileRTC.shared().getMeetingService() {
        service.delegate = self
        let joinResult = service.joinMeeting(with: params)
        result("Joining status: \(joinResult.rawValue)")
      } else {
        result(FlutterError(code: "NO_SERVICE", message: "Meeting service unavailable", details: nil))
      }

    default:
      result(FlutterMethodNotImplemented)
    }
  }
}

extension AppDelegate: MobileRTCAuthDelegate {
  func onMobileRTCAuthReturn(_ returnValue: MobileRTCAuthError) {
    if returnValue == .success {
      print("✅ Zoom Auth Success")
      DispatchQueue.main.async { [weak self] in
        if let service = MobileRTC.shared().getMeetingService() {
          service.delegate = self
        }
      }
    } else {
      print("❌ Zoom Auth Failed: \(returnValue.rawValue)")
    }
  }

  private func generateJWT(clientId: String, clientSecret: String) -> String {
    let header = ["alg": "HS256", "typ": "JWT"]
    let iat = Int(Date().timeIntervalSince1970)
    let payload = [
      "appKey": clientId,
      "iat": iat,
      "exp": iat + 86400,
      "tokenExp": iat + 86400,
    ] as [String: Any]

    return createJWT(header: header, payload: payload, secret: clientSecret)
  }

  private func createJWT(header: [String: Any], payload: [String: Any], secret: String) -> String {
    func base64urlEncode(_ data: Data) -> String {
      return data.base64EncodedString()
        .replacingOccurrences(of: "+", with: "-")
        .replacingOccurrences(of: "/", with: "_")
        .replacingOccurrences(of: "=", with: "")
    }

    let headerData = try! JSONSerialization.data(withJSONObject: header)
    let payloadData = try! JSONSerialization.data(withJSONObject: payload)

    let headerString = base64urlEncode(headerData)
    let payloadString = base64urlEncode(payloadData)
    let toSign = "\(headerString).\(payloadString)"

    let signature = toSign.data(using: .utf8)!.hmac(key: secret.data(using: .utf8)!)
    let signatureString = base64urlEncode(signature)

    return "\(toSign).\(signatureString)"
  }
}

extension AppDelegate: MobileRTCMeetingServiceDelegate {
  func onMeetingStateChange(_ state: MobileRTCMeetingState) {
    let states: [MobileRTCMeetingState: String] = [
      .idle: "IDLE",
      .connecting: "CONNECTING",
      .inWaitingRoom: "WAITING_ROOM",
      .inMeeting: "IN_MEETING",
      .disconnecting: "DISCONNECTING",
      .ended: "ENDED",
    ]

    let statusMessage = states[state] ?? "UNKNOWN"
    print("📡 Meeting State: \(statusMessage)")

    zoomChannel?.invokeMethod(
      "onMeetingStatus",
      arguments: [
        "status": statusMessage,
        "stateCode": state.rawValue,
      ])
  }

  func onMeetingError(_ error: MobileRTCMeetError, message: String?) {
    print("❌ Meeting Error: \(error.rawValue) - \(message ?? "")")
    zoomChannel?.invokeMethod(
      "onMeetingError",
      arguments: [
        "errorCode": error.rawValue,
        "errorMessage": message ?? "Unknown error",
      ])
  }
}

extension Data {
  func hmac(key: Data) -> Data {
    var hmac = [UInt8](repeating: 0, count: Int(CC_SHA256_DIGEST_LENGTH))
    key.withUnsafeBytes { keyBytes in
      self.withUnsafeBytes { dataBytes in
        CCHmac(
          CCHmacAlgorithm(kCCHmacAlgSHA256), keyBytes.baseAddress, key.count,
          dataBytes.baseAddress, self.count, &hmac)
      }
    }
    return Data(hmac)
  }
}
