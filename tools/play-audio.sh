#!/usr/bin/env bash
# Spike: run TESSERAE with sound. Builds audio-host/lg (the pinned let-go CLI
# with undertone's `audio` namespace linked in) on first use, then runs
# play.sh with it. undertone registers its `undertone.ambience` source at init,
# so the Go code and the namespace are always the same undertone version and no
# source path is needed. All play.sh flags pass through; --mute silences it.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
host="$here/audio-host/lg"
# Rebuild when the pin moves too: a binary from an older undertone may not read
# the names sfx.lg sends (bare names became :lead/... in one pin bump). Keyed
# to a hash of the build inputs, not mtimes: macOS's bash compares mtimes to
# the second, so a pin change in the build's second went unseen.
stamp="$host.inputs"
inputs="$(cd "$here/audio-host" && shasum go.mod go.sum main.go)"
if [[ ! -x "$host" || -n "${REBUILD:-}" || "$(cat "$stamp" 2>/dev/null)" != "$inputs" ]]; then
  echo "building audio-host/lg ..." >&2
  (cd "$here/audio-host" && go build -o lg .)
  printf '%s\n' "$inputs" > "$stamp"
fi
LG="$host" exec "$here/play.sh" "$@"
