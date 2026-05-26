import Foundation

/// Drives the single main screen. In Slice 1 this is purely local: a tap moves
/// to `.sending` (showing a transient "Ping sent…") and then auto-resets to
/// `.idle`. Later slices grow this into the Firebase-backed `PingService`.
@MainActor
final class MainViewModel: ObservableObject {
    enum Status: Equatable {
        case idle
        case sending
    }

    @Published private(set) var status: Status = .idle

    private let resetDelay: Duration

    init(resetDelay: Duration = .seconds(1.2)) {
        self.resetDelay = resetDelay
    }

    /// A tap fires a (local, for now) ping: show the transient "sending" state,
    /// then auto-reset to idle. Ignored if a send is already in flight.
    func tap() {
        guard status == .idle else { return }
        status = .sending
        Task { [resetDelay] in
            try? await Task.sleep(for: resetDelay)
            status = .idle
        }
    }
}
