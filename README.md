# Butō Box

**Butō Box** is a planned desktop packager for wrapping Windows .exe binaries and game directories with the Kenran Butō runtime to produce app packages for Apple platforms.

Part of [Akatsubaki Emu](https://github.com/Akatsubaki-Emu/Akatsubaki-Emu).

> **Development status:** early development. This repository currently contains documentation, branding assets, legal resources and an unconnected SwiftUI credits-screen scaffold. It does not yet contain an app entry point, Xcode project, runnable packager, runtime integration or release build. The workflow below is a roadmap, not implemented functionality.

## Planned workflow
1. Install Butō Box on macOS.
2. Import a Windows executable or game directory.
3. Review detected dependencies and configure app properties.
4. Select target platform, signing and runtime options.
5. Build and export the app package.

## Roadmap
- [ ] Native macOS app shell and first-launch onboarding
- [ ] Permanent Credits & Licenses page in Settings
- [ ] Base app-stub injection and Info.plist patching
- [ ] Single .exe and full game-directory packaging
- [ ] Static .dll dependency scan
- [ ] Per-bundle controller mapping and environment profiles
- [ ] Optional signing and provisioning integration
- [ ] Reproducible package validation and corresponding-source publication

## Credits and licences
- [Third-party notices and reference-only acknowledgements](THIRD_PARTY_NOTICES.md)
- [GPL-2.0-only licence](LICENSES/GPL-2.0-only.txt)
- [Reserved branding notice](LICENSES/LicenseRef-AllRightsReserved.txt)
- [First-launch and Settings UI integration guide](docs/CREDITS_AND_LICENSES_UI.md)

Original project software is GPL-2.0-only. The Akatsubaki Emu and Butō Box names and repository icons/artwork are reserved and are not GPL-licensed. GPLv2 permits commercial distribution subject to its copyleft obligations; the separate branding notice protects reserved names and artwork.

## License
See [LICENSE](LICENSE) and [.reuse/dep5](.reuse/dep5).
