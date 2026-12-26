#!/usr/bin/env bash
# SwanStationPS5 - builds the disc daemon payload: dist/SwanStationPS5-DiscDaemon.elf. Send it once to the console's
# ELF loader (port 9021) and leave it running; see payload/discd.c.
# SPDX-License-Identifier: GPL-3.0-or-later
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
# A payload quits before main() on a firmware its SDK does not know, so this one is built with the
# Lapy helper's SDK (up to 14.42), not with the app's older one.
sdk=$(python3 "$root/tools/build-lapy-helper.py" --sdk)
out="$root/dist"
mkdir -p "$out"
"$sdk/bin/prospero-clang" -std=gnu11 -O2 -Wall -Wextra -DSwanStationPS5_PAYLOAD=1 \
    -I"$root/payload/shim" -I"$root/src" \
    -o "$out/SwanStationPS5-DiscDaemon.elf" \
    "$root/payload/discd.c" "$root/payload/stubs.c" \
    "$root/src/discimport.c" "$root/src/cdscsi.c" "$root/src/disc.c" "$root/src/util.c" \
    -L"$sdk/target/lib" 2>&1
ls -l "$out/SwanStationPS5-DiscDaemon.elf"
