import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: windowScene)
        let label = UILabel()
        label.numberOfLines = 0
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 18, weight: .medium)
        label.text = "AutoDrop Keyboard\n\nEnable it in Settings → General → Keyboard → Keyboards → Add New Keyboard.\n\nOpen Yalla Ludo chat and select AutoDrop from the globe key."
        window.rootViewController = UIViewController()
        window.rootViewController?.view.backgroundColor = .systemBackground
        window.rootViewController?.view.addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: window.rootViewController!.view.leadingAnchor, constant: 24),
            label.trailingAnchor.constraint(equalTo: window.rootViewController!.view.trailingAnchor, constant: -24),
            label.centerYAnchor.constraint(equalTo: window.rootViewController!.view.centerYAnchor)
        ])
        self.window = window
        window.makeKeyAndVisible()
    }
}
