# PAC App — Precision Arts Challenge 2026

iOS app for the Precision Arts Challenge dance competition at Sioux City Orpheum, March 6–8, 2026.

## Features

| Feature | Description |
|---------|-------------|
| **Schedule** | Browse all performances by day with time, number, song, and performers |
| **Search** | Filter by dancer name or song title across all days |
| **Now Playing** | See what's currently on stage and what's coming up next |
| **Group Chat** | Real-time group message board powered by CloudKit |
| **Photo Sharing** | Take or pick photos and share them with the group feed |
| **Favorites** | Heart any performance to save it; tap to see your list |
| **Notifications** | Get an alert 15 minutes before each of your favorited acts |

## Requirements

- Xcode 15.2+
- iOS 17.0+
- [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`)
- Apple Developer account with an active team (for CloudKit)

## Setup

### 1. Install XcodeGen

```bash
brew install xcodegen
```

### 2. Clone the repo

```bash
git clone <repo-url>
cd pac-app
```

### 3. Configure CloudKit (for messages & photos)

1. Open [Apple Developer Portal](https://developer.apple.com) → Certificates, Identifiers & Profiles → Identifiers.
2. Create (or locate) App ID `com.precisionarts.PACApp` and enable **CloudKit**.
3. In [CloudKit Dashboard](https://icloud.developer.apple.com), create a container named `iCloud.com.precisionarts.PACApp`.
4. Under **Schema → Record Types**, create:
   - **Message**: fields `authorName` (String), `text` (String), `timestamp` (Date/Time)
   - **SharedPhoto**: fields `authorName` (String), `caption` (String), `timestamp` (Date/Time), `image` (Asset)
5. Deploy the schema to Production.

> **Tip:** The app degrades gracefully when CloudKit is unavailable — messages and photos work locally without CloudKit configured.

### 4. Generate the Xcode project

```bash
xcodegen generate
```

This creates `PACApp.xcodeproj`. Open it in Xcode:

```bash
open PACApp.xcodeproj
```

### 5. Configure signing

1. Select the `PACApp` target → **Signing & Capabilities**.
2. Set your **Team** and ensure **Bundle Identifier** matches `com.precisionarts.PACApp`.
3. If using CloudKit, add the **CloudKit** capability and select the `iCloud.com.precisionarts.PACApp` container.

### 6. Build & Run

Select your device or simulator and press **⌘R**.

## Architecture

```
PACApp/
├── App/                   App entry point
├── Models/                Data structs (Performance, Message, SharedPhoto)
├── Data/                  Hard-coded schedule data
├── ViewModels/            @Observable view models (MVVM)
│   ├── AppViewModel       Favorites, display name, notifications
│   ├── ScheduleViewModel  Day selection, search filtering
│   ├── MessagesViewModel  Group chat state
│   └── PhotosViewModel    Photo feed state
├── Services/
│   ├── CloudKitService    CloudKit public database (messages + photos)
│   └── NotificationService  UNUserNotificationCenter scheduling
├── Views/
│   ├── Schedule/          Schedule, search, performer detail
│   ├── NowPlaying/        Live "what's on stage" view
│   ├── Messages/          Group chat UI
│   ├── Photos/            Photo grid + camera/library picker
│   ├── Favorites/         Saved performances list
│   └── Shared/            Display name prompt + settings
└── Resources/             Asset catalog
```

- **Language:** Swift 5.9 / SwiftUI
- **Architecture:** MVVM with `@Observable` (iOS 17 Observation framework)
- **Backend:** CloudKit public database (no auth required)
- **Local storage:** `UserDefaults` for favorites and display name
- **Notifications:** `UNUserNotificationCenter` calendar triggers

## Timezone Note

All schedule times are in **Central Time (America/Chicago)**. The app sets the correct timezone when parsing dates, so times display correctly regardless of the user's device timezone.

## Notes

- The schedule data is embedded in the app and reflects the official PAC 2026 performance schedule.
- CloudKit's **public database** is used so all attendees share the same messages and photos without requiring sign-in.
- Notification alerts fire 15 minutes before each favorited performance. They are automatically cancelled when a performance is un-favorited.
