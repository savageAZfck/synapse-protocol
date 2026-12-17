#!/usr/bin/env bash
# Build the SYNAPSE .cy organism against a coyote-apple engine checkout.
#
# The engine repo has no SYNAPSE code. This repo plugs its extern layer in
# through the engine's generic COYOTE_PLUGIN_SRC build hook.
#
# Env:
#   COYOTE_APPLE_DIR  path to coyote-apple checkout (default: ../coyote-apple)
#   COYOTE_DIR        path to coyote language crate (default: ../coyote;
#                     only needed if the coyote-apple manifest points there)

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENGINE="${COYOTE_APPLE_DIR:-$ROOT/../coyote-apple}"

[ -f "$ENGINE/Cargo.toml" ] || {
    printf '✗ missing coyote-apple checkout: %s\n' "$ENGINE" >&2
    printf '  set COYOTE_APPLE_DIR to the engine checkout path\n' >&2
    exit 1
}
[ -f "$ROOT/src/synapse.rs" ] || { printf '✗ missing %s\n' "$ROOT/src/synapse.rs" >&2; exit 1; }

COYOTE_PLUGIN_SRC="$ROOT/src/synapse.rs" \
    CARGO_TARGET_DIR="$ROOT/target" \
    cargo build --release --manifest-path "$ENGINE/Cargo.toml"

echo "built: $ROOT/target/release/coyote-apple"
