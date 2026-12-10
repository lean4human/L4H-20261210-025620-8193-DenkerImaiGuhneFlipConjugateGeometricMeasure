import Mathlib

open scoped BigOperators ComplexConjugate

abbrev FlipConjugate.State (d : ℕ) := Fin d × Fin d × Fin d → ℂ

def FlipConjugate.UnitVector {ι : Type*} [Fintype ι] (v : ι → ℂ) : Prop :=
  ‖WithLp.toLp 2 v‖ = 1

noncomputable def FlipConjugate.z (d : ℕ) : ℂ :=
  (1 + Complex.I * (Real.sqrt (((d : ℝ) + 1) / ((d : ℝ) - 1)) : ℂ)) / 2

noncomputable def FlipConjugate.φ (d : ℕ) (n : Fin d) : FlipConjugate.State d := fun (i, j, k) =>
  (conj (FlipConjugate.z d) * (if j = n ∧ k = i then 1 else 0) +
    FlipConjugate.z d * (if j = i ∧ k = n then 1 else 0)) / (Real.sqrt ((d : ℝ) + 1) : ℂ)

noncomputable def FlipConjugate.φbar (d : ℕ) (n : Fin d) : FlipConjugate.State d := fun (i, j, k) =>
  (FlipConjugate.z d * (if j = n ∧ k = i then 1 else 0) +
    conj (FlipConjugate.z d) * (if j = i ∧ k = n then 1 else 0)) /
    (Real.sqrt ((d : ℝ) + 1) : ℂ)

noncomputable def FlipConjugate.H_I (d : ℕ) : Submodule ℂ (FlipConjugate.State d) :=
  Submodule.span ℂ (Set.range (FlipConjugate.φ d))

noncomputable def FlipConjugate.H_Ibar (d : ℕ) : Submodule ℂ (FlipConjugate.State d) :=
  Submodule.span ℂ (Set.range (FlipConjugate.φbar d))

noncomputable def FlipConjugate.overlap {d : ℕ} (a b c : Fin d → ℂ) (ψ : FlipConjugate.State d) : ℂ :=
  ∑ i, ∑ j, ∑ k, conj (a i) * conj (b j) * conj (c k) * ψ (i, j, k)

noncomputable def FlipConjugate.overlapSet {d : ℕ} (ψ : FlipConjugate.State d) : Set ℝ :=
  {t | ∃ a b c : Fin d → ℂ,
    FlipConjugate.UnitVector a ∧ FlipConjugate.UnitVector b ∧ FlipConjugate.UnitVector c ∧
    t = ‖FlipConjugate.overlap a b c ψ‖ ^ 2}

noncomputable def FlipConjugate.G {d : ℕ} (ψ : FlipConjugate.State d) : ℝ :=
  1 - sSup (FlipConjugate.overlapSet ψ)

noncomputable def FlipConjugate.sharpValue (d : ℕ) : ℝ :=
  (d : ℝ) ^ 2 / (((d : ℝ) ^ 2 - 1) * ((d : ℝ) + 1))

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 2 ≤ d → ∀ ψ : FlipConjugate.State d,
    FlipConjugate.UnitVector ψ →
    (ψ ∈ FlipConjugate.H_I d ∨ ψ ∈ FlipConjugate.H_Ibar d) →
    FlipConjugate.G ψ = 1 - FlipConjugate.sharpValue d
