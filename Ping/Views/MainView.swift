import SwiftUI

/// The single screen: an airy layout with one large red hero button.
/// Tap → haptic + scale-down + a transient "Ping sent…" that resets.
struct MainView: View {
    @StateObject private var model = MainViewModel()

    /// Clears the stored email and returns to the login screen.
    var onChangeEmail: () -> Void = {}

    var body: some View {
        ZStack {
            Color(.systemBackground).ignoresSafeArea()

            VStack(spacing: 48) {
                statusLine
                heroButton
            }
            .padding()
        }
        .overlay(alignment: .topTrailing) {
            Button(action: onChangeEmail) {
                Image(systemName: "gearshape")
                    .font(.title3)
            }
            .foregroundStyle(.secondary)
            .padding()
            .accessibilityIdentifier("changeEmailButton")
            .accessibilityLabel("Change email")
        }
        .fontDesign(.rounded)
    }

    private var statusLine: some View {
        Text(model.status == .sending ? "Ping sent…" : "Tap to ping")
            .font(.title3.weight(.medium))
            .foregroundStyle(.secondary)
            .contentTransition(.opacity)
            .animation(.easeInOut(duration: 0.2), value: model.status)
            .accessibilityIdentifier("statusText")
    }

    private var heroButton: some View {
        Button {
            Haptics.impact(.medium)
            model.tap()
        } label: {
            Circle()
                .fill(Color.red.gradient)
                .frame(width: 240, height: 240)
                .shadow(color: .red.opacity(0.35), radius: 24, y: 10)
        }
        .buttonStyle(PressableCircleStyle())
        .accessibilityIdentifier("pingButton")
        .accessibilityLabel("Send ping")
    }
}

/// Springy scale-down while the circle is held.
private struct PressableCircleStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.92 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.6),
                       value: configuration.isPressed)
    }
}

#Preview {
    MainView()
}
