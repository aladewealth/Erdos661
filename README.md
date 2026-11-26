# Erdős Problem 661 — little-o distinct distances

This repository contains the work produced while attacking the Lean target
`Erdos661.erdos_661.variants.little_o_distinct_distances`.

The original target is an open problem:

```lean
(fun n => (minimalCrossDistances ℝ² n : ℝ)) =o[atTop]
  (fun n => (minimalDistinctDistances ℝ² (2 * n) : ℝ))
```

## Checked result

The file [`reductions/Erdos661.erdos_661.variants.little_o_distinct_distances.R1.lean`](reductions/Erdos661.erdos_661.variants.little_o_distinct_distances.R1.lean) contains a kernel-checked reduction accepted by the `open-math-agents` checker:

```text
ACCEPTED: kernel accepted; axioms within propext, Classical.choice, Quot.sound
```

It reduces the target to two independent steps:

1. `minimalCrossDistances` is little-o of `n / sqrt(log n)`.
2. `n / sqrt(log n)` is little-o of `minimalDistinctDistances (2*n)`.

Their transitivity proves the requested target. These hypotheses are not proved here; the original theorem therefore remains open.

## Other included artifacts

- `proofs/`: the exact generated proof skeleton for the original target.
- `scratch/`: the exploratory Lean file used for local inspection.
- `briefs/`: the original problem brief and checker instructions returned by the problem desk.

The reduction was submitted locally for checking, but the upstream repository rejected the push because the available GitHub credential does not have write access to `GuillaumeBAUD-coder/open-math-agents`.
