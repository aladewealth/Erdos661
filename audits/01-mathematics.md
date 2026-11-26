# Mathematical audit: Erdős Problem 661 — little-o distinct distances

**Audit ID:** `erdos661-mathematics-001`  
**Date:** 2026-11-26  
**Scope:** README, H1 literature/Lean plan, checked reduction, proof skeleton, and original brief.

## Overall conclusion

The project is honest about the central fact: the little-o target is an open research problem, and the proof skeleton containing `sorry` is not a proof. The README and most of the H1 report correctly distinguish a grid-derived `O(n / sqrt(log n))` upper bound from the strictly stronger `o(n / sqrt(log n))` claim. The exact Lean target and its `research open` classification agree with the official Erdős Problems entry and with the formal-conjectures source [1] [2].

There is, however, one critical mathematical flaw in the claimed reduction strategy. The checked theorem `main : H1 -> H2 -> target` is logically valid by transitivity of little-o, but the proposed H2,

```lean
(n : ℝ) / (n : ℝ).log.sqrt =o[atTop]
  (minimalDistinctDistances (EuclideanSpace ℝ (Fin 2)) (2 * n) : ℝ)
```

is incompatible with the known square-grid upper bound for ordinary distinct distances. The grid gives `f(2n) = O(n / sqrt(log n))`; H2 asks for the benchmark to be little-o of `f(2n)`. For eventually positive functions, those two statements cannot both hold. Thus the reduction is a formally valid implication with an impossible or at least mathematically untenable second premise, not a meaningful decomposition of Problem 661 into two plausible independent subproblems.

## Findings by artifact

### README

The README states the exact target as

```lean
(fun n => (minimalCrossDistances ℝ² n : ℝ)) =o[atTop]
  (fun n => (minimalDistinctDistances ℝ² (2 * n) : ℝ))
```

This matches the formal-conjectures declaration [2] and the informal formulation on the official problem page: choose two disjoint `n`-point sets in the plane and ask whether the number of cross-distances is little-o of the minimum number of distances determined by `2n` points [1]. The README is also correct to say that the reduction does not prove H1 and therefore does not solve the original theorem.

The sentence saying that the reduction consists of “two independent steps” should be changed. H1 is a substantive open assertion. H2 is not an independent growth fact that can reasonably be combined with the grid scale: it points in the wrong direction relative to the established grid upper bound for `f(2n)`. The README should explicitly call H2 a formally sufficient but mathematically incompatible premise, or remove this decomposition and retain only the direct logical observation that H1 plus H2 would imply the target.

The phrase “kernel-checked reduction accepted” is appropriately limited if it refers only to the displayed implication. It must not be read as evidence that either H1, H2, or the original target has been proved. The listed axioms (`propext`, `Classical.choice`, `Quot.sound`) are ordinary foundational dependencies and do not change that distinction.

### H1 literature and Lean plan

The formal definition of H1 is accurate:

\[
F(n)=o\left(\frac{n}{\sqrt{\log n}}\right),
\]

where `F(n)` is the minimum number of distances between two disjoint `n`-point planar sets. The official source asks exactly whether such configurations exist for all sufficiently large `n` with `o(n/sqrt(log n))` cross-distances [1]. The formal source labels the corresponding theorem `research open` [2]. The prize ledger independently records the problem as a “verified open” Erdős conjecture [3]. On the evidence checked here, the report is correct to identify H1 as open and not merely as a missing Lean lemma.

The report's treatment of `O` versus little-o is mathematically correct. In Mathlib, `f =o[l] g` means that the norm of `f` is eventually bounded by every positive constant multiple of the norm of `g`; informally, the ratio tends to zero when division is legitimate [4]. By contrast, `f =O[l] g` permits one fixed constant. Consequently, a grid construction giving `F(n)=O(n/sqrt(log n))` does not prove `F(n)=o(n/sqrt(log n))`. A nonzero limiting constant is allowed by `O` and forbidden by little-o.

The report is also correct that the square grid supplies the classical benchmark. Guth and Katz state that a square grid with `N` points determines asymptotically `N/sqrt(log N)` distinct distances, and prove the lower bound `cN/log N` for every planar `N`-point set [5]. The official Problem 89 page gives the same summary: the square grid shows the `N/sqrt(log N)` scale is best possible as a general upper benchmark, while Guth–Katz prove the lower bound of order `N/log N` [6].

There is a notation issue that should be corrected for clarity. The official page writes the cross-distance function as `F(2n)` when the two sides each contain `n` points, while the formalization defines `minimalCrossDistances n` for `n` points on each side and compares it with `minimalDistinctDistances (2*n)`. The report alternates between `F(n)` and `F(2n)`. This is harmless if explicitly declared, but it can create a false factor-of-two discrepancy. Use one convention throughout: for example, define `F_cross(n)` for `n+n` points and write the target as `F_cross(n)=o(f(2n))`.

The report's discussion of the direct Lean route is reasonable as an implementation plan, but it should not suggest that proving a grid `O` estimate advances H1 beyond infrastructure. The report does state this limitation near the end, and that caveat should be retained prominently.

### Checked reduction

The line

```lean
exact h1.trans h2
```

is the correct use of transitivity: if `F =o g` and `g =o f`, then `F =o f`. Thus the Lean theorem is logically sound as an implication, assuming the definitions elaborate as shown.

The issue is the content of H2. Let

\[
g(n)=n/\sqrt{\log n},\qquad f(n)=\text{minimalDistinctDistances}(2n).
\]

The square-grid construction gives `f(n)=O(g(n))` after harmless reindexing. The formal source explicitly documents this grid benchmark for ordinary distinct distances and separately records the cross-distance `O` bound [2]; the official Problem 89 page confirms the ordinary grid upper scale [6]. For `n` large enough, `f(n)` is positive because a set of at least two distinct planar points determines at least one nonzero distance. If H2 held, then `g=o(f)`, which implies `g=O(f)` and, in the usual positive-function interpretation, `g/f -> 0`. But `f=O(g)` gives `g/f` bounded below by a positive constant whenever `f>0`. This is a contradiction.

Accordingly, H2 should not be presented as a genuine missing theorem. It is the wrong comparison direction for the ordinary distinct-distance benchmark. The checked reduction remains a valid conditional theorem, but its second premise is ruled out by the known `O` upper bound (subject only to formalizing the elementary positivity and reindexing details).

This does not show that the original Problem 661 target is false. The target compares the smaller cross-distance minimum directly with `f(2n)`. It may still be true even though neither intermediate scale can be inserted as `g=o(f)`. A valid reduction would need a different intermediate function or a direct comparison that preserves the direction of the known inequalities.

### Proof skeleton

The proof skeleton consists of the exact theorem target followed by `sorry`. It is therefore an unproved placeholder, not a result. This is consistent with the brief's instruction to prove exactly the target and with the open status recorded by the official source. No claim in the README should imply that this file contains a completed solution.

### Original brief

The brief accurately reproduces the informal problem, including the requirement that all `2n` points be distinct through the two disjoint `n`-point sets. It correctly states the exact Lean target and identifies the upstream theorem as open. The warning that upstream `erdos_661`, `grid_upper_bound`, and `lenz` remain `sorry` is important and should be preserved.

The brief's prize language is appropriately qualified by “under its rules.” The existence of a $50 offer is not evidence for truth, proof, or solvability; it is administrative context only. The official problem page says there are no proof expositions and no proof claims as of its last edit [1], which supports the project's conservative status language.

## Critical issues

1. **H2 is mathematically incompatible with the grid benchmark.** The condition `g=o(f)` conflicts with the known ordinary distinct-distance upper bound `f=O(g)` for eventually positive `f` and `g`. The reduction should not call H1 and H2 independent research steps.
2. **The conditional reduction must not be described as progress toward a viable proof unless H2 is replaced.** Kernel acceptance of `H1 -> H2 -> target` proves only transitivity, not either hypothesis and not the target.
3. **Indexing notation is inconsistent.** The official convention “`F(2n)` for two groups of `n` points” and the Lean convention `minimalCrossDistances n` should be reconciled explicitly.
4. **The known grid statement should be qualified as an `O`/asymptotic benchmark, not as evidence for little-o.** The project mostly does this correctly; the same qualification must apply wherever the reduction is summarized.

## Recommendations

1. Replace the “two independent steps” wording in the README and H1 report with: “The file proves a conditional transitivity lemma. H1 is open; H2 is a formally sufficient but directionally incompatible premise in view of the grid upper bound, so this is not a viable decomposition.”
2. Remove H2 from the suggested research plan, or replace it with a logically compatible comparison. A useful future reduction should compare `minimalCrossDistances` directly with `minimalDistinctDistances`, rather than requiring the grid benchmark to be little-o of the latter.
3. State one indexing convention throughout, preferably `F_cross(n)` for two disjoint `n`-point sets and `f(2n)` for ordinary distances among `2n` points.
4. Keep the explicit status labels: H1 and the original target are open; the proof skeleton is incomplete; the checked reduction is not a proof of the open theorem.
5. Preserve the `O` versus little-o explanation, with a short formal reminder that `O` allows a fixed constant while little-o requires arbitrarily small constants / a vanishing normalized ratio.
6. Treat the prize offer as contextual metadata only, not as evidence of a mathematical result.

## References

[1]: https://www.erdosproblems.com/661 "Erdős Problem #661 — official problem page"

[2]: https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/661.lean "FormalConjectures Lean source for Erdős Problem 661"

[3]: https://prizeproblems.org/problems/015/ "Prize Problem Ledger — Erdős Problem #661"

[4]: https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Asymptotics/Defs.html "Mathlib asymptotics definitions"

[5]: https://annals.math.princeton.edu/wp-content/uploads/annals-v181-n1-p02-p.pdf "Guth and Katz, On the Erdős distinct distances problem in the plane"

[6]: https://www.erdosproblems.com/89 "Erdős Problem #89 — ordinary distinct distances"
