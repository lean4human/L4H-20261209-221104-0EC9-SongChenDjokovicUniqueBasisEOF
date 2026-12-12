-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.GraphDensity.UniqueBasisFormationRefutation

open D5.S3.Quantum.Entanglement.GraphDensity

/-- The two ensemble structures have identical fields and costs. -/
private theorem songChenDjokovicFormation_eq {p q : ℕ}
    (ρ : Matrix (Fin p × Fin q) (Fin p × Fin q) ℂ) :
    SongChenDjokovic.E_F ρ = FormationBounds.E_F ρ := by
  unfold SongChenDjokovic.E_F FormationBounds.E_F
  apply congrArg (sInf : Set ℝ → ℝ)
  apply Set.ext
  intro t
  change (∃ e : SongChenDjokovic.Ensemble ρ, t = SongChenDjokovic.ensembleCost e) ↔
    (∃ e : FormationBounds.Ensemble ρ, t = FormationBounds.ensembleCost e)
  constructor
  · rintro ⟨e, he⟩
    let f : FormationBounds.Ensemble ρ :=
      { N := e.N
        weight := e.weight
        nonneg := e.nonneg
        le_one := e.le_one
        total := e.total
        psi := e.psi
        unit := e.unit
        average := e.average }
    refine ⟨f, ?_⟩
    change t = SongChenDjokovic.ensembleCost e
    exact he
  · rintro ⟨e, he⟩
    let f : SongChenDjokovic.Ensemble ρ :=
      { N := e.N
        weight := e.weight
        nonneg := e.nonneg
        le_one := e.le_one
        total := e.total
        psi := e.psi
        unit := e.unit
        average := e.average }
    refine ⟨f, ?_⟩
    change t = FormationBounds.ensembleCost e
    exact he

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply UniqueBasisFormationRefutation.result
  intro ρ hp ht hr
  have hReference :
      SongChenDjokovic.rankOneDensity (SongChenDjokovic.Psi 0) =
        D5.S3.Quantum.PureState.PureStateHandshake.rankOneDensity
          (UniqueBasisFormationRefutation.Psi 0) := rfl
  calc
    FormationBounds.E_F ρ = SongChenDjokovic.E_F ρ :=
      (songChenDjokovicFormation_eq ρ).symm
    _ = SongChenDjokovic.E_F (SongChenDjokovic.rankOneDensity (SongChenDjokovic.Psi 0)) :=
      h ρ hp ht hr
    _ = FormationBounds.E_F (SongChenDjokovic.rankOneDensity (SongChenDjokovic.Psi 0)) :=
      songChenDjokovicFormation_eq _
    _ = _ := congrArg FormationBounds.E_F hReference
