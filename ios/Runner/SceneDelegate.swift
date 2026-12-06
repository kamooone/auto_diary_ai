import Flutter
import UIKit
import receive_sharing_intent

/// 画面(UIScene)の出入りを受け取る
///
/// 共有のプラグイン(receive_sharing_intent 1.8)は、UIScene の仕組みに対応しておらず、
/// 共有の拡張からアプリが開かれたことを自分では受け取れない。そのため、ここでプラグインに渡す。
class SceneDelegate: FlutterSceneDelegate {

  // アプリが起動していないときに、共有から開かれた
  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)

    if let url = connectionOptions.urlContexts.first?.url {
      _ = SwiftReceiveSharingIntentPlugin.instance.application(
        UIApplication.shared,
        didFinishLaunchingWithOptions: [UIApplication.LaunchOptionsKey.url: url]
      )
    }
  }

  // アプリが動いている間に、共有から開かれた
  override func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
    super.scene(scene, openURLContexts: URLContexts)

    for context in URLContexts {
      _ = SwiftReceiveSharingIntentPlugin.instance.application(UIApplication.shared, open: context.url)
    }
  }
}
