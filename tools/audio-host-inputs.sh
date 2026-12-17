#!/usr/bin/env bash
# Print a hash of what audio-host/lg is built from. Every script that builds
# audio-host/lg writes this to audio-host/lg.inputs, so play-audio.sh can tell
# whether the binary matches the current pin.
set -euo pipefail
cd "$(dirname "$0")/../audio-host" && shasum go.mod go.sum main.go
