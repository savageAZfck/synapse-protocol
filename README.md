# S.Y.N.A.P.S.E. Protocol — `.cy` rewrite

**SYNAPSE** (Synchronous User-space Neural Actuation & Physical Swarm Engine)
native rewrite in `.cy` with a zero-allocation Rust hot loop.

This repository replaces the original Python/CUDA/DPDK pipeline.

## Layout

- `examples/synapse_swarm.cy` — 16-drone swarm core. Reversible integer potential-field step, ANE/Metal policy parity checks, witnesses.
- `src/synapse.rs` — Rust hot-loop extern layer. UDP telemetry ingest, CRC/token/replay sanitization, rollback mirror.
- `build.sh` — builds the organism against a `coyote-apple` engine checkout.
- `tests/prove_synapse_cy.sh` — fail-closed proof harness.
- `PROP_LICENSE.txt` — source-available proprietary license (source open, commercial use by written consent).

## Separation from the engine

The `coyote-apple` repo is the `.cy` language and runtime. It does not hold
SYNAPSE code. This repo supplies its own extern layer and plugs into two
generic engine hooks:

- `COYOTE_PLUGIN_SRC` — build-time extern plugin source.
- global allocation counter and allocation-free GPU dispatch.

## Build and prove

Requires a sibling `coyote-apple` checkout (and its `../coyote` language
crate). Point `COYOTE_APPLE_DIR` at the engine if it lives elsewhere.

```sh
./build.sh
./tests/prove_synapse_cy.sh
```

`prove_synapse_cy.sh` uses `target/release/coyote-apple` from this repo by
default, or `CYO_APPLE_BIN` if set.

## Measured on Apple Silicon

- hot-loop allocations: `0` over 1024 ticks
- tick latency: p50 `0.214 ms`, p99 `0.975 ms`
- `revcheck` max|Δ|: `0` for `kick8` and `swarm_step`
- adversarial input: 372 bad packets rejected and rolled back cleanly
