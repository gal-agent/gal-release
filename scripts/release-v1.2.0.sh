#!/usr/bin/env bash
# Upload GAL v1.2.0 release artifacts to GitHub.
# Artifacts only - no source code.
set -euo pipefail

REPO="ai-agent-home/gal-release"
TAG="v1.2.0"
DIST_DIR="/work/dev/go/src/gal/dist"
NOTES_FILE="/tmp/gal-release-v1.2.0/release-notes.md"

# --- Collect artifacts into temp dir ---
TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

cp "$DIST_DIR"/*.tar.gz "$DIST_DIR"/*.zip "$TMPDIR/"
cd "$TMPDIR"
sha256sum *.tar.gz *.zip > checksums.txt

echo "=== Artifacts to upload ==="
ls -1

# --- Need GitHub token ---
if [ -z "${GITHUB_TOKEN:-}" ]; then
  echo "ERROR: Set GITHUB_TOKEN env var first:"
  echo '  export GITHUB_TOKEN="your_fine_grained_pat"'
  exit 1
fi

# --- Create release ---
echo "=== Creating release $TAG ==="
RESPONSE=$(curl -s -X POST \
  -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/$REPO/releases" \
  -d "$(jq -n --arg tag "$TAG" --arg body "$(cat "$NOTES_FILE")" \
    '{tag_name: $tag, name: $tag, body: $body, draft: false, prerelease: false}')")

UPLOAD_URL_BASE=$(echo "$RESPONSE" | jq -r .upload_url | sed 's/{?name,label}//')
RELEASE_URL=$(echo "$RESPONSE" | jq -r .html_url)

if [ -z "$UPLOAD_URL_BASE" ] || [ "$UPLOAD_URL_BASE" = "null" ]; then
  echo "ERROR: Failed to create release"
  echo "$RESPONSE" | jq . 2>/dev/null || echo "$RESPONSE"
  exit 1
fi

echo "Release created: $RELEASE_URL"
echo "Upload URL: $UPLOAD_URL_BASE"

# --- Upload each artifact ---
for f in *.tar.gz *.zip checksums.txt; do
  echo "=== Uploading $f ==="
  curl -s -X POST \
    -H "Authorization: token $GITHUB_TOKEN" \
    -H "Content-Type: application/octet-stream" \
    --data-binary @"$f" \
    "${UPLOAD_URL_BASE}?name=$f" | jq -r '.name + " -> " + .state'
done

echo ""
echo "=== Done! Release: $RELEASE_URL ==="
