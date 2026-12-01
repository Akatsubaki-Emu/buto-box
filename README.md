# buto-box
> An application that converts and repackages windows and Linux applications into iOS/IpadOS, TVOS and VisionOS applications
>
> 
 # buto-box

Packager that wraps Windows `.exe` binaries and game directories with the *Kenran Butō* runtime into standalone `.ipa` archives for iOS and tvOS.

 uses [Akatsubaki-Emu](https://github.com).

> **Note:** This project is currently in early development and not yet ready for building or general use.

## Overview

`buto-box` aims to automate bundling PC executables and their required runtime dependencies into self-contained, sideloadable iOS and tvOS app packages.

### Planned Workflow

1. install butō box on Mac
2. import .EXE to butō box
3. select properties
4. distribute the .ipa artifact
## Target Requirements

- iOS / iPadOS 17.4+ or tvOS 17.4+
- Compatible JIT enabler or debugger attachment (e.g., StikDebug, SideStore, or Xcode)

## Roadmap

- [ ] Base `.ipa` stub injection and `Info.plist` patching
- [ ] Single `.exe` and full game directory packaging
- [ ] Static `.dll` dependency scan
- [ ] Per-bundle controller mapping and environment profiles
- [ ] Optional `ldid` / provisioning profile signing

## License

See `LICENSE`.

