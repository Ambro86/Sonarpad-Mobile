import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {
  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)
    // A cold launch delivers files here instead of calling openURLContexts.
    for context in connectionOptions.urlContexts where context.url.isFileURL {
      SonarpadSharedMediaPlugin.shared.handleSharedUrl(context.url)
    }
  }

  override func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
    super.scene(scene, openURLContexts: URLContexts)
    for context in URLContexts {
      if SonarpadDropboxAuth.shared.handleRedirect(context.url) { continue }
      if context.url.isFileURL {
        SonarpadSharedMediaPlugin.shared.handleSharedUrl(context.url)
      }
    }
  }
}
