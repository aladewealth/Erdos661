# Repository publication-readiness and hygiene audit

**Repository:** `erdos661-little-o-distinct-distances`  
**Audit date:** 2026-11-27  
**Scope:** tracked files, Git metadata, naming, accidental secrets, generated artifacts, licensing/attribution, and self-containedness for a public reader.

## Executive assessment

The repository is a small and understandable research snapshot, but it is **not publication-ready as a reproducible public repository**. The mathematical status is communicated conservatively in `README.md`: the checked Lean file is a reduction, not a proof of the open theorem. The main hygiene blockers are repository-state completeness, missing project/build metadata, missing license, and the inclusion/description of exploratory or externally generated artifacts without a clear provenance policy.

## Findings

### 1. The working tree is not a clean publication snapshot

`git status --short --branch` reports:

```text
## main...origin/main
?? H1-literature-and-Lean-plan.md
?? audits/
```

The supplied H1 report and all audit reports are untracked. The README is tracked, but its principal supporting research report is not. A clone of the current committed `main` branch therefore does not contain the documentation that a public reader would need to interpret the reduction or audit trail. Decide explicitly whether these reports are release materials; if so, add and commit them in the intended publication change. Before release, require a clean status and verify the exact commit contents from a fresh clone.

### 2. There is no visible project/build manifest or reproducibility entry point

The tracked tree consists of the README, problem brief, one proof skeleton, one checked reduction, and one scratch Lean file. There is no visible `lakefile.lean`, `lake-manifest.json`, `lean-toolchain`, CI workflow, or documented command that rebuilds/checks the files from a fresh checkout. The reduction imports `FormalConjectures.ErdosProblems.«661»`, but the repository does not vendor or pin that dependency. A public reader cannot reproduce the claimed kernel check from this repository alone without separately obtaining a compatible upstream Lean/Mathlib/FormalConjectures environment.

Add a minimal, tested reproduction path: pin Lean and dependency revisions, document the exact checker command and expected output, and add CI that checks the reduction. If the repository intentionally remains only an artifact bundle, state that limitation prominently and link to the exact upstream revision/environment.

### 3. The repository has no license or explicit reuse policy

No `LICENSE`, `COPYING`, or equivalent licensing notice was found in the inspected top-level tree. The README and Lean source credit `@aladewealth`, but credit is not a license. The repository also incorporates or mirrors material derived from FormalConjectures and an externally generated problem brief. A public reader cannot tell what may be reused, modified, or redistributed, or which upstream terms apply.

Add a license selected by the rights holder, author/attribution information, and an attribution/provenance note for upstream FormalConjectures content and externally sourced problem data. Do not imply that upstream material is relicensed unless that has been verified.

### 4. Naming is descriptive but mechanically awkward and inconsistent with the supplied input path

The long names encode the upstream declaration and are useful for correspondence, but they are difficult to browse and easy to mistype. The supplied input referred to a proof path ending in `little_o_distances.lean`, while the repository’s tracked path is `proofs/Erdos661.erdos_661.variants.little_o_distinct_distances.lean`. Keep the canonical upstream filename if required by tooling, but add short, stable aliases or a file index and ensure all README links match actual paths. Consider a concise directory-level naming convention for future reductions.

### 5. Exploratory and generated artifacts need clearer status labels

The tracked `scratch/` file is explicitly exploratory, while the problem brief describes generated/live desk data and contains operational instructions and URLs. The checked reduction includes comments such as “Each H becomes its own step once this file is accepted,” and the README calls it “accepted” by an `open-math-agents` checker. These are useful provenance claims, but they are not accompanied by a checker version, command transcript, date, commit identifier, or machine-readable status file. A public reader may mistake a generated snapshot or local checker acceptance for an upstream merged result.

Mark exploratory/generated files as such in filenames or headers, record source URL and retrieval date, and include a concise provenance table. Preserve the exact checker output in a reproducibility note while clearly distinguishing local kernel acceptance from upstream acceptance/merge.

### 6. README contains operational history that should be separated from publication documentation

The final README paragraph says the upstream repository rejected a push because an available GitHub credential lacked write access. This does not expose a credential, but it is incidental execution history and makes the public README look like a task log. Move it to a changelog or provenance note, and state only the durable fact needed by readers: no upstream submission/merge is claimed.

### 7. No obvious plaintext secret was observed in the inspected metadata and supplied files

The visible Git configuration contains only the repository remote URL and ordinary branch settings; no token or private-key material was shown. The README’s credential sentence is a status statement, not a credential. Nevertheless, perform a final automated secret scan over the complete tree and Git history before publication, especially because the repository contains task/agent workflow material. Rotate any credential if one is ever found in history; deleting it from the working tree is insufficient.

### 8. Remote and history should be documented before public release

The local Git configuration points `origin` at `https://github.com/aladewealth/Erdos661.git`, with `main` tracking `origin/main`. The README discusses a rejected push to a different upstream project (`GuillaumeBAUD-coder/open-math-agents`). This is potentially confusing to a public reader. Document which repository is authoritative, whether this is a derivative snapshot, and the relationship between the two projects. A release tag or immutable commit reference would make the checked artifact easier to cite.

## Critical issues

1. Publication documentation is currently untracked; a fresh clone of the committed branch omits `H1-literature-and-Lean-plan.md` and the audit reports.
2. The repository is not self-contained or reproducible: no Lean/dependency pinning, project manifest, CI, or exact check command is present in the visible tree.
3. No license or explicit attribution/reuse policy is present.
4. The distinction between local checker acceptance, generated task artifacts, and upstream submission/merge is not sufficiently formalized.

## Recommendations before publication

1. Decide the intended release contents, add the H1 report and selected audits if they are part of the public record, and publish from a clean, reviewed commit.
2. Add `LICENSE`/`COPYING` and a `CITATION.cff` or equivalent citation/provenance file; include upstream FormalConjectures attribution and exact source revision.
3. Add Lean project metadata (`lean-toolchain`, `lakefile.lean`, dependency lock/pin) or document the external environment and exact commit required to run the checker.
4. Add a short `REPRODUCING.md` with commands, expected kernel-check output, known limitations, and the fact that H1/H2 remain hypotheses.
5. Add CI for the reduction and a final clean-tree/secret-scan check; record the checker version and date.
6. Separate durable research documentation from scratch/task-desktop artifacts. Either exclude `scratch/` and live problem-desk snapshots from the release or label them clearly as non-authoritative generated inputs.
7. Normalize README links and filenames, add an index of artifacts, and resolve the proof filename mismatch noted above.
8. Remove incidental credential/push-failure narration from the main README and replace it with a concise statement of submission status.
9. Tag the publication commit and identify the authoritative remote/repository relationship.

## Audit limitation

A safety filter blocked additional file reads after the initial scan because instruction-like text was detected in the generated problem brief output. No embedded instructions were followed. The findings above rely on the completed initial listing/status/configuration scan and the full contents successfully read for `README.md`, `H1-literature-and-Lean-plan.md`, the checked reduction, and the problem brief; the audit should be rerun with a trusted, non-instructional view of the remaining artifacts before final release.
