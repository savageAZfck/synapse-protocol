# SYNAPSE native port

Zero-Python, zero-allocation `.cy` organism port of the SYNAPSE swarm loop.
These files are maintained in the `coyote-apple` repository and mirrored here.

Files:
- `synapse_swarm.cy` — reversible 16-drone potential-field core, ANE/Metal policy parity, witnesses.
- `synapse.rs` — Rust hot-loop extern layer: UDP ingest, CRC/token/replay sanitization, rollback mirror, counting allocator.
- `prove_synapse_cy.sh` — fail-closed proof harness (revcheck max|Δ|=0, zero hot-loop allocs, p50/p99 < 1 ms, adversarial packet rejection).

Full build and proof instructions live in `coyote-apple`:
`examples/synapse_swarm.cy`, `src/synapse.rs`, `tests/prove_synapse_cy.sh`.

Measured on Apple Silicon (coyote-apple commit e0ac2d2):
- hot_loop_allocs = 0 over 1024 ticks
- p50 = 0.214 ms, p99 = 0.975 ms
- revcheck max|Δ| = 0 for `kick8` and `swarm_step`
- 372 bad packets rejected and rolled back cleanly
