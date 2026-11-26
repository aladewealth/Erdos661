# Hypothesis H1 — literature review and Lean 4 plan

> **Status:** Research note, not a proof. H1 and the original Erdős 661 target remain open. The repository’s current H2 reduction is conditional and directionally problematic.

## 1. Exact formal statement

```lean
def H1 : Prop :=
  (fun n : ℕ =>
    (Erdos661.minimalCrossDistances (EuclideanSpace ℝ (Fin 2)) n : ℝ)) =o[atTop]
  (fun n => (n : ℝ) / (n : ℝ).log.sqrt)
```

Informally, let `F_cross(n)` be the minimum number of distances `dist x y` between two disjoint `n`-point subsets of the Euclidean plane. H1 asks whether

\[
F_{cross}(n)=o\left(\frac{n}{\sqrt{\log n}}\right).
\]

The official source often writes this as `F(2n)`, because the two sides together contain `2n` points. Lean’s `minimalCrossDistances X n` takes `n` to be the cardinality of each side. This note uses `F_cross(n)` for the Lean quantity and `f(2n)` for the ordinary minimum over `2n` points.

| Item | Lean proposition | Informal meaning | Status | Caveat |
|---|---|---|---|---|
| H1 | `minimalCrossDistances =o n / sqrt(log n)` | A cross-distance construction beats the grid scale by a vanishing factor | **OPEN** | No proof is supplied |
| H2 | `n / sqrt(log n) =o minimalDistinctDistances (2*n)` | The benchmark is little-o of the ordinary minimum | **UNPROVED / directionally problematic** | Conflicts with the known grid-scale upper-bound direction under eventual positivity |
| Reduction | `H1 → H2 → target` | Little-o transitivity | **CHECKED CONDITIONAL IMPLICATION** | Does not prove either premise or the target |

## 2. Checked sources

The official Erdős Problems entry asks whether two `n`-point planar sets can have `o(n / sqrt(log n))` cross-distances, records the equivalent `F(2n)`/`f(2n)` formulation, and currently lists no proof exposition or proof claim [1].

The pinned Formal Conjectures source gives the exact Lean definitions of `crossDistanceSet` and `minimalCrossDistances`, declares H1 as a research-open theorem, and proves the elementary comparison

```lean
minimalCrossDistances ℝ² n ≤ minimalDistinctDistances ℝ² (2 * n)
```

by splitting a minimizing `2n`-point set into two halves [2]. The same source labels a grid upper-bound declaration as solved, but its pinned body is still `by sorry`; it is not a completed Lean dependency.

Guth and Katz’s paper states the historical square-grid scale `~ N / sqrt(log N)` and proves a general lower bound `≫ N / log N` for ordinary planar distinct distances [3]. Erdős’s 1946 paper is the original source for the classical ordinary distinct-distance construction and its `O(N / sqrt(log N))` scale [4]. Neither source proves the cross-distance little-o assertion H1.

The Prize Problem Ledger records a verified-open catalog entry and a listed `$50` reward [5]. That ledger is administrative context; it does not prove the theorem or independently establish payment eligibility.

## 3. Why the square-grid proof stops at `O`

A square grid with approximately `N` points has distances whose squared values are represented by sums of two squares. The classical construction gives an ordinary distinct-distance count on the scale

\[
O\left(\frac{N}{\sqrt{\log N}}\right),
\]

and the Guth–Katz discussion records the corresponding sharper grid asymptotic scale [3]. Splitting a grid into two disjoint halves gives the same `O` scale for `F_cross(n)`.

That is not H1. An estimate

\[
F_{cross}(n)=O\left(\frac{n}{\sqrt{\log n}}\right)
\]

allows a nonzero limiting constant. H1 requires the normalized ratio to tend to zero. A new construction or a new asymptotic counting argument is needed.

## 4. Important correction to the current reduction

The checked reduction currently uses:

```lean
def H2 : Prop :=
  (fun n : ℕ => (n : ℝ) / (n : ℝ).log.sqrt) =o[atTop]
  (fun n : ℕ =>
    (minimalDistinctDistances (EuclideanSpace ℝ (Fin 2)) (2 * n) : ℝ))
```

The composition

```lean
exact h1.trans h2
```

is formally valid. However, H2 is not a credible independent research step as written. The ordinary minimum has a square-grid upper bound of `O(n / sqrt(log n))`. For eventually positive functions, asking the same benchmark to be little-o of a function bounded above by that benchmark points in the incompatible direction.

**Not a result:** the checked reduction does not establish H2, does not establish H1, and does not establish Problem 661. It should be treated as a historical conditional artifact, not as a viable two-step solution plan.

A future reduction should compare `minimalCrossDistances` directly with `minimalDistinctDistances`, or use an intermediate scale whose asymptotic inequalities are compatible with known bounds.

## 5. Lean proof architecture for H1

A direct proof should use the infimum definition of `minimalCrossDistances` and construct explicit finite configurations. The central interface would look like:

```lean
lemma cross_config_le (n : ℕ) :
    ∃ A B : Finset (EuclideanSpace ℝ (Fin 2)),
      A.card = n ∧ B.card = n ∧ Disjoint A B ∧
      ((A ×ˢ B).image (fun p => dist p.1 p.2)).card ≤ g n := by
  ...
```

Then the definition gives a pointwise bound:

```lean
have hmin :
    minimalCrossDistances (EuclideanSpace ℝ (Fin 2)) n ≤ g n := by
  exact Nat.sInf_le ⟨A, B, hA, hB, hdisj, hcard⟩
```

The final analytic step would require a separately proved estimate:

```lean
have hg : (fun n : ℕ => (g n : ℝ)) =o[atTop]
    (fun n : ℕ => (n : ℝ) / (n : ℝ).log.sqrt) := by
  ...
```

and then a Mathlib comparison lemma converting eventual pointwise domination by `g` plus `hg` into H1.

## 6. Formalization stages

1. Define a finite integer grid and prove its cardinality.
2. Select two disjoint subsets of size `n`.
3. Prove the Euclidean distance formula for grid points.
4. Inject cross-distances into bounded sums of two squares.
5. Formalize a finite counting bound for those sums.
6. Package the known `O` estimate as infrastructure.
7. Find and formalize a genuinely smaller-than-grid construction if H1 is to be proved.
8. Prove its little-o count and finish the asymptotic argument.

Stages 1–5 would formalize the known big-`O` benchmark. They would not solve H1 by themselves.

## 7. Candidate directions — speculation only

Possible mathematical directions include sparse lattice subsets, translated or rotated structured sets, additive-combinatorial difference sets, nonuniform grids, or multiscale configurations. The cross-distance problem is potentially easier than the ordinary problem because distances within either individual side do not count.

These are research ideas, not formal results. Any successful direction must provide an explicit family and a rigorous count of distinct Euclidean norms with a vanishing normalized ratio.

## 8. Bottom line

The honest current conclusion is:

> This project contains a kernel-checked conditional Lean implication and a literature-backed proof plan. H1, H2, and the exact planar little-o theorem remain unproved. The square-grid construction establishes only the `O` benchmark, and the current H2 premise is directionally problematic relative to that benchmark.

## References

[1]: https://www.erdosproblems.com/661 "Erdős Problem 661 — official problem page"

[2]: https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/661.lean "FormalConjectures Lean source for Erdős Problem 661"

[3]: https://arxiv.org/html/1011.4105v3 "Guth and Katz, On the Erdős distinct distance problem in the plane"

[4]: https://www.tandfonline.com/doi/pdf/10.1080/00029890.1946.11991674 "Erdős, On Sets of Distances of n Points"

[5]: https://prizeproblems.org/problems/015/ "Prize Problem Ledger entry for Erdős Problem 661"
