# lean-quantum-foundations

[![Lean](https://github.com/richardsondx/lean-quantum-foundations/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-quantum-foundations/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Quantum foundations in Lean. The library proves the Peres-Mermin parity argument at the level of recorded values: nine recorded values with square 1, and six line product facts with the Peres-Mermin signs, give a contradiction, because the product of the six line products is both 1 and -1. It states the Kochen-Specker class and the Gleason class as recorded schema forms with named parameters. The operator content of the Peres-Mermin square, which two qubit Pauli observables sit in the square and how they commute along each line, is not built here. Peres gave the square argument in 1990. Mermin gave a unified form in 1990. Kochen and Specker proved their theorem in 1967. Gleason proved his theorem in 1957. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of recorded values under stated line facts, and at the level of recorded schema forms for the Kochen-Specker and Gleason classes. The sibling library lean-bell-nonlocality builds the finite local hidden variable class and proves the deterministic GHZ sign obstruction. This pilot proves the cousin parity argument for the Peres-Mermin square. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files in this field. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: contextuality 0 files in Physlib, 0 in Mathlib. Kochen 0 and 0. Specker 0 and 0. Gleason 0 and 3. Hidden variable 0 and 1. Pilot wave 0 and 0. Ontological 0 and 0. Noncontextual 0 and 0. The 3 Mathlib Gleason hits are not the Gleason theorem of 1957: one cites Jonathan Gleason on Haar measure, and two concern Andrew Gleason on projective topological spaces. The 1 hidden variable hit is header prose in the Mathlib CHSH file, Mathlib/Algebra/Star/CHSH.lean, which says quantum mechanics is not a local hidden variable theory. It is not a foundations file.

## What Lean has checked

Three named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `peres_mermin_parity` in [lean/QuantumFoundations.lean](lean/QuantumFoundations.lean): the product of the six line products equals the product of the nine squares, and so equals 1.
- `peres_mermin_no_assignment` in [lean/QuantumFoundations.lean](lean/QuantumFoundations.lean): the main result at recorded value level: a recorded value set with the nine square facts and the six Peres-Mermin line facts gives False, because the line product is both 1 and -1.
- `all_plus_assignment_exists` in [lean/QuantumFoundations.lean](lean/QuantumFoundations.lean): with all six line signs plus 1, an assignment exists: the all ones assignment has each square 1 and meets the six line facts. No other sign pattern is checked in this file.

Two statements sit in the same file, stated and not proved:

- `KochenSpeckerStatement`: a recorded schema form of the Kochen-Specker class over the recorded class, Kochen and Specker 1967. `Observable` and `Functional` are parameters. The schema says no value assignment to the observables respects the functional relations. No Hilbert space and no projection observable is built.
- `GleasonStatement`: a recorded schema form of the Gleason class over the recorded class, Gleason 1957. `ProjMeasure` and `FromDensity` are parameters. The schema says each probability measure on the projections comes from a density operator. No projection lattice and no density operator is built.

Lean exits 0, no sorry, no admit.

## What this project covers

- The Peres-Mermin parity argument at the level of recorded values under stated line facts.
- The parity step: the product of the six line products is the product of the nine squares.
- The sign pattern check: the all plus pattern has an assignment, the Peres-Mermin pattern has none.
- Recorded schema forms, in Lean, of the Kochen-Specker class and the Gleason class.

## What this project does not claim

- It does not prove the Kochen-Specker theorem. The theorem is stated as a recorded schema form only.
- It does not prove the Gleason theorem. The theorem is stated as a recorded schema form only.
- It builds no Pauli observable, no Hilbert space, and no commutation fact. The operator content of the square is a GAP item.
- The parity argument runs on recorded values under stated line facts. It does not run on operator assignments.
- It does not claim any open problem as proved.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build QuantumFoundations
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/QuantumFoundations.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. Each line names a paper and the result or construction it covers. If no paper covers it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files for contextuality, Kochen, Specker, pilot wave, ontological models, and noncontextual models. Mathlib holds no Kochen-Specker file and no Gleason 1957 file. Its Gleason hits are a Haar measure citation and topology files on projective spaces. Its one hidden variable hit is header prose in the algebraic CHSH file. No Physlib or Mathlib file in the audit holds a proof of the Peres-Mermin parity argument at recorded value level. This project supplies that proof. It also states the recorded schema forms of the Kochen-Specker and Gleason classes, which no file in the audit states. The audit is in the expansion run workspace, file evidence/audit-v5.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-quantum-foundations,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-quantum-foundations: Quantum foundations in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-quantum-foundations}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
