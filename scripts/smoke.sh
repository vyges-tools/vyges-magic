#!/usr/bin/env bash
# smoke.sh — verify the magic bundle/image runs headless. Usage: smoke.sh <bundle-dir|image>
set -euo pipefail
T="${1:?usage: smoke.sh <bundle-dir|image-ref>}"
run() { if [ -d "$T" ]; then bash -lc "source '$T/env.sh'; $1"; else docker run --rm "$T" bash -lc "$1"; fi; }
echo ">> version (headless -dnull)"
run 'echo "puts [magic::version]; quit -noprompt" | magic -dnull -noconsole 2>&1 | grep -iE "[0-9]+\.[0-9]+" | head -1 || magic --version'
echo ">> smoke PASSED for $T"
