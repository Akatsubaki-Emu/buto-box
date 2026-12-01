# Credits & Licenses UI integration

## Repository status

At implementation time this repository had no Swift app target, app entry point, Settings view, Xcode project or package manifest. Sources/ButoBox/Legal/ButoBoxCreditsView.swift is a reusable SwiftUI implementation, not yet connected to a running app.

## First launch

Wrap the future app root in the gate:

```swift
@main
struct ButoBoxApp: App {
    var body: some Scene {
        WindowGroup {
            ButoBoxFirstLaunchCreditsGate { MainWindowView() }
        }
    }
}
```

The page appears before the main interface until Continue to Butō Box is selected. The preference is persisted with AppStorage. Continuing acknowledges display only; it is not a licence acceptance.

## Permanent Settings page

Add ButoBoxCreditsSettingsLink() to the existing Settings navigation list. This opens the same Credits & Licenses view on every launch.

## Bundle legal resources

Add Resources/Legal to the app target's Copy Bundle Resources phase and preserve this layout:

- Legal/LICENSE
- Legal/THIRD_PARTY_NOTICES.md
- Legal/Licenses/GPL-2.0-only.txt
- Legal/Licenses/LicenseRef-AllRightsReserved.txt

Run bash scripts/verify-legal-resources.sh before building to verify the app resources match the canonical repository documents.

## Completion checklist

1. Add the SwiftUI file to the actual app target.
2. Wrap the actual app root in ButoBoxFirstLaunchCreditsGate.
3. Add ButoBoxCreditsSettingsLink to the real Settings page.
4. Add the four legal resources to the app bundle.
5. Build and test first launch, persisted dismissal, Settings navigation and all document readers.

Do not describe the UI as shipped until those target-level integration tests pass.
