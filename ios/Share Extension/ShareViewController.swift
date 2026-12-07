import UIKit
import UniformTypeIdentifiers

/// Xなどのアプリの「共有」から、このアプリに投稿を送る(共有の拡張)
///
/// 受け取ったURL(なければ文章)を、アプリと共有する場所(App Group)に保存して、アプリを開く。
/// 保存の場所と形式は、アプリ側のプラグイン(receive_sharing_intent 1.8)と同じにしている。
/// アプリ側は、SceneDelegate でプラグインに渡し、プラグインがDartに渡す。
///
/// プラグインの共有の画面(RSIShareViewController)は、拡張で使えない機能に依存しているため使わない。
class ShareViewController: UIViewController {

  // プラグインと同じ値(SwiftReceiveSharingIntentPlugin.swift)
  private static let schemePrefix = "ShareMedia"
  private static let userDefaultsKey = "ShareKey"
  private static let userDefaultsMessageKey = "ShareMessageKey"
  private static let appGroupIdKey = "AppGroupId"

  private var handled = false

  override func viewDidAppear(_ animated: Bool) {
    super.viewDidAppear(animated)

    // 画面が出るたびに呼ばれるため、1回だけ処理する
    guard !handled else { return }
    handled = true

    loadSharedText { [weak self] text in
      DispatchQueue.main.async {
        guard let self = self else { return }

        if let text = text {
          self.save(text: text.value, isURL: text.isURL)
          self.openHostApp()
        }
        self.extensionContext?.completeRequest(returningItems: [], completionHandler: nil)
      }
    }
  }

  /// 共有された内容から、URLを優先して取り出す(Xの投稿の共有は、URLで届く)
  private func loadSharedText(completion: @escaping ((value: String, isURL: Bool)?) -> Void) {
    let providers = (extensionContext?.inputItems as? [NSExtensionItem] ?? [])
      .flatMap { $0.attachments ?? [] }

    if let provider = providers.first(where: {
      $0.hasItemConformingToTypeIdentifier(UTType.url.identifier)
    }) {
      provider.loadItem(forTypeIdentifier: UTType.url.identifier) { data, _ in
        if let url = data as? URL {
          completion((url.absoluteString, true))
        } else {
          completion(nil)
        }
      }
      return
    }

    if let provider = providers.first(where: {
      $0.hasItemConformingToTypeIdentifier(UTType.text.identifier)
    }) {
      provider.loadItem(forTypeIdentifier: UTType.text.identifier) { data, _ in
        if let text = data as? String {
          completion((text, false))
        } else {
          completion(nil)
        }
      }
      return
    }

    completion(nil)
  }

  /// 拡張のバンドルID(<アプリのID>.ShareExtension)から、アプリのIDを求める
  private var hostAppBundleIdentifier: String {
    let identifier = Bundle.main.bundleIdentifier ?? ""
    guard let index = identifier.lastIndex(of: ".") else { return identifier }
    return String(identifier[..<index])
  }

  private func save(text: String, isURL: Bool) {
    let appGroupId = Bundle.main.object(forInfoDictionaryKey: Self.appGroupIdKey) as? String
      ?? "group.\(hostAppBundleIdentifier)"

    // プラグインの SharedMediaFile と同じ形(path, mimeType, type)
    var item: [String: Any] = ["path": text, "type": isURL ? "url" : "text"]
    if !isURL {
      item["mimeType"] = "text/plain"
    }

    guard let data = try? JSONSerialization.data(withJSONObject: [item]) else { return }

    let defaults = UserDefaults(suiteName: appGroupId)
    defaults?.set(data, forKey: Self.userDefaultsKey)
    defaults?.removeObject(forKey: Self.userDefaultsMessageKey)
    defaults?.synchronize()
  }

  /// アプリを開く
  ///
  /// 拡張からは UIApplication.shared を使えないため、画面のつながり(responder)から
  /// UIApplication を探し、openURL:options:completionHandler: を呼ぶ(iOS 18以降も動く方法)
  private func openHostApp() {
    guard let url = URL(string: "\(Self.schemePrefix)-\(hostAppBundleIdentifier):share") else {
      return
    }

    typealias OpenURL = @convention(c) (
      AnyObject, Selector, NSURL, NSDictionary, (@convention(block) (Bool) -> Void)?
    ) -> Void
    let selector = NSSelectorFromString("openURL:options:completionHandler:")

    var responder: UIResponder? = self
    while let current = responder {
      if current is UIApplication, current.responds(to: selector) {
        let open = unsafeBitCast(current.method(for: selector), to: OpenURL.self)
        open(current, selector, url as NSURL, NSDictionary(), nil)
        return
      }
      responder = current.next
    }
  }
}
