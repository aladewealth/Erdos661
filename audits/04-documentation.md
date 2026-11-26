# Documentation audit: Erdős Problem 661 — little-o distinct distances

**Audit ID:** `erdos661-documentation-004`  
**Scope:** `README.md`, `H1-literature-and-Lean-plan.md`, supplied Lean artifacts, problem brief, and repository file tree.  
**Audience:** readers discovering the project through a public repository who may not know Lean, Mathlib asymptotics, or the distinction between a conditional reduction and a solved theorem.

## Overall assessment

The documentation is unusually careful about the central status: the planar little-o question is open, the proof file still contains `sorry`, and the checked reduction is only an implication. The H1 report also explains the important `O` versus little-`o` distinction and gives a useful roadmap for future formalization.

The main public-facing risk is that the README currently presents H1 and H2 as “two independent steps” and then describes their transitivity as if it were a meaningful decomposition. The reduction is kernel-checked as a conditional Lean theorem, but H2 asks for

```lean
n / sqrt(log n) =o minimalDistinctDistances (2*n)
```

while the documented square-grid construction gives the ordinary distinct-distance function an `O(n / sqrt(log n))` upper bound. With the relevant functions eventually positive, these comparisons point in incompatible directions. The documentation must therefore say that the reduction is formally valid but not a viable research decomposition as currently stated. It must not imply that the project has proved, nearly proved, or reduced the open theorem to two plausible missing lemmas.

## Critical issues

1. **The README misframes H1 and H2 as independent research steps.** H1 is the substantive open cross-distance assertion. H2 is a sufficient premise for transitivity, but its direction is incompatible with the known grid-scale upper bound for ordinary distinct distances. Replace “two independent steps” with “a conditional transitivity lemma” and explain that H2 is not established and is not a credible route in its current direction.

2. **The status badge/wording needs a single explicit status taxonomy.** “Checked result” can be read as “the problem is solved,” especially by non-Lean readers. Use labels such as `Problem: OPEN`, `Reduction: CHECKED (conditional)`, `H1: OPEN`, `H2: UNPROVED / directionally problematic`, and `Proof skeleton: INCOMPLETE (contains sorry)`. Keep the checker verdict attached only to the reduction theorem.

3. **The documentation does not clearly separate checked facts from interpretation and plans.** The H1 report mixes source-backed historical claims, mathematical inferences, proposed Lean APIs, and speculative candidate constructions under one narrative. Add explicit sections or callouts: “Checked in this repository,” “Source-backed background,” “Mathematical interpretation,” “Proposed formalization plan,” and “Speculative research directions.” Mark every claim about a future proof as a plan, not a result.

4. **H1/H2 are not introduced in reader-friendly terms before their Lean definitions.** The report defines H1, but H2 appears mainly in the reduction and conclusion. A public reader needs a compact glossary: `F_cross(n)` is the minimum number of distances between two disjoint `n`-point planar sets; `f(2n)` is the minimum number of distances among `2n` planar points; H1 compares `F_cross(n)` with the grid benchmark; H2 compares that benchmark with `f(2n)`. Explicitly state the indexing convention, since the official source writes `F(2n)` while Lean’s `minimalCrossDistances n` uses `n` as the size of each side.

5. **The file tree has no landing-page navigation or artifact-status map.** The README lists only three directories and omits `audits/`, `reductions/`, and `H1-literature-and-Lean-plan.md`. A new reader cannot immediately tell which file is the exact target, which is the accepted conditional reduction, which is an incomplete skeleton, which is scratch work, and which reports are audits. Add a “Repository map” table with status and intended audience for every top-level file/directory.

6. **The upstream `grid_upper_bound` status needs careful wording.** The formal source categorizes it as a solved variant, but the cited source body is still `by sorry`; it is not a locally verified completed Lean proof in this repository. Documentation should call it a documented/classical mathematical bound or an upstream declaration, not a formally proved dependency.

## Detailed findings

### README.md

**What works:**

- It opens with the exact Lean target and links to the reduction.
- It plainly says the original target is open.
- It correctly says that H1 and the other hypotheses are not proved and that the original theorem remains open.
- It gives the checker’s axiom report without claiming that the axiom report proves the mathematical statement.

**Required changes:**

- Rename `## Checked result` to `## Current status` or `## Checked artifact (conditional only)`.
- Add a prominent status block near the top, for example:

  ```text
  Problem 661: OPEN
  Completed theorem here: only H1 → H2 → target (kernel-checked)
  H1: open and unproved
  H2: unproved; current direction conflicts with the known grid upper-bound scale
  Original proof skeleton: incomplete (`sorry`)
  ```

- Replace “It reduces the target to two independent steps” with wording that identifies the exact logical content and its limitation:

  > “It proves a conditional transitivity lemma: if H1 and H2 hold, then the target follows. Neither premise is proved here. Moreover, H2 is not a viable decomposition as currently written because its comparison direction conflicts with the known grid-scale upper bound for ordinary distinct distances.”

- Explain H1 and H2 in prose and give them stable names before showing Lean. Use one notation convention throughout, preferably `F_cross(n)` for two disjoint `n`-point sets and `f(2n)` for ordinary distances among `2n` points.
- Add links to the H1 report, the exact proof skeleton, the problem brief, and all audit reports. Link the reduction, but label it “checked conditional reduction,” not “proof.”
- Replace the final push/credential sentence with a neutral project-history note or move it to a `Development notes` section. It is not useful status information for most public readers and distracts from the mathematical state.
- Add a short verification/reproduction section stating what was checked, by which checker, and what was not checked. Distinguish ordinary Lean compilation of a file containing `sorry` from acceptance by the project checker.

### H1-literature-and-Lean-plan.md

**What works:**

- The report gives a useful informal explanation of cross-distances.
- It clearly explains why a grid gives only `O`, not little-`o`.
- It correctly warns that steps 1–5 would be infrastructure rather than a solution of H1.
- It provides a staged plan and marks candidate directions as ideas requiring proof.

**Required changes:**

- Add a front-matter status note: “Research note, not a proof; H1 remains open; the H2 reduction is conditional and currently directionally problematic.”
- Add a dedicated `H1 and H2 at a glance` section immediately after the exact target. Include a table with columns `Name`, `Lean proposition`, `Informal meaning`, `Status`, and `Caveat`.
- Separate source-backed assertions from the author’s analysis. For example, label the official problem status, Formal Conjectures declarations, and cited bounds as `Checked sources`; label the incompatibility of H2 with the grid benchmark as `Mathematical consequence/analysis`; label the proposed lemmas and candidate constructions as `Plan` or `Speculation`.
- Correct the source characterization “Guth and Katz’s survey” to “Guth and Katz’s paper.” Attribute the sharper grid asymptotic to that paper and describe Erdős 1946 more narrowly as an upper-bound construction unless a source supporting a stronger claim is added.
- Avoid saying the upstream `grid_upper_bound` is proved in Lean. The upstream declaration is still `by sorry` in the pinned source.
- Make the factor-of-two convention explicit at every transition between `F(2n)` in the official notation and `minimalCrossDistances n` in Lean.
- Move the prize discussion into a short `Administrative context` subsection and state that a prize listing is not evidence of truth or proof.
- Mark the `R^4` Lenz discussion as an ancillary higher-dimensional aside; it does not support the planar claim.
- Add “Not a result” labels to the candidate-direction and Lean-plan sections so readers do not mistake pseudocode or proposed lemmas for checked declarations.

## Recommended repository navigation

Add this table to the README:

| Path | Purpose | Status |
|---|---|---|
| `README.md` | Public landing page, exact target, current status, navigation | Maintained overview |
| `H1-literature-and-Lean-plan.md` | Literature context, H1/H2 explanation, and proposed formalization plan | Research note; not a proof |
| `reductions/*.R1.lean` | Conditional reduction accepted by the checker | Checked implication only |
| `proofs/*.lean` | Exact target generated as a proof skeleton | Incomplete; contains `sorry` |
| `scratch/*.lean` | Local experiments and inspection commands | Exploratory; never submitted |
| `briefs/*.txt` | Original task/target brief | Historical input; not a result |
| `audits/*.md` | Independent mathematics, Lean, source, and documentation reviews | Review records |

Also add a small “Read this first” sequence:

1. Read the status block in `README.md`.
2. Read the exact target and notation glossary.
3. Open the checked reduction to see the conditional theorem.
4. Read the H1 report for mathematical context and plans.
5. Treat `proofs/` and `scratch/` as incomplete/development artifacts.

## Recommended status and badge wording

If badges are desired, prefer badges that describe repository state rather than suggesting theorem correctness:

```markdown
![Problem status: open](https://img.shields.io/badge/problem-open-red)
![Reduction: kernel checked](https://img.shields.io/badge/reduction-kernel--checked-blue)
![Proof status: incomplete](https://img.shields.io/badge/proof-incomplete-lightgrey)
```

These should be accompanied by text, not used alone. Avoid badges such as `build: passing`, `solved`, `verified theorem`, or `formalized proof` unless they refer to a reproducible CI job or an actually completed target proof. A checker badge must link to the exact reduction artifact and say `conditional reduction`, because “kernel checked” does not mean that H1, H2, or Problem 661 has been proved.

## Fact-versus-conjecture labeling scheme

Use these labels consistently throughout the two public documents:

- **Checked here:** claims directly established by the local Lean artifact or repository inspection, such as `main : H1 → H2 → target` and the checker verdict.
- **Checked source:** claims supported by the linked official problem page, pinned Formal Conjectures source, or cited paper.
- **Mathematical consequence:** an inference drawn from checked estimates, such as the incompatibility of current H2 with the grid upper-bound scale.
- **Open conjecture:** H1 and the original Problem 661 target.
- **Plan:** proposed Lean lemmas, interfaces, and staged work.
- **Speculation:** candidate configurations or research directions not yet supported by a proof.
- **Incomplete artifact:** the proof skeleton containing `sorry` and scratch files.

A short legend near the beginning of the README would make the repository legible to readers who are not familiar with Lean workflows.

## Prioritized action list

1. Correct the README’s “two independent steps” framing and surface the H2 caveat prominently.
2. Add a status block distinguishing open theorem, checked conditional reduction, unproved hypotheses, and incomplete proof skeleton.
3. Add H1/H2 glossary and fix the `F(2n)` versus `minimalCrossDistances n` indexing convention.
4. Add complete repository-tree navigation, including audits, reduction, proof skeleton, and scratch status.
5. Add explicit checked/source/analysis/plan/speculation labels to the README and H1 report.
6. Correct attribution and upstream-proof wording in the H1 report, especially “Guth and Katz’s paper” and the `by sorry` status of upstream declarations.
7. Add reproducibility links/instructions for the checked reduction and clearly distinguish checker acceptance from ordinary Lean compilation with `sorry`.
8. Consider status badges only after the wording above is in place; badges must say `open`, `conditional reduction`, and `incomplete`, not `solved`.

## Final verdict

The documentation is fundamentally honest but currently overstates the usefulness of the reduction and under-specifies the repository’s artifact statuses. The highest-priority change is to present the accepted file as a **kernel-checked conditional implication**, not as a two-step solution path. Once H2’s mathematical caveat, the notation glossary, and the repository map are made prominent, the project will be much safer and clearer for a public online audience.
