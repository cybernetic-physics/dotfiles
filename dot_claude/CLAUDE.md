# User context — sparkz

## Hardware
- **GB10** (Grace Blackwell, compute cap 12.1, aarch64 / DGX Spark)
- Driver: 580.126.09 (`nvidia-driver-580-open`)
- Target arch for CUDA kernels: `sm_121a` (use `-arch=sm_121a` or `CMAKE_CUDA_ARCHITECTURES=121a`)

## Toolchain (pinned)
- CUDA: 13.2.78 (`/usr/local/cuda`)
- TensorRT: 10.16.1.11
- Nsight Compute: 2026.1.1 · Nsight Systems: 2025.6.3
- CUTLASS: **4.4.2** pinned at `/home/sparkz/opt/cutlass-4.4.2` (SHA `da5e086d`, tag `v4.4.2`)
  - Symlinked into `dreamzero/3rdparty/cutlass` and `cuAgent/3rdparty/cutlass`
  - Pin record: `/home/sparkz/opt/cutlass-4.4.2.PIN`

## Active projects
- `~/dreamzero` — robotics/world-model training; TRT build pipeline
- `~/cuAgent` — kernel search agent (MCTS over kernel variants); has its own `.claude/agents/` and hooks
- `~/sglang` — local fork with kernel extensions
- `~/QeRL`, `~/qwen3next-qerl` — RL training runs
- `~/IsaacLab`, `~/openpi` — sim/robotics

## Preferences
- Terse responses; no trailing summaries of what was just done
- No emojis unless asked
- Code over prose; never add comments that restate the code
- Prefer editing existing files over creating new ones
- No backwards-compat shims, no dead-code comments, no speculative abstractions
- For CUDA/kernel work, assume Blackwell sm_121a target unless told otherwise
- When version info matters, verify against upstream (CUTLASS/CUDA/TRT releases) — don't trust memory

## Don't do
- Don't install CUTLASS system-wide — always per-project symlink into shared `/home/sparkz/opt/`
- Don't `git add .` or `git add -A` — stage specific files
- Don't run `--no-verify`, `--no-gpg-sign`, or force-push without explicit ask

## Reference docs to consult before/during kernel work

For any GB10 / megakernel / NVFP4 kernel work, **read these first** —
they capture lessons already paid for:

- `/home/sparkz/megakernel/writing-megakernels.md` — practical design
  guide (when to fuse, instruction granularity, dataflow planning,
  occupancy budgets, debug strategy). Read sections 3-6 before
  starting a new megakernel.
- `/home/sparkz/megakernel/luce-gb10-nvfp4-optimization-log.md` —
  chronology of NVFP4 perf wins on GB10 + benchmark numbers.
  Cross-check before claiming a new speedup is novel.
- `/home/sparkz/megakernel/hazy-no-bubbles-notes.md` — Hazy Research
  "Look Ma, No Bubbles!" execution model (interpreter + scheduled
  instructions, shared-memory paging, counter-based deps).
- `/home/sparkz/megakernel/llama-cpp-vs-luce-gb10-qwen3.5-0.8b.md` —
  baseline comparison context.
- `/home/sparkz/megakernel/README.md` — index + rule-of-thumb for
  whether a megakernel is the right answer at all.
- `/home/sparkz/megakernel/source-map.md` — pointers to upstream
  Hazy/Lucebox code we draw from.

## Per-project results + roadmaps to keep in sync

When making perf changes to a model path, update its results doc so
the next session sees the actual numbers (not predictions):

- `~/rl/lucebox-hub/models/qwen36_27b/docs/results/qwen36_27b_gb10.md`
  — Qwen3.6-27B BF16 + NVFP4 measurements
- `~/rl/lucebox-hub/models/qwen36_27b/docs/results/optimization_frontier.md`
  — per-opt delta log (what each kernel change actually moved)
- `~/rl/lucebox-hub/models/qwen36_27b/SESSION_NOTES.md` — debug log
  / bug postmortems
- `~/rl/lucebox-hub/models/qwen36_27b/TODO.md` — open backlog with
  current-state header at top

## Reference code on this system (kernels to read before writing new ones)

- `~/rl/lucebox-hub/models/qwen35_0p8b/` — fully working 0.8B
  megakernel. Has the chunked-DN backward, parallel-S prefill,
  cuBLASLt FP4 LM-head plan, NVFP4 KV cache helpers. Single-source
  reference when porting to 27B.
- `~/rl/lucebox-hub/models/qwen36_27b/megakernel/` — Cfg-templated
  27B decode megakernel (BF16 + NVFP4 both correct against HF).
  See `matvec.cuh` for the NVFP4 dot-product wins (LUT-to-shmem,
  HW `cvt.f16x2.e2m1x2`, `__hfma2` SIMD).
- `~/lucebox-hub/megakernel/` — older single-model lucebox tree
  (the original 0.8B implementation that the qwen35_0p8b path
  evolved from).
- `~/opt/cutlass-4.4.2/` — pinned CUTLASS source for CuTe DSL and
  collective-builder API references.

## Kernel-writing subagents available

For multi-stage kernel work delegate to these (defined in
`~/.claude/agents/`):

- `kernel-orchestrator` — coordinates write/compile/profile/review
- `cuda-compile-sentinel` — nvcc/clang errors on GB10 stack
- `nsight-triager` — Nsight Compute / Systems output triage
- `cutlass-kernel-reviewer` — CUTLASS 4.4.2 API correctness check

`cuAgent/.claude/agents/kernel-writer.md` has the more specialized
kernel-writing agent for that project.
