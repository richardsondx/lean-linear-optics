# GAP, lean-linear-optics

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The Hong-Ou-Mandel effect at field level: two indistinguishable photons on a balanced beam splitter bunch, with the coincidence rate dip as a Fock space statement. Source: Hong, Ou, and Mandel, Measurement of subpicosecond time intervals between two photons by interference, Physical Review Letters 59 (1987). Status: the dip is proved in this file in the stated two-photon amplitude class only, as hom_coincidence_zero. The Fock space form is open in Lean and rests on G4.
- G2: The Knill controlled-Z gate class: a controlled-Z gate built from linear optics, ancilla photons, and measurement, with success probability 1/4 in the original scheme. Source: Knill, Efficient linear optics quantum computation, Physical Review A 65 (2001); Knill, Laflamme, and Milburn, A scheme for efficient quantum computation with linear optics, Nature 409 (2001). Status: stated in Lean as a recorded schema form, KnillCZStatement, with `Ancilla`, `CZGate`, and `p` as parameters, not proved. OpenRSI discovery id D23. The gate construction is open in Lean.
- G3: The Type-II fusion class: a fusion gate on two photons in a Bell pair record, with success probability 1/2. Source: Browne and Rudolph, Resource-efficient linear optical quantum computation, Physical Review Letters 95 (2005). Status: stated in Lean as a recorded schema form, TypeIIFusionStatement, with `BellPair`, `Fusion`, and `p` as parameters, not proved. The fusion construction is open in Lean.
- G4: The Fock space and creation operator layer in Lean: mode occupation states, creation and annihilation operators, and the beam splitter as a unitary on Fock space. Source: open in Lean. Neither library holds a photonic Fock space file today, per the audit.
- G5: The OpenRSI discovery class as background: D23, D26, D36, D39, D40, D41, D42, covering the Knill CZ gate, Bell pair generation, GHZ measurement and generation, and Type-II fusion, all proved in Lean by OpenRSI agents. Status: named as background only. None of that work is in this program, and this library claims none of it. Bell pair generation and GHZ generation have no statement in this file; the CZ and fusion classes have schema forms only, G2 and G3.
- G6: The multi-mode and multi-photon layer: devices with more than two modes, inputs with more than two photons, and the permanent formula for output amplitudes. Source: open in Lean. This file covers two modes and two photons only.
- G7: Detector and loss models: photon counting detectors with efficiency below 1, dark counts, and loss in the modes. Source: open. No detector or loss model is built in this file.
- G8: The real form of the phase shifter: a phase shifter record in the real amplitude class that preserves the norm of an amplitude vector. Status: not stated in this file. This file proves the complex diagonal form only, phaseShifter_mul_conjTranspose. Source: open in Lean as a separate real record form.

## Non-claims

- This library proves the mode amplitude algebra of the stated two mode class, and states the Knill CZ and Type-II fusion classes as recorded schema forms.
- It does not build any gate, and it does not reproduce or claim any OpenRSI discovery.
- It does not build the Fock space layer, the multi-mode layer, or any detector or loss model.
