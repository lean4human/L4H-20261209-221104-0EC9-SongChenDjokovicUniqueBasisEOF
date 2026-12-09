import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder
open Matrix

/-- Equation (2) of arXiv:2307.01980v3, in zero-based coordinates. -/
noncomputable def SongChenDjokovic.G : Matrix (Fin 9) (Fin 9) ℂ := fun i j =>
  if i = 0 ∧ j = 0 then 2 / 3
  else if i = 1 ∧ j = 1 then 1 / Real.sqrt 3
  else if i = 1 ∧ j = 5 then Complex.I / (3 * Real.sqrt 3)
  else if i = 1 ∧ j = 6 then 2 / (3 * Real.sqrt 3)
  else if i = 2 ∧ j = 2 then Real.sqrt 2 / 3
  else if i = 3 ∧ j = 3 then 1 / Real.sqrt 3
  else if i = 4 ∧ j = 4 then Real.sqrt 2 / 3
  else if i = 5 ∧ j = 5 then Real.sqrt 11 / (3 * Real.sqrt 3)
  else if i = 5 ∧ j = 6 then (3 + 2 * Complex.I) / (3 * Real.sqrt 33)
  else if i = 6 ∧ j = 6 then 1 / Real.sqrt 33
  else if i = 7 ∧ j = 7 then 2 / 3
  else if i = 8 ∧ j = 8 then 1 / Real.sqrt 3
  else 0

/-- Equation (3): the three vectors in the qutrit–nine-level system. -/
noncomputable def SongChenDjokovic.Psi (k : Fin 3) : Fin 3 × Fin 9 → ℂ :=
  fun ab => SongChenDjokovic.G ab.2 ⟨3 * ab.1.val + k.val, by omega⟩

noncomputable def SongChenDjokovic.spanPsi : Submodule ℂ (Fin 3 × Fin 9 → ℂ) :=
  Submodule.span ℂ (Set.range SongChenDjokovic.Psi)

noncomputable def SongChenDjokovic.rankOneDensity {n : Type*} [Fintype n]
    (v : n → ℂ) : Matrix n n ℂ :=
  vecMulVec v (star v)

noncomputable def SongChenDjokovic.partialTraceRight {A B : Type*} [Fintype B]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun a c => ∑ b, joint (a, b) (c, b)

noncomputable def SongChenDjokovic.spectralEntropy {n : Type*} [Fintype n] [DecidableEq n]
    {rho : Matrix n n ℂ} (h : rho.IsHermitian) : ℝ :=
  ∑ i, Real.negMulLog (h.eigenvalues i)

/-- Von Neumann entropy in bits, evaluated on the reduced density operator. -/
noncomputable def SongChenDjokovic.S {p : ℕ} (τ : Matrix (Fin p) (Fin p) ℂ) : ℝ :=
  if hτ : τ.IsHermitian then
    SongChenDjokovic.spectralEntropy hτ / Real.log 2
  else 0

/-- Finite normalized pure-state ensembles of a bipartite density operator. -/
structure SongChenDjokovic.Ensemble {p q : ℕ}
    (ρ : Matrix (Fin p × Fin q) (Fin p × Fin q) ℂ) where
  N : ℕ
  weight : Fin N → ℝ
  nonneg : ∀ i, 0 ≤ weight i
  le_one : ∀ i, weight i ≤ 1
  total : ∑ i, weight i = 1
  psi : Fin N → (Fin p × Fin q → ℂ)
  unit : ∀ i, ∑ x, ‖psi i x‖ ^ 2 = 1
  average : ∑ i, (weight i : ℂ) • SongChenDjokovic.rankOneDensity (psi i) = ρ

noncomputable def SongChenDjokovic.ensembleCost {p q : ℕ}
    {ρ : Matrix (Fin p × Fin q) (Fin p × Fin q) ℂ}
    (e : SongChenDjokovic.Ensemble ρ) : ℝ :=
  ∑ i, e.weight i *
    SongChenDjokovic.S (SongChenDjokovic.partialTraceRight
      (SongChenDjokovic.rankOneDensity (e.psi i)))

/-- Entanglement of formation, the infimum of the average pure-state entropy. -/
noncomputable def SongChenDjokovic.E_F {p q : ℕ}
    (ρ : Matrix (Fin p × Fin q) (Fin p × Fin q) ℂ) : ℝ :=
  sInf {t | ∃ e : SongChenDjokovic.Ensemble ρ, t = SongChenDjokovic.ensembleCost e}

/-- The equality asked about on p. 3 of arXiv:2307.01980v3. -/
def wishpool_target_prop : Prop :=
  ∀ ρ : Matrix (Fin 3 × Fin 9) (Fin 3 × Fin 9) ℂ, ρ.PosSemidef → ρ.trace = 1 →
    LinearMap.range (Matrix.toLin' ρ) ≤ SongChenDjokovic.spanPsi →
    SongChenDjokovic.E_F ρ =
      SongChenDjokovic.E_F (SongChenDjokovic.rankOneDensity (SongChenDjokovic.Psi 0))
