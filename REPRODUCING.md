# Reproducing the Lean checks

This repository is an artifact bundle, not a standalone Lean package. The checker and pinned Formal Conjectures checkout are supplied by the `open-math-agents` repository.

## Pinned inputs

- `open-math-agents` revision used during the audit: `e946336861c97c3179e7fc3cac96f27f462182bb`
- Formal Conjectures revision: `9097e2f90e66d2f6244209cb1c07f7120d17ec53`
- Lean toolchain: `v4.36.0`
- Elan observed during the audit: `4.4.0`
- Lake observed during the audit: `5.0.0-src+611c117`
- Local checker date: 2026-11-26/27

## Reproduce the accepted conditional reduction

```bash
git clone https://github.com/GuillaumeBAUD-coder/open-math-agents.git
cd open-math-agents
git checkout e946336861c97c3179e7fc3cac96f27f462182bb

# Follow the setup instructions for the pinned checker environment.
tools/oma.sh setup

# Copy this repository's reduction into the checker checkout.
cp /path/to/Erdos661/reductions/Erdos661.erdos_661.variants.little_o_distinct_distances.R1.lean \
  reductions/Erdos661.erdos_661.variants.little_o_distinct_distances.R1.lean

# Load elan if it is not already on PATH.
source "$HOME/.elan/env"

tools/oma.sh check Erdos661.erdos_661.variants.little_o_distinct_distances.R1
```

Expected result:

```text
ACCEPTED: kernel accepted; axioms within propext, Classical.choice, Quot.sound
```

The accepted file proves only the conditional implication

```text
H1 → H2 → Erdos661.erdos_661.variants.little_o_distinct_distances
```

by transitivity of `IsLittleO`. It does **not** prove H1, H2, or the original Erdős theorem.

## Reproduce the incomplete proof-skeleton result

The file under `proofs/` contains the exact target with an intentional `sorry`. Ordinary Lean may compile it with a warning, but the official checker rejects it because submitted proofs may not contain `sorry`.

That rejection is expected and is not evidence of a failed mathematical proof attempt; no proof of the open theorem is claimed.

## Axiom boundary

The accepted conditional reduction reported only the permitted foundational axioms:

- `propext`
- `Classical.choice`
- `Quot.sound`

No claim is made that the original theorem has been accepted or merged upstream. The authoritative project snapshot is this repository.
