#!/usr/bin/env bash
set -euo pipefail

# macOS build helper for AguraTicketing (iOS Simulator)
# Prerequisites:
# - Xcode command line tools and Xcode installed
# - Cocoapods not required (SwiftUI app with SPM only)

SCHEME="AguraTicketing"
CONFIGURATION="Release"
SDK="iphonesimulator"
DERIVED_DATA="DerivedData/Build"

echo "==> Checking Xcode installation"
xcode-select -p >/dev/null

echo "==> Cleaning previous build"
rm -rf "$DERIVED_DATA"

echo "==> Building ($SCHEME | $CONFIGURATION | $SDK)"
xcodebuild \
  -scheme "$SCHEME" \
  -configuration "$CONFIGURATION" \
  -sdk "$SDK" \
  -derivedDataPath "$DERIVED_DATA" \
  clean build | xcpretty || exit ${PIPESTATUS[0]}

echo "==> Build completed. Products in: $DERIVED_DATA"

