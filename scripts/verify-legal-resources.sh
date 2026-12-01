#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Akatsubaki-Emu Contributors
# SPDX-License-Identifier: GPL-2.0-only
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cmp -s "$ROOT/LICENSE" "$ROOT/Resources/Legal/LICENSE"
cmp -s "$ROOT/THIRD_PARTY_NOTICES.md" "$ROOT/Resources/Legal/THIRD_PARTY_NOTICES.md"
cmp -s "$ROOT/LICENSES/GPL-2.0-only.txt" "$ROOT/Resources/Legal/Licenses/GPL-2.0-only.txt"
cmp -s "$ROOT/LICENSES/LicenseRef-AllRightsReserved.txt" "$ROOT/Resources/Legal/Licenses/LicenseRef-AllRightsReserved.txt"
echo "Verified canonical legal documents and app-bundle resources."
