import SwiftUI

/// Top-level gate: shows the email-entry screen until an email is stored, then
/// the main button screen. Driven by `AppViewModel.route`.
struct RootView: View {
    @ObservedObject var model: AppViewModel

    var body: some View {
        ZStack {
            switch model.route {
            case .login:
                EmailLoginView(onSubmit: { model.logIn(rawEmail: $0) })
                    .transition(.opacity)
            case .main:
                MainView(onChangeEmail: model.signOut)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.25), value: model.route)
    }
}
