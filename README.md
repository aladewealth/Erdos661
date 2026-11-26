# Erdős Problem 661 — little-o distinct distances

Research snapshot and Lean formalization work for [Erdős Problem 661](https://www.erdosproblems.com/661).

## Status at a glance

| Item | Status |
|---|---|
| Original planar little-o problem | **OPEN** |
| H1: cross-distances `=o(n / sqrt(log n))` | **OPEN; unproved here** |
| H2 in the conditional reduction | **UNPROVED and directionally problematic** |
| Lean reduction `H1 → H2 → target` | **KERNEL-CHECKED CONDITIONAL IMPLICATION** |
| Exact proof of Problem 661 | **INCOMPLETE** |
| Proof skeleton | **Contains intentional `sorry`; not a proof** |

This repository does **not** claim to solve Erdős Problem 661.

## Exact formal target

The upstream Lean declaration asks for:

```lean
(fun n => (minimalCrossDistances ℝ² n : ℝ)) =o[atTop]
  (fun n => (minimalDistinctDistances ℝ² (2 * n) : ℝ))
```

The official problem page uses `F(2n)` for two sets of `n` points. Lean’s `minimalCrossDistances X n` uses `n` as the size of **each side**, while `minimalDistinctDistances X (2 * n)` counts distances among all `2n` points. In this repository, `F_cross(n)` means the two-set quantity and `f(2n)` means the ordinary quantity on `2n` points.

## What is actually checked

The reduction in [`reductions/`](reductions/Erdos661.erdos_661.variants.little_o_distinct_distances.R1.lean) proves only:

```lean
H1 → H2 →
  Erdos661.erdos_661.variants.little_o_distinct_distances
```

by transitivity of `IsLittleO`. The official checker accepted that implication with only the permitted axioms:

```text
ACCEPTED: kernel accepted; axioms within propext, Classical.choice, Quot.sound
```

This verdict applies to the **conditional reduction only**. It does not prove H1, H2, or the original open theorem.

Moreover, H2 currently asks for

```lean
n / sqrt(log n) =o minimalDistinctDistances (2 * n)
```

while the documented square-grid construction gives the ordinary distance minimum an upper bound of the same `O(n / sqrt(log n))` scale. With eventual positivity, those directions are incompatible. H2 is therefore retained as a formally valid reduction premise for historical completeness, but it is not a credible independent research step in its current form.

## Read this first

1. [`H1-literature-and-Lean-plan.md`](H1-literature-and-Lean-plan.md) — literature review and formalization plan; research note, not a proof.
2. [`REPRODUCING.md`](REPRODUCING.md) — exact external Lean environment and checker instructions.
3. [`reductions/`](reductions/Erdos661.erdos_661.variants.little_o_distinct_distances.R1.lean) — checked conditional implication.
4. [`proofs/`](proofs/Erdos661.erdos_661.variants.little_o_distinct_distances.lean) — exact target skeleton; intentionally incomplete.
5. [`audits/00-synthesis.md`](audits/00-synthesis.md) — wide audit synthesis and publication decisions.
6. [`briefs/`](briefs/Erdos661.erdos_661.variants.little_o_distinct_distances.txt) — generated problem input; historical/non-authoritative data.

## Repository map

| Path | Purpose | Status |
|---|---|---|
| `README.md` | Landing page, exact target, and status | Maintained overview |
| `H1-literature-and-Lean-plan.md` | Sources, analysis, and Lean plan | Research note; not a proof |
| `REPRODUCING.md` | Toolchain and checker procedure | Reproducibility guide |
| `PROVENANCE.md` | Attribution, source, and authority notes | Project metadata |
| `reductions/` | Conditional Lean reduction | Checked implication only |
| `proofs/` | Exact target skeleton | Incomplete; contains `sorry` |
| `scratch/` | Exploratory Lean work | Non-authoritative |
| `briefs/` | Problem-desk input | Historical/generated data |
| `audits/` | Independent publication audits | Audit trail |

## Mathematical context

The square-grid construction gives the benchmark

\[
F_{cross}(n)=O\left(\frac{n}{\sqrt{\log n}}\right),
\]

but the open H1 statement asks for little-`o`, which is strictly stronger. The classical construction therefore does not settle H1. See the [H1 literature review](H1-literature-and-Lean-plan.md) for the distinction between the known `O` scale and the open little-`o` improvement.

## Verification boundary

The checked reduction was run in the external `open-math-agents` environment pinned to Formal Conjectures revision `9097e2f90e66d2f6244209cb1c07f7120d17ec53`, using Lean `v4.36.0`. The exact procedure and limitations are in [`REPRODUCING.md`](REPRODUCING.md).

No upstream submission or merge is claimed. The authoritative project snapshot is this repository and its published commit history.
