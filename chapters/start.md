# Start here

A Lean proof is a term whose type is the statement being proved. A tactic is a way to help build that term; Lean’s kernel checks it once built. The useful question at each step is, “What evidence would inhabit this goal?” rather than, “Which tactic name sounds right?”

![A numeric address is either rejected or accepted with a proof that it is below the register-bank bound.](../images/guard.svg)

## Try the same guard in three languages

- [Lean proof and program](../examples/Guard.lean)
- [Python comparison](../examples/guard.py)
- [Rust comparison](../examples/guard.rs)

Imagine a bank of four registers numbered 0–3. A valid address returns an index with its bound proof attached; an invalid address returns no index. In Lean, `Fin limit` packages a natural number with evidence that it lies below `limit`. In truth-value terms, the bound is a condition evaluated by a decision procedure; in proof-term terms, the successful branch receives evidence of that condition and uses it to construct the result.

Python and Rust can check the same boundary and return `None` for failure. Their test harnesses check bounded input cases. They do not prove the Lean statement over all natural numbers, and the Lean statement does not prove anything about a physical register interface or its timing.

## Read in four passes

1. **1–4:** Connect familiar functions, pairs, and variants to dependent functions and evidence.
2. **5–6:** Watch tactics change goals, and diagnose notation and elaboration separately from the proof.
3. **7–9:** Design data by constructors; use the same shape to guide recursion and proofs.
4. **10–12:** Trace implicit evidence through instance search; rewrite a precisely selected subterm; audit extra axioms when a result matters.
