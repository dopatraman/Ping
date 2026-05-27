import SwiftUI

/// First-launch email entry. `onSubmit` returns false for an invalid address,
/// which surfaces an inline error.
struct EmailLoginView: View {
    let onSubmit: (String) -> Bool

    @State private var email = ""
    @State private var showError = false

    var body: some View {
        ZStack {
            Color(.systemBackground).ignoresSafeArea()

            VStack(spacing: 24) {
                Circle()
                    .fill(Color.red.gradient)
                    .frame(width: 64, height: 64)
                    .shadow(color: .red.opacity(0.35), radius: 12, y: 6)

                VStack(spacing: 4) {
                    Text("Ping").font(.largeTitle.weight(.bold))
                    Text("one tap · one person")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Your email")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                    TextField("you@example.com", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                        .autocorrectionDisabled()
                        .submitLabel(.go)
                        .onSubmit(submit)
                        .accessibilityIdentifier("emailField")
                    if showError {
                        Text("Enter a valid email address")
                            .font(.footnote)
                            .foregroundStyle(.red)
                    }
                }

                Button(action: submit) {
                    Text("Continue").frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                .controlSize(.large)
                .accessibilityIdentifier("continueButton")

                Text("· asked only once on this device ·")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .padding(.top, 8)
            }
            .padding(.horizontal, 32)
        }
        .fontDesign(.rounded)
    }

    private func submit() {
        showError = !onSubmit(email)
    }
}

#Preview {
    EmailLoginView(onSubmit: { _ in true })
}
