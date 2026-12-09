# Theorem Proving in Lean 4: Study Companion

Original, independent chapter notes for the [official online book](https://lean-lang.org/theorem_proving_in_lean4/) by Jeremy Avigad, Leonardo de Moura, Soonho Kong, and Sebastian Ullrich, with the Lean community. The notes follow the twelve-chapter edition that identifies its Lean version as **4.33.0**, with the numbered sections and subsections as rendered on December 9, 2026.

## Reader

From the repo root, run `python3 -m http.server 8000 --bind 127.0.0.1` and open <http://127.0.0.1:8000/>. The chapter index and search use the local files; the Markdown renderer and highlighter load from pinned CDN URLs. This private repo has no public Pages deployment.

## Lab: validate a register-bank address

Install Lean through the [official setup guide](https://lean-lang.org/install/). This repo pins the Lean version for Elan in `lean-toolchain`. No Mathlib is required.

```sh
lean --version
lean examples/Guard.lean
lean --run examples/Guard.lean
python3 examples/guard.py --test
python3 examples/guard.py
rustc --edition=2021 --test examples/guard.rs -o /tmp/study-guard-test
/tmp/study-guard-test
rustc --edition=2021 examples/guard.rs -o /tmp/study-guard
/tmp/study-guard
```

Lean checks three theorems over all natural bounds and addresses: an accepted index represents the original address, acceptance implies the address is in range, and every in-range address is accepted. The boundary demo accepts 0 and 3 at limit 4 but rejects 4. Python and Rust run the same demo and check a finite test grid; neither test suite constitutes a universal proof. This example models only numeric validation, not transactions, RTL, timing, or clock-domain crossing.

Most prose examples are small diagrams, sketches, or proof fragments. The executable, checked Lean example is in [Guard.lean](examples/Guard.lean). See the [upstream repo](https://github.com/leanprover/theorem_proving_in_lean4) for the original book and its examples; the license here covers only this companion’s original material.
