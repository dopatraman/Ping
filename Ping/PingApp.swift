import SwiftUI

@main
struct PingApp: App {
    @StateObject private var model: AppViewModel

    init() {
        let session = UserDefaultsSessionStore()

        // UI-test hooks for deterministic launch state.
        let args = ProcessInfo.processInfo.arguments
        if args.contains("-uitest-reset") {
            session.clear()
        }
        if let i = args.firstIndex(of: "-uitest-email"), i + 1 < args.count {
            session.save(args[i + 1])
        }

        _model = StateObject(wrappedValue: AppViewModel(session: session))
    }

    var body: some Scene {
        WindowGroup {
            RootView(model: model)
        }
    }
}
