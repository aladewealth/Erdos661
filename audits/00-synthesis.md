# Erdős Problem 661 — publication-ready completion plan

**Synthesis date:** 2026-11-27  
**Inputs:** audits `01-mathematics.md` through `05-repository.md`, `README.md`, `H1-literature-and-Lean-plan.md`, the checked reduction, the proof skeleton, and the original problem brief.

## Executive decision

The repository is not yet publication-ready, but it can become a useful and honest research snapshot without claiming a solution. The exact planar little-o theorem remains open. The only completed local Lean artifact is a kernel-checked conditional implication,

```lean
H1 → H2 → Erdos661.erdos_661.variants.little_o_distinct_distances
```

proved by `IsLittleO.trans`. Neither `H1` nor `H2` is proved. The proof skeleton contains `sorry` and is checker-rejected. Most importantly, the current `H2` asks for

```lean
n / sqrt(log n) =o minimalDistinctDistances (2*n)
```

while the documented square-grid construction gives the ordinary distinct-distance function an `O(n / sqrt(log n))` upper bound. With eventual positivity, these comparisons are incompatible. Therefore the reduction is formally valid but is **not** a credible decomposition into two independent, jointly plausible research steps. This caveat must be prominent in every public description.

The completion plan below separates release blockers from improvements that may follow after the core snapshot is corrected.

## Required fixes before publication

### 1. Correct the mathematical status and H2 framing in `README.md`

Replace the heading `## Checked result` with `## Current status` or `## Checked artifact (conditional only)`. Add a status block near the top, immediately after the exact target:

```text
Problem 661: OPEN
Completed theorem here: only H1 → H2 → target (kernel-checked)
H1: OPEN and unproved
H2: UNPROVED and directionally incompatible with the known grid upper-bound scale
Proof skeleton: INCOMPLETE (contains sorry)
```

Replace the sentence `It reduces the target to two independent steps` and its surrounding explanation with wording equivalent to:

> The reduction proves a conditional transitivity lemma: if H1 and H2 hold, then the exact target follows. Neither premise is proved here. Moreover, H2 is not a viable research decomposition as currently written: the known square-grid construction gives `minimalDistinctDistances (2*n) = O(n / sqrt(log n))`, whereas H2 requires the benchmark `n / sqrt(log n)` to be little-o of that quantity (for eventually positive functions, the directions are incompatible).

Keep the checker output, but label it specifically as the verdict for the reduction. State explicitly that `kernel accepted` does not prove H1, H2, or Problem 661.

### 2. Establish one notation/indexing convention in `README.md` and `H1-literature-and-Lean-plan.md`

Use `F_cross(n)` for the minimum cross-distance count between two disjoint `n`-point planar sets and `f(2n)` for the minimum ordinary distance count among `2n` planar points. Explain that the official webpage’s `F(2n)` is source notation for two sets of `n` points, whereas Lean’s `minimalCrossDistances ℝ² n` takes `n` as the size of each side. Do not alternate between `F(n)` and `F(2n)` without this explanation.

Add a compact H1/H2 table to the H1 report immediately after the exact target, with columns `Name`, `Lean proposition`, `Informal meaning`, `Status`, and `Caveat`. Mark H1 and the original target `OPEN`; mark H2 `UNPROVED / directionally problematic`; mark the reduction `CHECKED CONDITIONAL IMPLICATION`.

### 3. Add explicit incomplete/conditional comments to both Lean artifacts

In `proofs/Erdos661.erdos_661.variants.little_o_distinct_distances.lean`, replace the current instruction-only comment at line 6 with an explicit status marker, for example:

```lean
-- INCOMPLETE PROOF SKELETON: Problem 661 is open; `sorry` is intentional here
-- and is rejected by the project checker until a genuine proof exists.
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.
```

Do not remove `sorry` merely to make the file appear complete; no proof is available and the theorem must not be claimed solved.

In `reductions/Erdos661.erdos_661.variants.little_o_distinct_distances.R1.lean`, add a module docstring after the import and before the namespace, for example:

```lean
/-!
# Conditional reduction for Erdős Problem 661

This file proves only `H1 → H2 → target` by little-o transitivity.
Neither hypothesis is proved here, and the original Problem 661 theorem remains open.
The current H2 is formally sufficient but directionally problematic relative to the
known square-grid upper-bound scale.
-/
```

Retain the exact import, definitions, `change` statements, and `exact h1.trans h2`; the Lean audit found those structurally correct. The docstring removes the module warning and prevents the accepted implication from being mistaken for a solution.

### 4. Correct source attribution and claim strength in `H1-literature-and-Lean-plan.md`

Add front matter immediately below the title:

> **Status:** Research note, not a proof. H1 and the original target remain open. The repository’s H2 reduction is conditional and currently directionally problematic.

Make these exact attribution changes:

- Replace `Guth and Katz’s survey` with `Guth and Katz’s paper`.
- Attribute the sharper grid statement `~N/sqrt(log N)` to Guth–Katz, not directly to Erdős 1946.
- Describe Erdős 1946 narrowly as an ordinary distinct-distance grid upper-bound construction `O(N/sqrt(log N))` via sums of two squares; do not say it formulates the cross-distance problem or establishes an asymptotic equivalence.
- Replace `The number of represented values ... is of order ... up to the classical number-theoretic constant and boundary effects` with the supported one-sided `O` statement unless a separate Landau–Ramanujan citation is added.
- Cite the Formal Conjectures source for the split/subset argument and exact Lean definitions; cite the official page for problem wording/status; cite Guth–Katz and Erdős 1946 for their respective grid claims.
- State that the pinned upstream `grid_upper_bound` declaration is still `by sorry`; its `research solved` category is not a completed formal proof available for dependency use.
- Replace the prize wording with a narrow administrative statement: the secondary Prize Problem Ledger records a verified-open entry and a listed `$50` reward, but it does not prove the theorem, administer/guarantee payment, or establish the historical offer independently.
- Label the `R^4` Lenz discussion as an ancillary higher-dimensional aside, not evidence for the planar problem.

Split the report into visibly labeled sections such as `Checked sources`, `Mathematical consequence/analysis`, `Plan`, and `Speculation`; add `Not a result` labels to proposed Lean APIs and candidate constructions.

### 5. Add a public repository map and reproducibility/status explanation to `README.md`

Add a `Repository map` table covering at least:

| Path | Purpose | Status |
|---|---|---|
| `README.md` | Landing page, target, status, navigation | Maintained overview |
| `H1-literature-and-Lean-plan.md` | Literature and proposed plan | Research note; not a proof |
| `reductions/` | Conditional Lean reductions | Checked implication only |
| `proofs/` | Exact target skeleton | Incomplete; contains `sorry` |
| `scratch/` | Experiments | Exploratory; not submission material |
| `briefs/` | Generated task input | Historical/non-authoritative input |
| `audits/` | Review records | Audit trail |

Add a `Read this first` sequence and links to the H1 report, exact proof skeleton, brief, all audits, and the checked reduction. Add a short verification section distinguishing ordinary Lean compilation (which permits a `sorry` warning) from the project checker (which rejects `sorry`).

Remove the paragraph about the rejected GitHub push from the main README. Replace it with the durable statement that no upstream submission or merge is claimed, or move the operational history to a provenance/changelog file.

### 6. Make the release contents present in the committed repository

The repository audit found `H1-literature-and-Lean-plan.md` and `audits/` untracked. Decide that they are release materials and add them to the publication commit, including this synthesis and the five source audits. Verify from a fresh clone that the committed tree contains every README link and that `git status --short --branch` is clean before release. If any report is intentionally excluded, remove its README link and explain the omission.

### 7. Provide a reproducibility entry point or state the artifact-bundle limitation

Add `REPRODUCING.md` documenting:

- the exact Lean toolchain and Formal Conjectures revision used by the audit;
- the exact checker command and expected accepted output for the reduction;
- the fact that the proof skeleton compiles only with a `sorry` warning and is checker-rejected;
- the permitted axiom report (`propext`, `Classical.choice`, `Quot.sound`) for the reduction;
- the fact that H1, H2, and the original theorem remain unproved.

Preferably add `lean-toolchain`, `lakefile.lean`, a dependency lock/pin, and a CI workflow that checks the reduction. If the repository intentionally remains an artifact bundle rather than a standalone Lean project, say so prominently and link to the exact external checkout/revision instead of implying self-contained reproducibility.

### 8. Add licensing, attribution, and provenance metadata

Add a rights-holder-approved `LICENSE` (or `COPYING`) and an attribution/provenance file such as `CITATION.cff` or `PROVENANCE.md`. Record the relationship to the pinned Formal Conjectures source, the source URL and retrieval date for the generated problem brief, author/credit information for `@aladewealth`, and the authoritative repository/remote. Do not imply that upstream Formal Conjectures material or the generated brief has been relicensed without verifying its terms.

### 9. Clarify generated/scratch artifacts and repository authority

Mark the problem brief and any live/generated desk data as non-authoritative input, including source URL and retrieval date. Label `scratch/` as exploratory and exclude it from a formal submission if it is not needed. Add a provenance table recording checker version, check date, relevant commit, and whether a result is local acceptance or upstream merge. Resolve the remote ambiguity (`aladewealth/Erdos661` versus `GuillaumeBAUD-coder/open-math-agents`) and identify which repository/commit is authoritative. Tag the publication commit after review.

### 10. Perform final integrity checks

Before release, run a complete secret scan over the working tree and Git history, review all generated/task files as data rather than instructions, verify every README link/path, run the documented checker from the pinned environment, inspect the fresh clone, and require a clean working tree. No secret was observed in the audited metadata, but this final scan remains a publication requirement.

## Optional improvements after the blockers

1. Add conservative status badges only after the prose is corrected: `problem-open`, `reduction-conditional-kernel-checked`, and `proof-incomplete`; avoid `solved`, `verified theorem`, or generic `build passing` badges.
2. Add short stable aliases or an artifact index for the long upstream-derived filenames, while retaining canonical filenames required by tooling.
3. Preserve the full checker transcript and commit identifier in a machine-readable status file in addition to `REPRODUCING.md`.
4. Add generic Lean lemmas and finite-grid infrastructure from the H1 plan—configuration domination, cardinality, distance representation, and finite sum-of-two-squares bounds—as explicitly labeled infrastructure. These would formalize the known `O` result, not solve H1.
5. Investigate alternative configurations (sparse lattice subsets, translated/rotated sets, additive-combinatorial constructions, or multiscale sets) only as mathematical speculation until an explicit family and rigorous little-o count exist. Do not encode any candidate as a result prematurely.
6. If a future reduction replaces H2, compare `minimalCrossDistances` directly with `minimalDistinctDistances` or use an intermediate scale whose asymptotic inequalities are compatible with known bounds. Do not retain the current H2 as an “independent step” without a new mathematical justification.
7. Add a changelog recording the audit-driven corrections and the distinction between local checker acceptance and upstream submission status.

## Final publication wording

The public conclusion should be no stronger than:

> This repository records a kernel-checked Lean conditional reduction from two explicit hypotheses to the exact Erdős Problem 661 target. H1 and H2 are not proved; the current H2 is mathematically incompatible with the known grid-scale upper-bound direction, so the reduction is not a viable two-step solution plan. The exact planar little-o theorem remains open, and the proof skeleton is incomplete.

No file, badge, citation, checker result, or repository status should imply that the open theorem has been solved.
