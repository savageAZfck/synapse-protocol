# S.Y.N.A.P.S.E. Protocol — `.cy` rewrite

**SYNAPSE** (Synchronous User-space Neural Actuation & Physical Swarm Engine)
native rewrite in `.cy` with a zero-allocation Rust hot loop.

This repository replaces the original Python/CUDA/DPDK pipeline.

## Layout

- `examples/synapse_swarm.cy` — 16-drone swarm core. Reversible integer potential-field step, ANE/Metal policy parity checks, witnesses.
- `src/synapse.rs` — Rust hot-loop extern layer. UDP telemetry ingest, CRC/token/replay sanitization, rollback mirror, counting allocator.
- `tests/prove_synapse_cy.sh` — fail-closed proof harness.
- `PROP_LICENSE.txt` — proprietary license.

## Build and prove

These files run inside the `coyote-apple` runtime. Copy them into the matching paths of a `coyote-apple` checkout, then:

```sh
cargo build --release
./target/release/coyote-apple check examples/synapse_swarm.cy
./target/release/coyote-apple revcheck examples/synapse_swarm.cy --tol 0 --json
./tests/prove_synapse_cy.sh
```

## Measured on Apple Silicon

- hot-loop allocations: `0` over 1024 ticks
- tick latency: p50 `0.214 ms`, p99 `0.975 ms`
- `revcheck` max|Δ|: `0` for `kick8` and `swarm_step`
- adversarial input: 372 bad packets rejected and rolled back cleanly
