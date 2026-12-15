#!/usr/bin/env bash
# Build a signed Release archive on macOS and open it in Xcode Organizer.
# Usage:
#   TEAM_ID=ABCDE12345 ./archive.sh
# Optional overrides:
#   BUNDLE_ID=com.example.twilightwardens VERSION=1.0 BUILD_NUMBER=1 ./archive.sh
set -euo pipefail
cd "$(dirname "$0")"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This script must be run on macOS with Xcode installed." >&2
  exit 1
fi
if ! command -v xcodebuild >/dev/null 2>&1; then
  echo "xcodebuild was not found. Install Xcode from the Mac App Store, then run: sudo xcodebuild -license accept" >&2
  exit 1
fi

TEAM_ID="${TEAM_ID:-}"
if [[ -z "$TEAM_ID" ]]; then
  read -r -p "Apple Team ID (10 characters, Developer Account > Membership details): " TEAM_ID
fi
if [[ -z "$TEAM_ID" ]]; then
  echo "TEAM_ID is required." >&2
  exit 1
fi

BUNDLE_ID="${BUNDLE_ID:-com.liangchen82.twilightwardens}"
VERSION="${VERSION:-1.0}"
BUILD_NUMBER="${BUILD_NUMBER:-$(date +%Y%m%d%H%M)}"
ARCHIVE_DIR="${ARCHIVE_DIR:-$PWD/build}"
ARCHIVE_PATH="$ARCHIVE_DIR/TwilightWardens.xcarchive"

mkdir -p "$ARCHIVE_DIR"
xcodebuild -version
echo "Archiving bundle $BUNDLE_ID version $VERSION ($BUILD_NUMBER) for team $TEAM_ID ..."
echo "Make sure this Mac is signed in to Xcode with the Apple ID that belongs to the developer team."

xcodebuild \
  -project TwilightWardens.xcodeproj \
  -scheme TwilightWardens \
  -configuration Release \
  -destination 'generic/platform=iOS' \
  -archivePath "$ARCHIVE_PATH" \
  archive \
  DEVELOPMENT_TEAM="$TEAM_ID" \
  PRODUCT_BUNDLE_IDENTIFIER="$BUNDLE_ID" \
  MARKETING_VERSION="$VERSION" \
  CURRENT_PROJECT_VERSION="$BUILD_NUMBER" \
  CODE_SIGN_STYLE=Automatic \
  -allowProvisioningUpdates

echo ""
echo "Archive created: $ARCHIVE_PATH"
echo "Opening Xcode Organizer. Choose 'Distribute App' > 'App Store Connect' > 'Upload'."
echo "If Xcode asks for a team or signing error appears, open TwilightWardens.xcodeproj,"
echo "select the app target > Signing & Capabilities, choose your team, then Product > Archive."
open -a Xcode "$ARCHIVE_PATH" || true
