#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Vorssaint

# Called before the outer app is signed. Temporary files live beside the staged
# app so build.sh's cleanup trap covers the checkout and Xcode products too.
set -euo pipefail
host=$1
identifier="$2.tinycast"
identity=$3
patches="$PWD/Tools/Tinycast"
revision=d86200bc53eb5a7a34c52b66bd664e31023f9579
source_dir="$(dirname "$host")/tinycast-source"
derived="$(dirname "$host")/tinycast-derived"

# Read the pinned upstream tree even when the sibling is a working fork.
# All patches apply in the disposable checkout.
repository=https://github.com/abue-ammar/tinycast.git
if git -C ../tinycast cat-file -e "$revision^{commit}" 2>/dev/null; then
    repository="$PWD/../tinycast"
fi
echo "▸ Preparing Tinycast $revision for Sonoma…"
git init --quiet "$source_dir"
git -C "$source_dir" fetch --quiet --depth=1 --no-tags "$repository" "$revision"
git -C "$source_dir" -c core.autocrlf=false checkout --quiet --detach "$revision"
git -C "$source_dir" apply --whitespace=error "$patches/sonoma.patch"
git -C "$source_dir" apply --whitespace=error "$patches/embedded.patch"

# The Xcode scheme signs the nested helpers and applies Tinycast's entitlements.
echo "▸ Building Tinycast with Xcode for macOS 14…"
xcodebuild -project "$source_dir/Tinycast.xcodeproj" -scheme Tinycast -configuration Release \
    -destination 'platform=macOS,arch=arm64' -derivedDataPath "$derived" \
    ARCHS=arm64 CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY="$identity" \
    TINYCAST_BUNDLE_IDENTIFIER="$identifier" TINYCAST_URL_SCHEME="$identifier" -quiet build

app="$derived/Build/Products/Release/Tinycast.app"
info="$app/Contents/Info.plist"
for key in CFBundleIdentifier TinycastURLScheme; do
    if [[ "$(plutil -extract "$key" raw -o - "$info")" != "$identifier" ]]; then
        echo "Unexpected Tinycast $key" >&2
        exit 1
    fi
done
for plist in "$info" "$host/Contents/Info.plist"; do
    if [[ "$(plutil -extract LSMinimumSystemVersion raw -o - "$plist")" != 14.0 ]]; then
        echo "Expected macOS 14.0 in $plist" >&2
        exit 1
    fi
done
executable=$(plutil -extract CFBundleExecutable raw -o - "$host/Contents/Info.plist")
for binary in "$host/Contents/MacOS/$executable" "$app/Contents/MacOS/Tinycast" \
    "$app/Contents/Helpers/ClipboardTextHelper" "$app/Contents/Helpers/FileIndexHelper" \
    "$app/Contents/Helpers/Tinycast Dictation.app/Contents/MacOS/Tinycast Dictation"; do
    archs=$(lipo -archs "$binary")
    minimum=$(xcrun vtool -show-build-version "$binary" | awk '/minos/ {print $2}')
    if [[ "$archs" != arm64 || "$minimum" != 14.0 ]]; then
        echo "Unexpected build target for $binary ($archs, macOS $minimum)" >&2
        exit 1
    fi
    # A hard reference here would stop dyld before the runtime OS checks.
    otool -l "$binary" | awk '
        $1 == "cmd" { command = $2 }
        $1 == "name" && $2 ~ /\/(FoundationModels|Translation)\.framework\// && command != "LC_LOAD_WEAK_DYLIB" {
            print "Unexpected framework dependency", command, $2 > "/dev/stderr"
            exit 1
        }'
done

mkdir -p "$host/Contents/Helpers" "$host/Contents/Resources/Tinycast"
ditto --noextattr --noqtn "$app" "$host/Contents/Helpers/Tinycast.app"
codesign --verify --deep --strict "$host/Contents/Helpers/Tinycast.app"
cp "$source_dir/LICENSE" "$source_dir/NOTICE.md" "$host/Contents/Resources/Tinycast/"
