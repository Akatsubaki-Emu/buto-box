# Third-party notices and credits

Third-party copyrights and licences remain with their respective rights holders. Butō Box does not relicense upstream code.

## Current repository contents

This repository currently contains documentation and an icon archive only. It does **not** vendor, compile, link, bundle or redistribute QEMU, UTM, FEXCore, Box64, DroidDeck, MeloNX, a32rt, Wine or Proton source code or binaries. No source code from the projects below has been copied into this repository. Any future integration requires a fresh file-level licence and dependency review.

## Planned runtime/build components — not currently included

- **QEMU** — https://github.com/qemu/qemu — GPLv2 at project level, subject to file-level notices and separately licensed components. Planned Kenran Butō runtime/build dependency; no QEMU source or binary is currently included. Any future distribution must provide exact corresponding source, local patches, build instructions and applicable notices, and pass a GPL-2.0-only compatibility review.
- **UTM** — https://github.com/utmapp/UTM — UTM-authored code is generally Apache-2.0; bundled dependencies retain their own licences. Potential build/reference input only; no UTM source or binary is included. Apache-2.0 material must not be combined into a GPL-2.0-only work without compatibility review or required permissions.

## Reference-only projects — zero copied source code

**Every project in this section is acknowledged only as a research, conceptual, feature or architectural reference. Zero source code has been copied from or integrated from these projects.**

| Project | Upstream licence / source | Use |
|---|---|---|
| FEX-Emu / FEXCore | MIT — https://github.com/FEX-Emu/FEX | Research/reference only; no FEX backend or source copied. |
| Box64 | MIT — https://github.com/ptitSeb/box64 | Architecture reference only; no Box64 backend or source copied. |
| DroidDeck | https://github.com/Droid-Deck/DroidDeck | Feature/architecture reference only; zero code copied. Verify upstream licence before any future reuse. |
| MeloNX | https://github.com/emuPlace/MeloNX | Conceptual/architectural reference only; zero code copied or integrated. |
| a32rt | https://github.com/zw3rk/a32rt | ARM32 research reference only; zero code copied. |
| Wine | https://github.com/wine-mirror/wine | Compatibility research only; not integrated, no code copied. |
| Proton | https://github.com/ValveSoftware/Proton | Game-runtime research only; not integrated, no code copied. |

## External developer/sideloading tools — not bundled

StikDebug, SideStore and Xcode are external development, signing or JIT/debugger tools. Their source and binaries are not included here. Their mention is not an endorsement or affiliation; follow their own terms when obtaining or redistributing them.

## Project licence and branding

Original Butō Box software is GPL-2.0-only. The Akatsubaki Emu and Butō Box names and the artwork in icons/ are reserved under LicenseRef-AllRightsReserved, not GPL. The branding notice does not remove GPL rights to modify and redistribute the software under a different name and without reserved assets.
