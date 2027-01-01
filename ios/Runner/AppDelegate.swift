import AppTrackingTransparency
import CoreLocation
import CoreMotion
import DeclaredAgeRange
import FirebaseCore
import FirebaseMessaging
import Flutter
import GoogleMobileAds
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // 広告SDK(13.12.0以降)が、位置情報の許可を使って、おおよその位置情報を集めないようにする
    // (位置情報は端末に保存し、AI日記の材料に選んだときだけAIに送る、という説明と食い違わないため)
    MobileAds.shared.requestConfiguration.coarseLocationCollectionEnabled = false

    // 通知の表示とタップを、このクラス(FlutterAppDelegate)経由で各プラグインに渡す
    // (ローカル通知の flutter_local_notifications と、プッシュ通知の firebase_messaging の両方が使う)
    UNUserNotificationCenter.current().delegate = self

    // プッシュ通知(お問い合わせの返信)のため、Firebaseを起動の最初に準備し、Appleに端末の宛先を求める。
    // Dart側の初期化(Firebase.initializeApp)を待つと、宛先(APNsトークン)の受け渡しが漏れることがあるため。
    // 設定ファイル(GoogleService-Info.plist)は鍵を含むためGitに入れていないので、ないときは何もしない
    // (Dart側の Firebase.initializeApp は、ここで準備したものをそのまま使う)
    if Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist") != nil {
      FirebaseApp.configure()
    }
    application.registerForRemoteNotifications()

    // 完全終了後にOSが位置情報イベントで再起動した場合も含め、記録を再開する
    LocationRecorder.shared.resumeIfEnabled()

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // Appleから端末の宛先(APNsトークン)が届いた。Firebaseに渡してから、プラグインにも渡す
  override func application(
    _ application: UIApplication,
    didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
  ) {
    NSLog("プッシュ通知の宛先(APNsトークン)を受け取りました")
    if FirebaseApp.app() != nil {
      Messaging.messaging().apnsToken = deviceToken
    }
    super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
  }

  override func application(
    _ application: UIApplication,
    didFailToRegisterForRemoteNotificationsWithError error: Error
  ) {
    NSLog("プッシュ通知の宛先を取得できません: \(error.localizedDescription)")
    super.application(application, didFailToRegisterForRemoteNotificationsWithError: error)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    LocationRecorder.shared.registerChannel(
      messenger: engineBridge.applicationRegistrar.messenger()
    )

    ActivityRecorder.shared.registerChannel(
      messenger: engineBridge.applicationRegistrar.messenger()
    )

    TrackingAuthorization.shared.registerChannel(
      messenger: engineBridge.applicationRegistrar.messenger()
    )

    AgeSignal.shared.registerChannel(
      messenger: engineBridge.applicationRegistrar.messenger()
    )
  }
}

/// 年齢の区分(カリフォルニア州 AB 1043 などへの対応。仕様は docs/age_signal.md)
///
/// AppleのDeclared Age Range APIで、年齢の範囲を受け取り、両端を含む年齢にして返す
/// (`{"lower": 整数, "upper": 整数かnull}`)。
/// - 法律で必要な地域・アカウント(isEligibleForAgeFeatures が true)のときだけ、範囲を求める。
///   それ以外(日本など)では、確認の画面を出さないよう、何も求めずに nil を返す
/// - 共有を断られた・使えないiOS(26.2より前)・失敗のときも、エラーにせず nil を返す
/// - 区分は、返すだけ。ログにも残さず、保存しない
final class AgeSignal {
  static let shared = AgeSignal()

  private static let channelName = "auto_diary_ai/age_signal"

  /// アプリが区切りにする年齢(13歳未満・13〜15歳・16〜17歳・18歳以上)
  private static let ageGates = [13, 16, 18]

  private var channel: FlutterMethodChannel?

  private init() {}

  func registerChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: AgeSignal.channelName,
      binaryMessenger: messenger
    )

    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "get":
        AgeSignal.get(result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    self.channel = channel
  }

  private static func get(result: @escaping FlutterResult) {
    // 対象かを調べる isEligibleForAgeFeatures は、iOS 26.2 から
    guard #available(iOS 26.2, *) else {
      result(nil)
      return
    }

    Task { @MainActor in
      result(await AgeSignal.requestRange())
    }
  }

  @available(iOS 26.2, *)
  @MainActor
  private static func requestRange() async -> [String: Any]? {
    do {
      guard try await AgeRangeService.shared.isEligibleForAgeFeatures else {
        return nil
      }
      guard let viewController = AgeSignal.topViewController() else {
        return nil
      }

      let response = try await AgeRangeService.shared.requestAgeRange(
        ageGates: ageGates[0], ageGates[1], ageGates[2],
        in: viewController
      )

      guard case let .sharing(range) = response else {
        return nil
      }
      return AgeSignal.inclusiveRange(lower: range.lowerBound, upper: range.upperBound)
    } catch {
      NSLog("年齢の区分を受け取れません")
      return nil
    }
  }

  /// Appleの範囲を、両端を含む年齢にする
  ///
  /// - lowerBound: 超えている区切りの年齢(含む)。nil は、いちばん低い区切り(13)より下 → 0
  /// - upperBound: nil は上限なし。値は「超えていない区切りの年齢」(含まない)と説明されているが、
  ///   公式のサンプルには、含むとも読めるもの(upperBound < 18 で18歳未満)がある。
  ///   区切りの年齢(13・16・18)と同じ値なら、含まない上限とみなして1を引く。
  ///   それ以外(12・15・17 など)は、含む上限として、そのまま使う。
  ///   どちらの意味で来ても、13歳未満・13〜17歳・18歳以上の判定は変わらない
  static func inclusiveRange(lower: Int?, upper: Int?) -> [String: Any] {
    var upperInclusive: Int? = upper
    if let upper = upper, ageGates.contains(upper) {
      upperInclusive = upper - 1
    }

    return [
      "lower": lower ?? 0,
      "upper": upperInclusive.map { $0 as Any } ?? NSNull(),
    ]
  }

  /// 確認の画面を出すための、いちばん手前の画面
  @MainActor
  private static func topViewController() -> UIViewController? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    let window =
      scenes.flatMap { $0.windows }.first { $0.isKeyWindow }
      ?? scenes.flatMap { $0.windows }.first
    var top = window?.rootViewController
    while let presented = top?.presentedViewController {
      top = presented
    }
    return top
  }
}

/// 広告のためのトラッキングの許可(ATT)を求める
///
/// 許可のダイアログは、アプリが前面で動いている(active)ときにしか表示されない。
/// 通知の許可など、ほかのダイアログが出ている間に求めると、表示されないまま終わるため、
/// activeになるのを待ってから求める。
final class TrackingAuthorization {
  static let shared = TrackingAuthorization()

  private static let channelName = "auto_diary_ai/tracking_authorization"

  private var channel: FlutterMethodChannel?
  private var waiters = [FlutterResult]()
  private var observer: NSObjectProtocol?

  private init() {}

  func registerChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: TrackingAuthorization.channelName,
      binaryMessenger: messenger
    )

    channel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else {
        result(nil)
        return
      }

      switch call.method {
      case "request":
        self.request(result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    self.channel = channel
  }

  /// まだ選ばれていなければダイアログを出し、選ばれた結果を返す
  private func request(result: @escaping FlutterResult) {
    guard ATTrackingManager.trackingAuthorizationStatus == .notDetermined else {
      result(TrackingAuthorization.name(of: ATTrackingManager.trackingAuthorizationStatus))
      return
    }

    waiters.append(result)

    if UIApplication.shared.applicationState == .active {
      ask()
    } else if observer == nil {
      observer = NotificationCenter.default.addObserver(
        forName: UIApplication.didBecomeActiveNotification,
        object: nil,
        queue: .main
      ) { [weak self] _ in
        self?.ask()
      }
    }
  }

  private func ask() {
    if let observer = observer {
      NotificationCenter.default.removeObserver(observer)
      self.observer = nil
    }

    ATTrackingManager.requestTrackingAuthorization { status in
      DispatchQueue.main.async {
        let waiters = self.waiters
        self.waiters.removeAll()
        for waiter in waiters {
          waiter(TrackingAuthorization.name(of: status))
        }
      }
    }
  }

  private static func name(of status: ATTrackingManager.AuthorizationStatus) -> String {
    switch status {
    case .authorized: return "authorized"
    case .denied: return "denied"
    case .restricted: return "restricted"
    case .notDetermined: return "notDetermined"
    @unknown default: return "unknown"
    }
  }
}

/// 位置情報をネイティブ側で記録する
///
/// 4つの仕組みを組み合わせる
/// - 通常の位置更新: アプリが動いている間(バックグラウンド含む)の細かい経路を記録する
/// - 重要な位置変更通知: 完全終了後、およそ500m以上の移動でOSがアプリを再起動する
/// - ジオフェンス: 現在地の周囲に円を置き、完全終了後にそこから出るとOSがアプリを再起動する
/// - 滞在検知(CLVisit): 滞在の到着・出発時刻を、終了中の分も含めて後から受け取る
///
/// OSによる再起動の時点ではFlutter(Dart)が動いているとは限らないため、
/// 取得した位置はいったんファイルに溜めておき、Dart側が取り出してIsarへ保存する。
final class LocationRecorder: NSObject, CLLocationManagerDelegate {
  static let shared = LocationRecorder()

  private static let channelName = "auto_diary_ai/location_recorder"
  private static let enabledKey = "location_recording_enabled"
  private static let lastVisitArrivalKey = "location_recording_last_visit_arrival"
  private static let distanceFilterMeters: CLLocationDistance = 10

  // 基地局ベースなどの粗い位置は経路を乱すため保存しない
  private static let maxAccuracyMeters: CLLocationAccuracy = 200

  // 現在地を追従するジオフェンス
  private static let regionIdentifier = "auto_diary_ai.current_area"
  private static let regionRadiusMeters: CLLocationDistance = 100
  private static let regionRecenterMeters: CLLocationDistance = 50

  private let manager = CLLocationManager()
  private var channel: FlutterMethodChannel?
  private var lastSavedLine: String?
  private var regionCenter: CLLocation?

  private lazy var directory: URL = {
    let base = FileManager.default.urls(
      for: .applicationSupportDirectory,
      in: .userDomainMask
    )[0]
    let directory = base.appendingPathComponent("location_recorder", isDirectory: true)
    try? FileManager.default.createDirectory(
      at: directory,
      withIntermediateDirectories: true
    )
    return directory
  }()

  // まだDart側に渡していない位置情報
  private var pendingURL: URL { directory.appendingPathComponent("pending.csv") }

  // Dart側に渡したが、Isarへの保存完了がまだ通知されていない位置情報
  private var drainingURL: URL { directory.appendingPathComponent("draining.csv") }

  private var isEnabled: Bool {
    UserDefaults.standard.bool(forKey: LocationRecorder.enabledKey)
  }

  private var authorizationStatus: CLAuthorizationStatus {
    if #available(iOS 14.0, *) {
      return manager.authorizationStatus
    }
    return CLLocationManager.authorizationStatus()
  }

  private override init() {
    super.init()
    manager.delegate = self
  }

  func registerChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: LocationRecorder.channelName,
      binaryMessenger: messenger
    )

    channel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else {
        result(nil)
        return
      }

      switch call.method {
      case "start":
        self.start()
        result(nil)
      case "drain":
        result(self.drain())
      case "confirmDrain":
        try? FileManager.default.removeItem(at: self.drainingURL)
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    self.channel = channel
  }

  /// 記録を開始する(Dart側で位置情報が許可された後に呼ばれる)
  func start() {
    UserDefaults.standard.set(true, forKey: LocationRecorder.enabledKey)

    // 完全終了後の再起動には「常に許可」が必要なため、「使用中のみ」から切り替えを求める
    if authorizationStatus == .authorizedWhenInUse {
      manager.requestAlwaysAuthorization()
    }

    startServices()
  }

  func resumeIfEnabled() {
    if isEnabled {
      startServices()
    }
  }

  private func startServices() {
    let status = authorizationStatus
    guard status == .authorizedAlways || status == .authorizedWhenInUse else {
      return
    }

    manager.desiredAccuracy = kCLLocationAccuracyBest
    manager.distanceFilter = LocationRecorder.distanceFilterMeters
    manager.pausesLocationUpdatesAutomatically = false
    manager.allowsBackgroundLocationUpdates = true
    manager.showsBackgroundLocationIndicator = true

    // 完全終了後もOSがアプリを再起動して通知してくれる
    manager.startMonitoringSignificantLocationChanges()

    // 滞在の到着・出発を受け取る(完全終了後もOSがアプリを再起動して通知してくれる)
    manager.startMonitoringVisits()

    // アプリが動いている間(バックグラウンド含む)は通常の精度で記録する
    manager.startUpdatingLocation()
  }

  /// 現在地を中心にジオフェンスを置き直す
  /// 完全終了後にこの円から出ると、OSがアプリを再起動して記録を再開できる
  private func updateRegion(around location: CLLocation) {
    guard CLLocationManager.isMonitoringAvailable(for: CLCircularRegion.self) else {
      return
    }

    // 中心からあまり動いていない間は登録し直さない
    if let center = currentRegionCenter(),
      location.distance(from: center) < LocationRecorder.regionRecenterMeters
    {
      return
    }

    let region = CLCircularRegion(
      center: location.coordinate,
      radius: min(LocationRecorder.regionRadiusMeters, manager.maximumRegionMonitoringDistance),
      identifier: LocationRecorder.regionIdentifier
    )
    region.notifyOnEntry = false
    region.notifyOnExit = true

    // 同じidentifierで登録すると前の円は置き換わるため、監視数は常に1つ
    manager.startMonitoring(for: region)
    regionCenter = location
  }

  private func currentRegionCenter() -> CLLocation? {
    if let regionCenter = regionCenter {
      return regionCenter
    }

    // 再起動直後は、前回登録した円がOS側に残っている
    for region in manager.monitoredRegions {
      if region.identifier == LocationRecorder.regionIdentifier,
        let circular = region as? CLCircularRegion
      {
        return CLLocation(
          latitude: circular.center.latitude,
          longitude: circular.center.longitude
        )
      }
    }

    return nil
  }

  private func line(for coordinate: CLLocationCoordinate2D, at date: Date) -> String {
    let milliseconds = Int64(date.timeIntervalSince1970 * 1000)
    return "\(coordinate.latitude),\(coordinate.longitude),\(milliseconds)"
  }

  private func isAccurate(_ accuracy: CLLocationAccuracy) -> Bool {
    return accuracy >= 0 && accuracy <= LocationRecorder.maxAccuracyMeters
  }

  // MARK: - CLLocationManagerDelegate

  func locationManager(
    _ manager: CLLocationManager,
    didUpdateLocations locations: [CLLocation]
  ) {
    var text = ""
    var latest: CLLocation?

    for location in locations where isAccurate(location.horizontalAccuracy) {
      let line = self.line(for: location.coordinate, at: location.timestamp)
      latest = location

      // 重要な位置変更通知と通常の位置更新で同じ位置が届いた場合は1件にする
      if line == lastSavedLine {
        continue
      }

      lastSavedLine = line
      text += line + "\n"
    }

    if !text.isEmpty {
      append(text, to: pendingURL)
    }

    if let latest = latest {
      updateRegion(around: latest)
    }
  }

  func locationManager(_ manager: CLLocationManager, didExitRegion region: CLRegion) {
    // 完全終了後にここへ来た場合、起動処理ですでに記録は再開している。
    // 次に届く位置で、ジオフェンスは新しい現在地へ置き直される
    resumeIfEnabled()
  }

  func locationManager(_ manager: CLLocationManager, didVisit visit: CLVisit) {
    guard isAccurate(visit.horizontalAccuracy) else {
      return
    }

    var text = ""

    // 滞在は「到着時」と「出発時」の2回通知されるため、到着は1回だけ保存する
    if visit.arrivalDate != Date.distantPast {
      let arrival = visit.arrivalDate.timeIntervalSince1970
      let defaults = UserDefaults.standard

      if defaults.double(forKey: LocationRecorder.lastVisitArrivalKey) != arrival {
        defaults.set(arrival, forKey: LocationRecorder.lastVisitArrivalKey)
        text += line(for: visit.coordinate, at: visit.arrivalDate) + "\n"
      }
    }

    if visit.departureDate != Date.distantFuture {
      text += line(for: visit.coordinate, at: visit.departureDate) + "\n"
    }

    if !text.isEmpty {
      append(text, to: pendingURL)
    }
  }

  func locationManager(
    _ manager: CLLocationManager,
    monitoringDidFailFor region: CLRegion?,
    withError error: Error
  ) {
    NSLog("LocationRecorder: \(error.localizedDescription)")
  }

  func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
    resumeIfEnabled()
  }

  // iOS13以前
  func locationManager(
    _ manager: CLLocationManager,
    didChangeAuthorization status: CLAuthorizationStatus
  ) {
    resumeIfEnabled()
  }

  func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
    NSLog("LocationRecorder: \(error.localizedDescription)")
  }

  // MARK: - 保存

  private func append(_ text: String, to url: URL) {
    guard let data = text.data(using: .utf8) else {
      return
    }

    if let handle = try? FileHandle(forWritingTo: url) {
      if #available(iOS 13.4, *) {
        defer { try? handle.close() }
        _ = try? handle.seekToEnd()
        try? handle.write(contentsOf: data)
      } else {
        handle.seekToEndOfFile()
        handle.write(data)
        handle.closeFile()
      }
    } else {
      try? data.write(to: url, options: .atomic)
    }
  }

  /// 溜まっている位置情報をDart側へ渡す
  /// Dart側の保存完了(confirmDrain)まではファイルを残し、途中で失敗しても失われないようにする
  private func drain() -> [[String: Any]] {
    let fileManager = FileManager.default

    if fileManager.fileExists(atPath: pendingURL.path) {
      if fileManager.fileExists(atPath: drainingURL.path) {
        if let text = try? String(contentsOf: pendingURL, encoding: .utf8) {
          append(text, to: drainingURL)
          try? fileManager.removeItem(at: pendingURL)
        }
      } else {
        try? fileManager.moveItem(at: pendingURL, to: drainingURL)
      }
    }

    guard let text = try? String(contentsOf: drainingURL, encoding: .utf8) else {
      return []
    }

    return text.split(separator: "\n").compactMap { line -> [String: Any]? in
      let parts = line.split(separator: ",")

      guard parts.count == 3,
        let latitude = Double(parts[0]),
        let longitude = Double(parts[1]),
        let milliseconds = Int64(parts[2])
      else {
        return nil
      }

      return [
        "latitude": latitude,
        "longitude": longitude,
        "timestamp": milliseconds,
      ]
    }
  }
}

/// 行動認識(徒歩・自転車・乗り物など)の履歴を取得する
///
/// iOSは行動の履歴を端末側に約7日分保持しているため、アプリが動いていなかった
/// 時間帯の分も後から取得できる。Dart側が定期的に取り出してIsarへ保存する。
final class ActivityRecorder {
  static let shared = ActivityRecorder()

  private static let channelName = "auto_diary_ai/activity_recorder"

  // OSが保持している履歴の期間
  private static let historySeconds: TimeInterval = 7 * 24 * 60 * 60

  private let manager = CMMotionActivityManager()
  private var channel: FlutterMethodChannel?

  private init() {}

  func registerChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: ActivityRecorder.channelName,
      binaryMessenger: messenger
    )

    channel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else {
        result(nil)
        return
      }

      switch call.method {
      case "start":
        // iOSは履歴を後から取得するため、記録の開始処理は不要
        result(CMMotionActivityManager.isActivityAvailable())
      case "status":
        result(ActivityRecorder.statusName())
      case "request":
        self.request(result: result)
      case "fetchNew":
        let arguments = call.arguments as? [String: Any]
        let since = (arguments?["since"] as? NSNumber)?.int64Value
        self.fetch(sinceMilliseconds: since, result: result)
      case "confirm":
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    self.channel = channel
  }

  /// 許可の状態(authorized / denied / restricted / notDetermined / unavailable)
  static func statusName() -> String {
    guard CMMotionActivityManager.isActivityAvailable() else {
      return "unavailable"
    }

    switch CMMotionActivityManager.authorizationStatus() {
    case .authorized: return "authorized"
    case .denied: return "denied"
    case .restricted: return "restricted"
    case .notDetermined: return "notDetermined"
    @unknown default: return "unknown"
    }
  }

  /// まだ尋ねていなければ、許可を求め、答えたあとの状態を返す
  ///
  /// iOSには許可だけを求める方法がないため、履歴を問い合わせて、OSにダイアログを出させる
  /// (答えるまで、結果は返らない)
  private func request(result: @escaping FlutterResult) {
    guard CMMotionActivityManager.isActivityAvailable(),
      CMMotionActivityManager.authorizationStatus() == .notDetermined
    else {
      result(ActivityRecorder.statusName())
      return
    }

    let now = Date()
    manager.queryActivityStarting(from: now.addingTimeInterval(-60), to: now, to: .main) { _, _ in
      result(ActivityRecorder.statusName())
    }
  }

  /// [sinceMilliseconds]以降の行動の変化を取得する
  ///
  /// 許可されていないときは、何も取得しない(問い合わせると、OSがその場で許可のダイアログを出すため。
  /// ダイアログは、マップ画面で説明をしたあとに、request で出す)
  private func fetch(sinceMilliseconds: Int64?, result: @escaping FlutterResult) {
    guard CMMotionActivityManager.isActivityAvailable(),
      CMMotionActivityManager.authorizationStatus() == .authorized
    else {
      result([[String: Any]]())
      return
    }

    let now = Date()
    var from = now.addingTimeInterval(-ActivityRecorder.historySeconds)

    if let sinceMilliseconds = sinceMilliseconds {
      let since = Date(timeIntervalSince1970: Double(sinceMilliseconds) / 1000)
      if since > from {
        from = since
      }
    }

    manager.queryActivityStarting(from: from, to: now, to: .main) { activities, _ in
      var records = [[String: Any]]()
      var lastType: String?

      for activity in activities ?? [] where activity.confidence != .low {
        // 同じ行動が続いている間は、最初の1件だけを記録する
        guard let type = ActivityRecorder.type(of: activity), type != lastType else {
          continue
        }

        lastType = type
        records.append([
          "type": type,
          "timestamp": Int64(activity.startDate.timeIntervalSince1970 * 1000),
        ])
      }

      result(records)
    }
  }

  private static func type(of activity: CMMotionActivity) -> String? {
    if activity.automotive { return "automotive" }
    if activity.cycling { return "cycling" }
    if activity.running { return "running" }
    if activity.walking { return "walking" }
    if activity.stationary { return "stationary" }
    return nil
  }
}
