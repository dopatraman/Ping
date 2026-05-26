# Ping

A dead-simple iOS app for sending an instant "ping" to one paired person
(nursery / caregiver use case). One screen, one large red button:

- **Tap** → sends a ping; the recipient gets a notification with an
  **Acknowledge** option, and the sender sees the acknowledgement.
- **Long-press** → a circular menu fans out with typed pings (temperature,
  diaper, milk, sound, light).

Native SwiftUI (iOS 16+) + Firebase (Auth, Firestore, Cloud Messaging) with a
Cloud Function for secure push. Built in thin vertical slices — see
`Plan` notes for the slice breakdown.

## Build & run

This repo uses [XcodeGen](https://github.com/yonsm/XcodeGen) to generate the
Xcode project from `project.yml`.

```sh
# regenerate the project after adding files / editing project.yml
xcodegen generate

# build + test on a simulator (Xcode required)
DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer \
  xcodebuild test -project Ping.xcodeproj -scheme Ping \
  -destination 'platform=iOS Simulator,name=iPhone 16'
```

> If `xcode-select -p` points at the Command Line Tools, prefix Xcode commands
> with `DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer` (or run
> `sudo xcode-select -s /Applications/Xcode.app/Contents/Developer` once).

## Status

- **Slice 1** — hero button + tap feedback (single device, no backend).
