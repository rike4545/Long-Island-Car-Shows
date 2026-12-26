import FirebaseCore
import Foundation

/// Starts Firebase (Google Analytics for Firebase) at launch.
///
/// Firebase needs this app's GoogleService-Info.plist, downloaded from the
/// Firebase console for bundle ID `Me.LongIslandCarShow`. The file is kept out
/// of git (see .gitignore) because this repository is public, so a build
/// without it, such as a fresh clone or CI, leaves Firebase off rather than
/// crashing at launch the way an unguarded `FirebaseApp.configure()` would.
enum FirebaseBootstrap {
    static func configureIfAvailable() {
        guard FirebaseApp.app() == nil else { return }
        guard Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist") != nil else {
            #if DEBUG
            print("Firebase is off: add GoogleService-Info.plist for \(Bundle.main.bundleIdentifier ?? "this app").")
            #endif
            return
        }
        FirebaseApp.configure()
    }
}
