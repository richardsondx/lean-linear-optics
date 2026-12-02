import Mathlib.Analysis.Real.Sqrt
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# lean-linear-optics, Tier 1 pilot

This library builds the mode amplitude algebra of linear
optics in the stated finite class: two modes, real
amplitudes, and one balanced beam splitter. It proves the
beam splitter algebra, norm preservation, and the
Hong-Ou-Mandel dip in the stated two-photon class. It states
the OpenRSI discovery class as recorded schema forms with
named parameters, labelled as such. It does not reproduce
any OpenRSI discovery.

The two-photon rule of the stated class is plain: two-photon
output amplitudes are the symmetrized products of
single-particle matrix entries. For one photon in each input
mode of a two mode device with matrix U, the coincidence
output amplitude, one photon in each output mode, is
U 0 0 * U 1 1 + U 0 1 * U 1 0, the sum of the
both-transmitted path and the both-reflected path. The
bunching output amplitudes, both photons in one output
mode, carry a factor of sqrt 2 from the symmetrization:
sqrt 2 * U 0 0 * U 1 0 for the (2, 0) output and
sqrt 2 * U 0 1 * U 1 1 for the (0, 2) output. Output
probabilities in this class are the squares of these
amplitudes.

Hong, Ou, and Mandel observed the coincidence dip in 1987.
Knill, Laflamme, and Milburn showed in 2001 that linear
optics with ancilla photons and measurement gives quantum
computation. Their 2001 paper gives the nonlinear sign
gate, with success probability 1/4. Knill's single author
paper, Quantum gates using linear optics and postselection,
Physical Review A 66 (2002), gives a postselected
controlled-Z gate, with success probability 2/27.

The OpenRSI discovery class named as background: D23, D26,
D36, D39, D40, D41, D42. That class covers the Knill CZ
gate, Bell pair generation, GHZ measurement and generation,
and Type-II fusion. The class is background named from the
OpenRSI discovery list. None of that work is in this
program, and this file claims none of it.
This file states two members of the class as recorded schema
forms and names the rest in GAP.md.

Neither Physlib nor Mathlib holds a linear optics layer.
Physlib holds an Optics folder at the classical level:
basic, frequency, polarization, and wavelength files. That
folder is not this field. The audit is in the expansion run
workspace, file evidence/audit-v4.txt.

## How the stated class works

A device in the class is a 2 by 2 real matrix over Fin 2.
The balanced beam splitter is the Hadamard pattern matrix
with entries plus or minus 1 / sqrt 2. A phase shifter in
this file is the diagonal complex matrix with entries 1
and z, under the hypothesis z * star z = 1. The theorems
run on these matrices and on amplitude vectors over Fin 2.
Their scope is the stated class, and the README says so.
The Fock space and creation operator layer is GAP item G4.
-/

namespace LinearOptics

open Matrix

/-- The balanced beam splitter: the 2 by 2 real matrix
(1 / sqrt 2) times the Hadamard pattern [[1, 1], [1, -1]].
-/
noncomputable def beamSplitter : Matrix (Fin 2) (Fin 2) ℝ :=
  !![1 / Real.sqrt 2, 1 / Real.sqrt 2;
     1 / Real.sqrt 2, -(1 / Real.sqrt 2)]

/-- The coincidence amplitude in the stated two-photon
class: for one photon in each input mode, the amplitude of
one photon in each output mode is the sum of the
both-transmitted path and the both-reflected path,
U 0 0 * U 1 1 + U 0 1 * U 1 0. -/
def coincidenceAmplitude (U : Matrix (Fin 2) (Fin 2) ℝ) : ℝ :=
  U 0 0 * U 1 1 + U 0 1 * U 1 0

/-- The (2, 0) bunching amplitude in the stated class: both
photons leave in output mode 0. The factor sqrt 2 comes
from the symmetrization of the two-photon state. -/
noncomputable def bunching20 (U : Matrix (Fin 2) (Fin 2) ℝ) : ℝ :=
  Real.sqrt 2 * U 0 0 * U 1 0

/-- The (0, 2) bunching amplitude in the stated class: both
photons leave in output mode 1. -/
noncomputable def bunching02 (U : Matrix (Fin 2) (Fin 2) ℝ) : ℝ :=
  Real.sqrt 2 * U 0 1 * U 1 1

/-- The phase shifter matrix over the complex numbers: the
diagonal matrix with entries 1 and z. Under the hypothesis
z * star z = 1 this matrix is unitary, proved below as
`phaseShifter_mul_conjTranspose`. -/
def phaseShifter (z : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![1, 0; 0, z]

/-- A recorded schema form of the Knill controlled-Z gate
class, over named parameters. `Ancilla` is the parameter
for the ancilla photon and measurement record, `CZGate` is
the parameter for the controlled-Z action on the two target
modes, and `p` is the success probability parameter. The
schema says: with the ancilla record in place, the gate
action holds and the success probability is 1/4. The 1/4
value is the success probability of the nonlinear sign gate
in Knill, Laflamme, and Milburn, Nature 409 (2001). Knill,
Quantum gates using linear optics and postselection,
Physical Review A 66 (2002), gives a postselected
controlled-Z gate with success probability 2/27. The
OpenRSI discovery id for this class is D23. This file does
not prove this statement. The gate construction at field
level is GAP item G2. -/
def KnillCZStatement (Ancilla CZGate : Prop) (p : ℝ) : Prop :=
  Ancilla → CZGate ∧ p = 1 / 4

/-- A recorded schema form of the Type-II fusion class,
over named parameters. `BellPair` is the parameter for the
input record of one photon from each of two separate
entangled resources, `Fusion` is the parameter for the
fusion measurement record on the two photons, and `p` is
the success probability parameter. The schema says: from
that record, the fusion record holds and the success
probability is 1/2, the value of the standard Type-II
fusion gate. Source: Browne and Rudolph 2005. This class
is part of the OpenRSI discovery class D23, D26, D36, D39,
D40, D41, D42. This file does not prove this statement. The
fusion construction at field level is GAP item G3. -/
def TypeIIFusionStatement (BellPair Fusion : Prop)
    (p : ℝ) : Prop :=
  BellPair → Fusion ∧ p = 1 / 2

/-- The key arithmetic fact: (1 / sqrt 2) ^ 2 = 1 / 2. -/
theorem invSqrtTwo_sq : (1 / Real.sqrt 2) ^ 2 = 1 / 2 := by
  have h2 : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hne : Real.sqrt 2 ≠ 0 :=
    Real.sqrt_ne_zero'.mpr (by norm_num)
  field_simp
  linarith

/-- Entry values of the beam splitter matrix. -/
theorem beamSplitter_apply (i j : Fin 2) :
    beamSplitter i j =
      if i = 1 ∧ j = 1 then -(1 / Real.sqrt 2)
      else 1 / Real.sqrt 2 := by
  fin_cases i <;> fin_cases j <;> simp [beamSplitter]

/-- Entry (0, 0) of the beam splitter. -/
theorem beamSplitter_zero_zero :
    beamSplitter 0 0 = 1 / Real.sqrt 2 := by simp [beamSplitter]

/-- Entry (0, 1) of the beam splitter. -/
theorem beamSplitter_zero_one :
    beamSplitter 0 1 = 1 / Real.sqrt 2 := by simp [beamSplitter]

/-- Entry (1, 0) of the beam splitter. -/
theorem beamSplitter_one_zero :
    beamSplitter 1 0 = 1 / Real.sqrt 2 := by simp [beamSplitter]

/-- Entry (1, 1) of the beam splitter. -/
theorem beamSplitter_one_one :
    beamSplitter 1 1 = -(1 / Real.sqrt 2) := by simp [beamSplitter]

/-- The beam splitter is an involution: beamSplitter times
itself is the identity matrix. In the real form this is the
unitarity statement of this file for the beam splitter,
since the matrix is its own transpose. -/
theorem beamSplitter_mul_self :
    beamSplitter * beamSplitter = 1 := by
  have hsq : (Real.sqrt 2)⁻¹ * (Real.sqrt 2)⁻¹ = 1 / 2 := by
    have h := invSqrtTwo_sq
    rw [one_div, sq] at h
    exact h
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, beamSplitter] <;>
    linarith [hsq]

/-- Norm preservation: the beam splitter keeps the sum of
squares of a single-photon amplitude vector fixed. -/
theorem beamSplitter_norm_preserving (v : Fin 2 → ℝ) :
    ∑ i, (beamSplitter *ᵥ v) i ^ 2 = ∑ i, v i ^ 2 := by
  have e0 : (beamSplitter *ᵥ v) 0
      = (1 / Real.sqrt 2) * v 0 + (1 / Real.sqrt 2) * v 1 := by
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two,
      beamSplitter]
  have e1 : (beamSplitter *ᵥ v) 1
      = (1 / Real.sqrt 2) * v 0 - (1 / Real.sqrt 2) * v 1 := by
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two,
      beamSplitter]
    ring
  rw [Fin.sum_univ_two, Fin.sum_univ_two, e0, e1]
  have key : ((1 / Real.sqrt 2) * v 0 + (1 / Real.sqrt 2) * v 1) ^ 2
      + ((1 / Real.sqrt 2) * v 0 - (1 / Real.sqrt 2) * v 1) ^ 2
      = 2 * (1 / Real.sqrt 2) ^ 2 * (v 0 ^ 2 + v 1 ^ 2) := by
    ring
  rw [key, invSqrtTwo_sq]
  ring

/-- The Hong-Ou-Mandel dip in the stated two-photon class:
the coincidence amplitude of the balanced beam splitter is
0. The both-transmitted path and the both-reflected path
cancel. -/
theorem hom_coincidence_zero :
    coincidenceAmplitude beamSplitter = 0 := by
  unfold coincidenceAmplitude
  rw [beamSplitter_zero_zero, beamSplitter_one_one,
    beamSplitter_zero_one, beamSplitter_one_zero]
  rw [show (1 / Real.sqrt 2) * -(1 / Real.sqrt 2)
      = -((1 / Real.sqrt 2) * (1 / Real.sqrt 2)) by ring,
    show (1 / Real.sqrt 2) * (1 / Real.sqrt 2)
      = (1 / Real.sqrt 2) ^ 2 by ring, invSqrtTwo_sq]
  ring

/-- The (2, 0) bunching amplitude of the balanced beam
splitter is 1 / sqrt 2. -/
theorem hom_bunching20 :
    bunching20 beamSplitter = 1 / Real.sqrt 2 := by
  have hmul : Real.sqrt 2 * (1 / Real.sqrt 2) = 1 :=
    mul_one_div_cancel (Real.sqrt_ne_zero'.mpr (by norm_num))
  unfold bunching20
  rw [beamSplitter_zero_zero, beamSplitter_one_zero]
  calc Real.sqrt 2 * (1 / Real.sqrt 2) * (1 / Real.sqrt 2)
      = (Real.sqrt 2 * (1 / Real.sqrt 2)) * (1 / Real.sqrt 2) := by
        ring
    _ = 1 / Real.sqrt 2 := by rw [hmul]; ring

/-- The (0, 2) bunching amplitude of the balanced beam
splitter is -1 / sqrt 2. The sign comes from the reflected
entry of the Hadamard pattern. -/
theorem hom_bunching02 :
    bunching02 beamSplitter = -(1 / Real.sqrt 2) := by
  have hmul : Real.sqrt 2 * (1 / Real.sqrt 2) = 1 :=
    mul_one_div_cancel (Real.sqrt_ne_zero'.mpr (by norm_num))
  unfold bunching02
  rw [beamSplitter_zero_one, beamSplitter_one_one]
  calc Real.sqrt 2 * (1 / Real.sqrt 2) * -(1 / Real.sqrt 2)
      = -((Real.sqrt 2 * (1 / Real.sqrt 2)) * (1 / Real.sqrt 2)) := by
        ring
    _ = -(1 / Real.sqrt 2) := by rw [hmul]; ring

/-- The three output probabilities of the stated two-photon
class sum to 1: the coincidence probability and the two
bunching probabilities. Each bunching square is 1 / 2 and
the coincidence square is 0. -/
theorem hom_probabilities_sum :
    coincidenceAmplitude beamSplitter ^ 2
      + bunching20 beamSplitter ^ 2
      + bunching02 beamSplitter ^ 2 = 1 := by
  rw [hom_coincidence_zero, hom_bunching20, hom_bunching02]
  have h : (-(1 / Real.sqrt 2)) ^ 2 = (1 / Real.sqrt 2) ^ 2 := by
    ring
  rw [h, invSqrtTwo_sq]
  norm_num

/-- The phase shifter is unitary in the complex form: for
the diagonal phase matrix with entries 1 and z, under the
hypothesis z * star z = 1, the matrix times its conjugate
transpose is the identity. -/
theorem phaseShifter_mul_conjTranspose (z : ℂ)
    (hz : z * star z = 1) :
    phaseShifter z * (phaseShifter z)ᴴ = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, phaseShifter,
      Matrix.conjTranspose]
  exact hz

end LinearOptics

#print axioms LinearOptics.invSqrtTwo_sq
#print axioms LinearOptics.beamSplitter_apply
#print axioms LinearOptics.beamSplitter_zero_zero
#print axioms LinearOptics.beamSplitter_zero_one
#print axioms LinearOptics.beamSplitter_one_zero
#print axioms LinearOptics.beamSplitter_one_one
#print axioms LinearOptics.beamSplitter_mul_self
#print axioms LinearOptics.beamSplitter_norm_preserving
#print axioms LinearOptics.hom_coincidence_zero
#print axioms LinearOptics.hom_bunching20
#print axioms LinearOptics.hom_bunching02
#print axioms LinearOptics.hom_probabilities_sum
#print axioms LinearOptics.phaseShifter_mul_conjTranspose
