#!/usr/bin/env bash
set -euo pipefail
version=2.49.0
sha256=ae5598b33a19ad1e23e775d6648f97375c3529c970905f489358a21055b65e53
install_dir="$(mktemp -d)"
archive="$install_dir/xcodegen.zip"
curl --fail --location --retry 3 --proto '=https' --tlsv1.2 "https://github.com/yonaskolb/XcodeGen/releases/download/$version/xcodegen.zip" --output "$archive"
printf '%s  %s\n' "$sha256" "$archive" | shasum -a 256 --check
unzip -q "$archive" -d "$install_dir"
mkdir -p "$HOME/.local/xcodegen" "$HOME/.local/bin"
cp -R "$install_dir/xcodegen/." "$HOME/.local/xcodegen/"
chmod +x "$HOME/.local/xcodegen/bin/xcodegen"
printf '#!/bin/sh\nexec "%s/.local/xcodegen/bin/xcodegen" "$@"\n' "$HOME" > "$HOME/.local/bin/xcodegen"
chmod +x "$HOME/.local/bin/xcodegen"
# /usr/local/bin is already on PATH in the same step; link there if writable
ln -sf "$HOME/.local/bin/xcodegen" /usr/local/bin/xcodegen 2>/dev/null || true
echo "$HOME/.local/bin" >> "${GITHUB_PATH:-/dev/null}"
"$HOME/.local/bin/xcodegen" --version
