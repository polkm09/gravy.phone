#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Builds gravy-<version>-gpl-sources.tar.gz containing all Corresponding Source
# required for PRoot (GPL-2.0-or-later), talloc (LGPL-3.0-or-later), and every
# GPL/LGPL/MPL package and Python wheel bundled in app/src/main/assets/runtime/rootfs.tar.xz.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT_DIR"

VERSION="${1:-$(sed -n 's/.*versionName = "\(.*\)".*/\1/p' app/build.gradle.kts | head -n 1)}"
if [ -z "$VERSION" ]; then
  echo "Failed to detect versionName from app/build.gradle.kts" >&2
  exit 1
fi

NAME="gravy-${VERSION}-gpl-sources"
OUT="build/gpl-sources/${NAME}"
rm -rf "$OUT"
mkdir -p "$OUT"

while read -r name version url sum; do
  case "$name" in ''|'#'*) continue ;; esac
  curl -fsSL "$url" -o "$OUT/${name}-${version}.tar.gz"
  if command -v sha256sum >/dev/null 2>&1; then
    echo "$sum  $OUT/${name}-${version}.tar.gz" | sha256sum -c -
  else
    echo "$sum  $OUT/${name}-${version}.tar.gz" | shasum -a 256 -c -
  fi
done < tools/sandbox/sources.lock

cp -R tools/sandbox/patches tools/sandbox/sources.lock tools/sandbox/build-native.sh tools/sandbox/README.md "$OUT/"
cp licenses/GPL-2.0.txt licenses/GPL-3.0.txt licenses/LGPL-3.0.txt "$OUT/"

python3 tools/sandbox/runtime-sources.py "$OUT/runtime"
cp tools/sandbox/build-runtime.py tools/sandbox/runtime-sources.py app/src/main/assets/runtime/packages.json "$OUT/runtime/"
cp -R tools/sandbox/runtime "$OUT/runtime/lock"

COPYFILE_DISABLE=1 tar -czf "build/gpl-sources/${NAME}.tar.gz" -C build/gpl-sources "$NAME"
echo "Generated: build/gpl-sources/${NAME}.tar.gz"
