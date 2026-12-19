#!/bin/sh
# Pull the latest official video-shotcraft (Vincentwei1021/video-shotcraft) into this copy,
# keeping .claude-plugin/, tools-mine/ and the README notes. Review with `git diff --stat`, then commit.
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd -P)
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
git clone --quiet --depth 1 https://github.com/Vincentwei1021/video-shotcraft.git "$TMP/up"
echo "upstream: $(git -C "$TMP/up" rev-parse HEAD)"
cp "$ROOT/README.md" "$TMP/readme.mine"
(cd "$TMP/up" && git archive HEAD) | tar -x -C "$ROOT"
cp "$TMP/readme.mine" "$ROOT/README.md"
git -C "$ROOT" status --short | head -20
