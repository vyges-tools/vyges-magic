#!/usr/bin/env bash
# build-bundle.sh — build headless magic (--without-x) at the pinned ref -> relocatable tar.gz.
# Env: MAGIC_REF (req), VERSION (default dev), OUT_DIR (default /out), MAGIC_TREE (default /tmp/magic).
set -euo pipefail
MAGIC_REF="${MAGIC_REF:?}"; VERSION="${VERSION:-dev}"; OUT_DIR="${OUT_DIR:-/out}"
MAGIC_TREE="${MAGIC_TREE:-/tmp/magic}"; PREFIX="/tmp/magic-install"; mkdir -p "$OUT_DIR"
cd "$MAGIC_TREE"; git checkout -q "$MAGIC_REF"; SHORT="$(git rev-parse --short=12 HEAD)"
echo "== configure + build (headless) =="
./configure --prefix="$PREFIX" --without-x
make -j"$(nproc)"; make install
NAME="vyges-magic-${VERSION}-g${SHORT}"; B="$OUT_DIR/$NAME"; rm -rf "$B"; mkdir -p "$B"
cp -a "$PREFIX/." "$B/"
[ -f "$MAGIC_TREE/LICENSE" ] && cp "$MAGIC_TREE/LICENSE" "$B/LICENSE.magic" || true
cat > "$B/env.sh" <<'EOS'
D="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
export PATH="$D/bin:$PATH"
export CAD_ROOT="$D/lib"           # magic finds its sys tech dir under $CAD_ROOT/magic/sys
EOS
echo "== tarball (THE PRODUCT) =="; ARCH="$(uname -m)"; TARBALL="${NAME}-linux-${ARCH}.tar.gz"
tar -C "$OUT_DIR" -czf "$OUT_DIR/${TARBALL}" "$NAME"
du -sh "$B" "$OUT_DIR/${TARBALL}"; echo "BUILD_BUNDLE_OK short=$SHORT arch=$ARCH tarball=${TARBALL}"
