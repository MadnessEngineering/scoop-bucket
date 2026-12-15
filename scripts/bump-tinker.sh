#!/bin/sh
# Point the tinker manifest at a published release.
#
#   scripts/bump-tinker.sh 0.2.4
#
# Downloads the release zip, hashes it, and rewrites version, url and hash in
# the manifest. Review the diff, then commit and push.
set -eu

VERSION="${1:?usage: $0 <version, e.g. 0.2.4>}"
VERSION="${VERSION#v}"
MANIFEST="$(dirname "$0")/../bucket/tinker.json"
URL="https://github.com/MadnessEngineering/Tinker/releases/download/v${VERSION}/Tinker-${VERSION}-windows-x64.zip"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT INT TERM

echo "bump: downloading $URL"
curl -fSL --progress-bar "$URL" -o "$TMP/release.zip"
SHA="$(shasum -a 256 "$TMP/release.zip" | cut -d ' ' -f 1)"

# Only the first url (architecture.64bit) is pinned; autoupdate's uses $version.
sed -i '' \
  -e "s/^    \"version\": \".*\"/    \"version\": \"${VERSION}\"/" \
  -e "s|^            \"url\": \".*/download/v[^\$]*\"|            \"url\": \"${URL}\"|" \
  -e "s/^            \"hash\": \".*\"/            \"hash\": \"${SHA}\"/" \
  "$MANIFEST"

echo "bump: tinker -> ${VERSION} (sha256 ${SHA})"
