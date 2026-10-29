# vyges-magic

A Vyges-controlled, versioned, **reproducible distribution of headless magic** — the
layout / DRC / PEX tool built `--without-x` (batch `magic -dnull -noconsole`), as a
relocatable `tar.gz` and a slim container. **Multi-arch (linux/amd64 + linux/arm64).**

- **Rebuild, never fork or vendor** — build magic at a pinned release tag; CI clones upstream.
- **Headless** — `--without-x`, runs DRC/extract/GDS in batch (no X server).
- **De-facto multi-arch** — native per-arch builds + digest-based manifest merge (clean tags only).
- **Images:** `ghcr.io/vyges-tools/vyges-magic` · **Tarballs:** GitHub Releases.

## Use it

```sh
tar xzf vyges-magic-8.3.688-g<short>-linux-x86_64.tar.gz
source vyges-magic-8.3.688-g<short>/env.sh    # PATH + CAD_ROOT
echo 'quit -noprompt' | magic -dnull -noconsole
# container:
docker run --rm ghcr.io/vyges-tools/vyges-magic:latest magic --version
```

Licensing: repo tooling Apache-2.0 (`LICENSE`); the built artifact is magic (its own
MIT-style license, shipped as `LICENSE.magic`).
