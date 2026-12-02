# lean-linear-optics

[![Lean](https://github.com/richardsondx/lean-linear-optics/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-linear-optics/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Linear optics in Lean. The library builds the mode amplitude algebra in the stated finite class: two modes, real amplitudes, and one balanced beam splitter, the 2 by 2 matrix with entries plus or minus 1 / sqrt 2 in the Hadamard pattern. For that class it proves the beam splitter algebra, norm preservation for a single-photon amplitude vector, and the Hong-Ou-Mandel dip in the stated two-photon class, where two-photon output amplitudes are the symmetrized products of single-particle matrix entries. It proves the phase shifter unitarity in the complex diagonal form, under the hypothesis z * star z = 1. It states the OpenRSI discovery class as recorded schema forms with named parameters: the Knill controlled-Z class and the Type-II fusion class. Each schema form is labelled as such. The Fock space and creation operator layer itself is the GAP step. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It proves its theorems in the stated two mode amplitude class, and it states the OpenRSI discovery class as recorded schema forms. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds an Optics folder at the classical level: basic, frequency, polarization, and wavelength files. That folder is not this field: it holds no beam splitter, no photon counting, and no linear optics quantum layer. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: linear optics 0 files in Physlib, 0 in Mathlib. Beam splitter 0 and 0. Beamsplitter 0 and 0. Phase shifter 0 and 0. Knill 0 and 0. Hong 0 and 1: the one Mathlib hit is the author name Jiayang Hong in a file header, not Hong-Ou-Mandel physics. Fusion 5 and 31: the hits are tensor, category theory, and field theory uses of the word fusion, none is a photonic fusion gate. Boson 15 and 0: the Physlib hits are the Higgs boson files and the QFT field operator files, none is a photonic photon layer. Physlib holds a classical Optics folder, named in the section above.

## What Lean has checked

Thirteen named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `invSqrtTwo_sq` in [lean/LinearOptics.lean](lean/LinearOptics.lean): the arithmetic fact (1 / sqrt 2) ^ 2 = 1 / 2.
- `beamSplitter_apply` in [lean/LinearOptics.lean](lean/LinearOptics.lean): the entry values of the beam splitter matrix.
- `beamSplitter_zero_zero` in [lean/LinearOptics.lean](lean/LinearOptics.lean): entry (0, 0) of the beam splitter is 1 / sqrt 2.
- `beamSplitter_zero_one` in [lean/LinearOptics.lean](lean/LinearOptics.lean): entry (0, 1) of the beam splitter is 1 / sqrt 2.
- `beamSplitter_one_zero` in [lean/LinearOptics.lean](lean/LinearOptics.lean): entry (1, 0) of the beam splitter is 1 / sqrt 2.
- `beamSplitter_one_one` in [lean/LinearOptics.lean](lean/LinearOptics.lean): entry (1, 1) of the beam splitter is -1 / sqrt 2.
- `beamSplitter_mul_self` in [lean/LinearOptics.lean](lean/LinearOptics.lean): the beam splitter times itself is the identity matrix. The beam splitter is an involution, hence unitary in the real form.
- `beamSplitter_norm_preserving` in [lean/LinearOptics.lean](lean/LinearOptics.lean): the beam splitter keeps the sum of squares of a single-photon amplitude vector fixed.
- `hom_coincidence_zero` in [lean/LinearOptics.lean](lean/LinearOptics.lean): the Hong-Ou-Mandel dip in the stated two-photon class: the coincidence amplitude of the balanced beam splitter is 0.
- `hom_bunching20` in [lean/LinearOptics.lean](lean/LinearOptics.lean): the (2, 0) bunching amplitude is 1 / sqrt 2.
- `hom_bunching02` in [lean/LinearOptics.lean](lean/LinearOptics.lean): the (0, 2) bunching amplitude is -1 / sqrt 2.
- `hom_probabilities_sum` in [lean/LinearOptics.lean](lean/LinearOptics.lean): the three output probabilities of the stated class sum to 1: the coincidence square is 0 and each bunching square is 1 / 2.
- `phaseShifter_mul_conjTranspose` in [lean/LinearOptics.lean](lean/LinearOptics.lean): the diagonal phase matrix with entries 1 and z, over the complex numbers, times its conjugate transpose is the identity, under the hypothesis z * star z = 1.

Two statements sit in the same file, stated and not proved:

- `KnillCZStatement`: a recorded schema form of the Knill controlled-Z class, OpenRSI discovery D23. `Ancilla`, `CZGate`, and the success probability `p` are parameters. The schema says: with the ancilla record in place, the gate action holds and the success probability is 1/4. The 1/4 value is the success probability of the nonlinear sign gate in Knill, Laflamme, and Milburn 2001. Knill, Quantum gates using linear optics and postselection, Physical Review A 66 (2002), gives a postselected controlled-Z gate with success probability 2/27.
- `TypeIIFusionStatement`: a recorded schema form of the Type-II fusion class, part of the OpenRSI discovery class D23, D26, D36, D39, D40, D41, D42. `BellPair`, `Fusion`, and the success probability `p` are parameters. `BellPair` is a record of one photon from each of two separate entangled resources. The schema says: from that record, the fusion record holds and the success probability is 1/2.

Lean exits 0, no sorry, no admit.

## What this project covers

- The balanced beam splitter as a 2 by 2 real matrix, with its entry values and its involution algebra.
- Norm preservation for single-photon amplitude vectors in the two mode class.
- The Hong-Ou-Mandel dip in the stated two-photon class: coincidence amplitude 0, bunching amplitudes 1 / sqrt 2 and -1 / sqrt 2, and output probabilities that sum to 1.
- The phase shifter in the complex diagonal form, with its unitarity under z * star z = 1.
- Recorded schema forms, in Lean, of the Knill controlled-Z class and the Type-II fusion class.

## What this project does not claim

- It does not build any gate. No Knill CZ gate, no fusion gate, and no Bell pair or GHZ generation is built in Lean here.
- It does not reproduce or claim any discovery of the OpenRSI run. The discovery class D23, D26, D36, D39, D40, D41, D42 is named as background only.
- The Hong-Ou-Mandel result is proved in the stated two-photon amplitude class only. It is not a Fock space proof.
- It does not claim any open problem as proved.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build LinearOptics
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/LinearOptics.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names a paper and the result or construction it covers. If no paper covers it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds no linear optics file, no beam splitter file, and no Knill file. Its Optics folder sits at the classical level: Basic.lean, Frequency.lean, Wavelength.lean, and Polarization/Basic.lean. Its boson files are the Higgs boson files and the QFT field operator files. Mathlib holds none of these terms either. Its one Hong hit is an author name in a file header. This project builds the two mode amplitude class of linear optics and states the discovery class in schema form. The audit is in the expansion run workspace, file evidence/audit-v4.txt. The audit is the scope for the counts in this section.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-linear-optics,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-linear-optics: Linear optics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-linear-optics}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
