# Source and citation audit: Erdős Problem 661

## Scope and verdict

This audit checks the literature and citation claims in `README.md` and `H1-literature-and-Lean-plan.md` against the official Problem 661 page, the pinned Formal Conjectures source, Guth–Katz, Erdős’s 1946 paper, the Prize Problem Ledger, and the historical/reference metadata exposed by those sources. The mathematical status is represented conservatively: the planar little-o question is still presented as open, while the square-grid comparison is an upper-bound construction and not a solution.

The most important correction is attribution. Guth–Katz explicitly states that a square grid of `N` points determines `~ N/sqrt(log N)` distances and that Erdős conjectured the matching lower bound; Erdős 1946 itself proves the needed upper bound for the ordinary distinct-distance function using integer-coordinate points and a sum-of-two-squares counting estimate. Thus the report should not attribute the asymptotic equivalence, or the cross-distance problem, directly to the 1946 paper without qualification.

## Claim-by-claim findings

### 1. Problem statement, openness, and indexing

The README’s statement that the original target is an open problem is supportable, but it should be tied to current source evidence rather than left uncited. The official page gives the exact question, lists no proof exposition and zero proof claims, and was last edited 11 January 2026 [1]. The pinned Lean source labels both the ordinary little-o theorem and the cross-distance little-o variant `research open` [2]. Recommended wording:

> “Problem 661 is currently recorded as open: the official page states the question and reports no proof exposition or proof claim; the pinned Formal Conjectures source labels the corresponding declarations `research open`.” [1] [2]

The README and report should distinguish the two parameterizations. The official page writes `F(2n)` for the minimum cross-distance count on two sets of `n` points each, while the Lean definition `minimalCrossDistances X n` is indexed by `n` points on each side. Therefore “`F(2n)`” is source notation, whereas the Lean function is naturally `F(n)` if `n` means the size of each side. The current H1 report mostly handles this correctly, but the phrase “equivalent formulation using `F(2n)`” should explicitly say “the page’s notation” to avoid suggesting that the Lean function has the same argument convention.

Recommended wording:

> “In the official page’s notation, `F(2n)` counts cross-distances for two disjoint `n`-point sets; in Formal Conjectures this is represented by `minimalCrossDistances ℝ² n`, whose argument is the size of each side.” [1] [2]

The official page does state the comparison question `F=o(f)`, but it does not itself define the Lean names or prove the inequality `F(n) ≤ f(2n)`. That inequality is a separate elementary theorem in the formal source. Cite the formal theorem for the latter, not the official page alone [2].

### 2. Formal Conjectures source and what it establishes

The report accurately says that the upstream file contains the research-open theorem, the `grid_upper_bound` variant, and the textbook inequality. The source also contains the exact bibliography: Erdős–Pach (1990), three Erdős survey/problem references from 1992 and 1997, and Erdős (1946) [2]. It is better to say “the pinned Formal Conjectures source records these references” than “the official page lists them,” because the rendered official page currently displays the reference labels but not working bibliographic links.

Recommended wording:

> “The pinned Formal Conjectures file records Erdős–Pach (1990), Erdős’s 1992 and 1997 problem collections, and Erdős (1946) as references; it formalizes the open little-o statements and records the grid upper bound as a separate solved variant, but the latter declaration remains `sorry` in the source.” [2]

Do not describe the `grid_upper_bound` declaration as a proved Lean theorem merely because it has category `research solved`: in the cited revision its body is `by sorry`. The README correctly describes only the locally checked reduction as kernel-accepted; it should avoid implying that the upstream grid variant has already been formally proved.

### 3. Guth–Katz and the grid benchmark

The H1 report’s main historical paragraph is substantially correct, with two precision changes. Guth–Katz says: (i) Erdős checked that a square grid gives `~ N/sqrt(log N)` distinct distances; (ii) Erdős conjectured every `N`-point planar set gives at least a constant multiple of that scale; and (iii) their Theorem 1.1 proves at least a constant multiple of `N/log N` [3]. “Sharp exponent” is acceptable only with an explicit qualification: the result has the sharp polynomial exponent but leaves a logarithmic gap from the conjectured `N/sqrt(log N)` bound.

Recommended wording:

> “Guth and Katz state that Erdős’s square-grid example has `~N/sqrt(log N)` distinct distances and that Erdős conjectured the same scale as a universal lower bound. Their theorem proves `D(P) ≥ cN/log N`, which has the sharp linear polynomial exponent but does not reach the conjectured `N/sqrt(log N)` scale.” [3]

Avoid saying that Guth–Katz is a “survey” unless the intended citation is a separate expository survey. The cited item is the research paper *On the Erdős distinct distance problem in the plane* (arXiv:1011.4105v3; later Annals publication), not a survey. Replace “Guth and Katz’s survey” in H1 lines 38–44 with “Guth and Katz’s paper.”

The H1 report’s statement that a grid split gives an `O` bound for cross-distances is mathematically valid, but it is an immediate subset argument, not a result proved in Guth–Katz or Erdős 1946 specifically for cross-distances. Cite the formal source’s `grid_upper_bound` docstring for the exact split argument, while citing Guth–Katz or Erdős 1946 for the ordinary grid count [2] [3] [4].

### 4. Erdős 1946: upper bound, not asymptotic equivalence and not Problem 661

The 1946 paper defines the ordinary function `f(n)` for the minimum number of distances determined by `n` planar points. Its Theorem 1 gives a lower bound of order `sqrt(n)` and an upper bound of the form `c n/(log n)^{1/2}`. The upper-bound construction uses integer-coordinate points and the fact that the number of integers up to the relevant range representable as a sum of two squares is bounded by the same scale [4]. It does not formulate the two-set cross-distance problem in the cited passage, and it does not by itself establish an asymptotic `~` statement.

Accordingly, H1 line 32 (“Erdős observed that a square grid with `N` points determines asymptotically on the order of ...”) is too loose if the citation is meant to be [4]. “On the order of” can mean either a two-sided `Theta` claim or merely a one-sided `O` claim. Use Guth–Katz for the `~` statement, and use Erdős 1946 for the upper-bound construction.

Recommended wording for the report:

> “Erdős’s 1946 paper gives an upper-bound construction for the ordinary distinct-distance function: an integer grid yields `f(N) = O(N/sqrt(log N))` via the sum-of-two-squares count. Guth–Katz later summarize the grid count more precisely as `~N/sqrt(log N)`.” [3] [4]

Recommended wording for the README’s likely intended claim:

> “The classical square-grid construction gives the comparison scale `O(N/sqrt(log N))` for ordinary distinct distances; Guth–Katz state the sharper asymptotic `~N/sqrt(log N)` for the grid.” [3] [4]

The H1 line 52 currently says “The number of represented values ... is of order `N/sqrt(log N)`, up to the classical number-theoretic constant and boundary effects.” This is an unsupported mixture of sources. Replace it with the explicit one-sided statement from Erdős 1946 unless a full Landau–Ramanujan citation is added. The current cited references do not document the “classical number-theoretic constant” or boundary-effect analysis.

### 5. Little-o versus big-O

The report’s distinction at lines 46 and 66–72 is correct and should be retained. A grid construction gives `F(n)=O(n/sqrt(log n))`; it does not imply `F(n)=o(n/sqrt(log n))`. To avoid overclaiming, write “the cited sources provide the grid-scale `O` upper bound and do not provide the required little-o improvement” rather than “the known grid construction therefore does not prove H1” as if this were a literature theorem. The latter is logically true, but the former makes clear that this is an inference from the estimates.

Recommended wording:

> “Splitting a `2n`-point grid into two disjoint `n`-point sets gives only `F(n)=O(n/sqrt(log n))`, because every cross-distance occurs among the grid’s ordinary distances. This does not imply the strict little-o statement, which requires the normalized ratio to tend to zero.” [2] [3] [4]

### 6. Prize ledger and reward language

The Prize Problem Ledger records a top-listed reward of `$50`, attributes the offer to “Paul Erdős / Combinatorics Foundation,” calls the problem “Verified open,” and states that a solution must appear in a reputable journal and that claims are administered by the Combinatorics Foundation; it also says the ledger does not administer awards or guarantee payment [5]. This supports the existence of a current ledger record, not an independently verified historical proof of the original offer.

The H1 wording “the current prize ledger independently marks Erdős Problem 661 as open and verified, with the historical `$50` offer attributed to Paul Erdős / the Combinatorics Foundation” should be softened. “Independently” and “historical” overstate what the ledger page establishes, especially because its “Open since” field is `Unknown` and its evidence is the canonical problem page plus rules.

Recommended wording:

> “The Prize Problem Ledger currently records Problem 661 as a verified-open Erdős conjecture with a top-listed `$50` reward attributed to Paul Erdős / the Combinatorics Foundation. The ledger is a secondary catalog; it directs readers to the official problem page and rules, and it does not itself administer or guarantee payment.” [5]

The problem brief’s wording “claimable by your owner under its rules” and “this site pays nothing itself” is operational task text, not mathematical or historical evidence. It should not be used as a citation in the literature report.

### 7. Historical references and Lenz aside

The formal source and official page both mention the Lenz observation in `R^4` using two orthogonal circles, and the formal source gives the radius `1/sqrt(2)` construction [1] [2]. This is ancillary and does not support any planar claim. If retained in H1, label it explicitly as the source’s higher-dimensional aside rather than as evidence about the planar open problem.

The Formal Conjectures bibliography’s entries for Erdős–Pach and the 1992/1997 works are acceptable as metadata, but the current report does not inspect or quote those works. Do not call them “primary references” for a specific historical assertion unless the assertion is checked in the cited work. Safer wording:

> “The official and formal sources point to Erdős–Pach (1990) and Erdős’s 1992/1997 problem collections as historical references for Problem 661; this report uses them as bibliography pointers, not as independently verified evidence for a particular bound.” [1] [2]

## Recommended reference list

Use the following references in the report, with citations placed next to the claims they support:

[1]: https://www.erdosproblems.com/661 "Erdős Problem #661 — official problem page"
[2]: https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/661.lean "Formal Conjectures, pinned Erdős Problem 661 source"
[3]: https://arxiv.org/html/1011.4105v3 "Guth and Katz, On the Erdős distinct distance problem in the plane"
[4]: https://www.cs.umd.edu/~gasarch/TOPICS/erdos_dist/erdos.pdf "Erdős, On Sets of Distances of n Points, American Mathematical Monthly 53 (1946), 248–250"
[5]: https://prizeproblems.org/problems/015/ "Prize Problem Ledger, PPL 015: Erdős Problem #661"

## Action list

1. Replace “Guth and Katz’s survey” with “Guth and Katz’s paper.”
2. Attribute the grid `~N/sqrt(log N)` asymptotic to Guth–Katz, not directly to Erdős 1946.
3. Describe Erdős 1946 as giving the ordinary grid `O(N/sqrt(log N))` upper bound via sums of two squares; do not claim that it formulates the cross-distance problem.
4. Clarify the `F(2n)` source notation versus the Lean argument `minimalCrossDistances ... n`.
5. Cite the formal source for the split/subset inequality and for the exact Lean definitions; cite the official page for the authoritative problem wording and current proof-status metadata.
6. Replace “historical `$50` offer” and “independently marks” with the narrower Prize Ledger wording above.
7. Avoid claiming that the upstream `grid_upper_bound` is formally proved in Lean: the cited revision labels it solved but its body remains `by sorry`.
8. Remove or qualify “classical number-theoretic constant and boundary effects” unless a Landau–Ramanujan source is added.
