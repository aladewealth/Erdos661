# Lean audit: Erdős Problem 661 — little-o distinct distances

**Audit ID:** `erdos661-lean-002`  
**Date:** 2026-11-26  
**Scope:** checked reduction `reductions/Erdos661.erdos_661.variants.little_o_distinct_distances.R1.lean`, proof skeleton `proofs/Erdos661.erdos_661.variants.little_o_distinct_distances.lean`, project README, H1 plan, and problem brief.

## Overall assessment

The checked reduction is structurally sound and locally verified. It imports the intended upstream module, uses a dedicated `OMA.R_..._R1` namespace, states two explicit hypotheses, and proves the exact upstream target by transitivity of `IsLittleO`. The official checker accepts it with only `propext`, `Classical.choice`, and `Quot.sound` in the axiom report.

This is only a conditional theorem. It does **not** prove H1, H2, or the Erdős 661 target itself. In particular, H2 has the comparison direction

```lean
n / sqrt(log n) =o minimalDistinctDistances (2*n)
```

which is mathematically suspect/incompatible with the known square-grid upper-bound scale `minimalDistinctDistances (2*n) = O(n / sqrt(log n))` once the relevant functions are eventually positive. The reduction is therefore a formally valid transitivity implication, but not a credible decomposition into two independent, jointly plausible research steps. This issue was also identified in the project’s mathematics audit and should be made prominent in project documentation.

The proof skeleton correctly preserves the exact target but remains an incomplete placeholder. The checker rejects it because of `sorry`; it should also be explicitly labeled as an incomplete/unproved skeleton in its source comments and surrounding documentation.

## Findings

### 1. Checked reduction structure

The reduction has the expected form:

```lean
def H1 : Prop := ...
def H2 : Prop := ...
theorem main : H1 → H2 → type_of% @Erdos661.erdos_661.variants.little_o_distinct_distances := by
  intro h1 h2
  ...
  exact h1.trans h2
```

This is a clean two-premise reduction. The hypotheses are independent Lean propositions at the syntactic level, and the theorem body uses no hidden theorem proving: after `intro`, the `change` commands expose the definitions and `h1.trans h2` is exactly the appropriate little-o transitivity operation.

The reduction’s generated namespace,

```lean
namespace OMA.R_Erdos661_erdos_661_variants_little_o_distinct_distances_R1
```

is suitably namespaced and avoids collision with the upstream `Erdos661` namespace. The theorem name `main` is conventional for a reduction and is fully qualified by the namespace in the checker output.

**Minor style issue:** direct Lean emits a module-docstring warning because the file has no `/-! ... -/` module documentation after the import. This does not affect correctness or checker acceptance, but adding a short module docstring would remove the warning and make the reduction’s status clearer.

### 2. Exact target

The target is exact. The reduction concludes

```lean
type_of% @Erdos661.erdos_661.variants.little_o_distinct_distances
```

rather than restating a weaker or differently indexed theorem. The checker identifies the declaration as:

```text
Erdos661.erdos_661.variants.little_o_distinct_distances
```

and the problem brief’s target is the same function-level statement comparing `minimalCrossDistances ℝ² n` with `minimalDistinctDistances ℝ² (2 * n)`.

The `change` lines also preserve the exact domain `ℕ`, filter `atTop`, Euclidean space `EuclideanSpace ℝ (Fin 2)`, and coercions to `ℝ`. No accidental replacement by the open upstream theorem `Erdos661.erdos_661` occurs.

### 3. Imports

Both Lean files import only:

```lean
import FormalConjectures.ErdosProblems.«661»
```

This is the intended upstream source and supplies the definitions and target declaration. There are no suspicious local imports, circular imports, or imports of an already-proved version of the target. The upstream module itself contains `sorry` declarations for the open theorem and related results, but the reduction does not invoke those declarations; it only uses the target’s type and standard little-o transitivity.

### 4. Theorem composition and dependency status

The composition

```lean
exact h1.trans h2
```

is logically correct: if `F =o g` and `g =o f`, then `F =o f`. The official checker accepted the generated theorem

```text
OMA.R_Erdos661_erdos_661_variants_little_o_distinct_distances_R1.main
```

with reason:

```text
kernel accepted; axioms within propext, Classical.choice, Quot.sound
```

Thus the reduction itself does not depend on forbidden upstream proof declarations and has no nonstandard axiom dependency according to the project checker.

However, acceptance establishes only the implication `H1 → H2 → target`. It is not evidence that either hypothesis is true. The proposed H2 points in the wrong direction relative to the documented grid benchmark for ordinary distinct distances. If the intended goal is a viable research reduction, H2 should be removed or replaced by a direct comparison that does not require the benchmark function to be little-o of a quantity known to be at most that scale.

### 5. Forbidden constructs

The reduction contains no `sorry`, `axiom`, `native_decide`, or other obvious forbidden proof shortcuts. It is accepted by the checker’s lint and axiom audit.

The proof skeleton contains:

```lean
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.
theorem OMA.solution : ... := by
  sorry
```

The contradiction between the instruction comment and the actual `sorry` is intentional for a generated skeleton, but it means the file is not submission-ready. The official checker rejects it at lint with:

```text
forbidden: 'sorry'
```

Direct Lean compilation only emits a warning (`declaration uses sorry`) because ordinary Lean permits placeholders; this must not be confused with checker acceptance.

### 6. Incomplete-proof labeling

The skeleton is recognizable as incomplete from the `sorry`, the generated-file comments, the README, and the H1 report. Nevertheless, the Lean file itself does not explicitly say `INCOMPLETE`, `SKELETON`, or `UNPROVED`; its opening comment instead gives the submission instruction “Prove EXACTLY this target.” For auditability, add an explicit source comment such as:

```lean
-- INCOMPLETE PROOF SKELETON: the target is open; `sorry` is intentional and not checker-acceptable.
```

Likewise, the reduction should carry a short comment saying it is a conditional reduction and that H1/H2 are not proved in this repository. This would prevent a reader from mistaking the accepted reduction for a solution of the original theorem.

## Local validation

Using the installed Lean toolchain (`/home/ubuntu/.elan/bin/lake`) from the pinned formal-conjectures checkout:

- Direct Lean compilation of the checked reduction: **success**, with only missing module-docstring warnings.
- Direct Lean compilation of the proof skeleton: **success with a `sorry` warning**, which is expected for ordinary Lean but not sufficient for the project checker.
- Official `tools/check.sh` on the reduction: **accepted**, with only `propext`, `Classical.choice`, and `Quot.sound` reported.
- Official `tools/check.sh` on the proof skeleton: **rejected**, because lint forbids `sorry`.

The first checker attempt without `/home/ubuntu/.elan/bin` on `PATH` reported a tooling fault (`lake: No such file or directory`); rerunning with the installed elan binaries on `PATH` produced the definitive results above.

## Critical issues

1. **The reduction is conditional, not a proof.** Neither H1 nor H2 is established, and the original target remains open.
2. **H2 is directionally/mathematically problematic.** It asks the benchmark `n / sqrt(log n)` to be little-o of ordinary minimal distinct distances, while the known grid construction gives the latter at `O(n / sqrt(log n))`; with eventual positivity these comparisons are incompatible. Do not present H1 and H2 as two plausible independent steps.
3. **The proof skeleton is checker-rejected.** Its `sorry` is intentional but forbidden for a completed proof.
4. **The skeleton is not explicitly labeled incomplete in-source.** Readers could mistake the generated target file for a proof artifact rather than a placeholder.
5. **Minor documentation warning.** The reduction lacks a Lean module docstring; direct Lean reports this as a warning.

## Recommendations

1. Keep the reduction as a formally valid conditional/transitivity artifact, but revise README and H1-plan wording from “two independent steps” to “a conditional implication whose second premise is not a viable known route.”
2. Replace or remove H2 in future research planning. A sound decomposition should compare the cross-distance minimum directly to the ordinary distinct-distance minimum, or use an intermediate scale with inequalities compatible with known `O` bounds.
3. Add an explicit `INCOMPLETE PROOF SKELETON` comment to the proof file and state that `sorry` is intentional and checker-rejected until a genuine proof exists.
4. Add a module docstring to the reduction describing its hypotheses, exact target, and conditional status.
5. Preserve the exact target and current import; these portions are correct.
6. Keep the checker verdict attached to the reduction only: “kernel accepted” means the implication compiles with permitted foundational axioms, not that Erdős Problem 661 has been solved.

## Final status

**Reduction:** structurally correct and checker-accepted as a conditional theorem.  
**Proof skeleton:** exact-target placeholder; incomplete and checker-rejected due to `sorry`.  
**Project theorem:** remains open; no completed proof is present.
