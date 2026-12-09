import Mathlib

open scoped BigOperators

/-- The joint probability of the three outcomes represented by eigenvectors a, b and c. -/
def CabelloMaximum.prob (a b c : Fin 2 → ℂ) (ψ : Fin 2 → Fin 2 → Fin 2 → ℂ) : ℝ :=
  Complex.normSq (∑ i, ∑ j, ∑ k, star (a i) * star (b j) * star (c k) * ψ i j k)

/-- The unit, orthogonal eigenvectors of a dichotomic projective qubit observable. -/
def CabelloMaximum.isONB (e f : Fin 2 → ℂ) : Prop :=
  ∑ i, star (e i) * e i = 1 ∧ ∑ i, star (f i) * f i = 1 ∧ ∑ i, star (e i) * f i = 0

/-- Normalization, local projective measurements, equations (3)–(5), and Q > 0. -/
def CabelloMaximum.admissible (ψ : Fin 2 → Fin 2 → Fin 2 → ℂ)
    (up um dp dm : Fin 3 → Fin 2 → ℂ) : Prop :=
  (∑ i, ∑ j, ∑ k, Complex.normSq (ψ i j k) = 1) ∧
    (∀ k, CabelloMaximum.isONB (up k) (um k)) ∧
    (∀ k, CabelloMaximum.isONB (dp k) (dm k)) ∧
    CabelloMaximum.prob (dp 0) (up 1) (up 2) ψ = 0 ∧
    CabelloMaximum.prob (up 0) (dp 1) (up 2) ψ = 0 ∧
    CabelloMaximum.prob (up 0) (up 1) (dp 2) ψ = 0 ∧
    0 < CabelloMaximum.prob (dm 0) (dm 1) (dm 2) ψ

/-- The violation C = P − Q in inequality (15). -/
def CabelloMaximum.success (ψ : Fin 2 → Fin 2 → Fin 2 → ℂ)
    (up dm : Fin 3 → Fin 2 → ℂ) : ℝ :=
  CabelloMaximum.prob (up 0) (up 1) (up 2) ψ -
    CabelloMaximum.prob (dm 0) (dm 1) (dm 2) ψ

/-- The maximally entangled GHZ state in the local bases (v k, w k). -/
noncomputable def CabelloMaximum.ghzState (v w : Fin 3 → Fin 2 → ℂ) :
    Fin 2 → Fin 2 → Fin 2 → ℂ :=
  fun i j k => (v 0 i * v 1 j * v 2 k + w 0 i * w 1 j * w 2 k) / (Real.sqrt 2 : ℂ)

/-- Cereceda's conjecture that the all-state upper bound is 9/64 and that a GHZ state attains it. -/
def wishpool_target_prop : Prop :=
  (∀ (ψ : Fin 2 → Fin 2 → Fin 2 → ℂ) (up um dp dm : Fin 3 → Fin 2 → ℂ),
    CabelloMaximum.admissible ψ up um dp dm → CabelloMaximum.success ψ up dm ≤ 9 / 64) ∧
  ∃ (v w up um dp dm : Fin 3 → Fin 2 → ℂ),
    (∀ k, CabelloMaximum.isONB (v k) (w k)) ∧
    CabelloMaximum.admissible (CabelloMaximum.ghzState v w) up um dp dm ∧
    CabelloMaximum.success (CabelloMaximum.ghzState v w) up dm = 9 / 64
