import Results.Main

/- Source-level specialization for the pinned constantterm/gln project.
   It does not import Challenge. It does not formalize the classical arguments.
   This file requires the full external build; see README-zh.md. -/
set_option autoImplicit false

namespace ESProjection
open MainClauses.AbelianCuspForms
open CharactersWithLocalConditions (Fld)
open AbelianMotives.ClassicalResults₂.WeightOneSystems (HasseWeil)

theorem matching (K : Type) [Field K] [NumberField K] (f : WeightForm K) :
    ∃ P : Pair K ℂ, Matches P f := by
  have h := Results.weights_zero_one_iff_abelian_varieties
  obtain ⟨e, graph⟩ := (h.1.2 K).toCorrespondenceFinite.bijection
  obtain ⟨P, hP⟩ := Quot.exists_rep (e.symm (Quot.mk _ f))
  exact ⟨P, (graph P f).mp ((congrArg e hP).trans (e.apply_symm_apply _))⟩

theorem geometricFE (k : Fld) [NumberField k] (B : AbelianVariety k) :
    HasseWeil B := by
  have h := Results.weights_zero_one_iff_abelian_varieties
  exact (h.2.2.2.1 k).2.2.1 B

-- Alternative for Hilbert forms: the classical representation supplies t.
theorem galoisRoute (K : Type) [Field K] [NumberField K]
    (t : Rep K 2 2) (hs : Semisimple t) (hw : WeilOfWeightOne t) :
    ∃ (r : ℕ) (P : Fin r → Pair K (PadicAlgCl 2)), IsSum t P := by
  have h := Results.weights_zero_one_iff_abelian_varieties
  exact ((h.1.1 K 2).sum 2 t).mp ⟨hs, hw⟩

end ESProjection

#print axioms ESProjection.matching
#print axioms ESProjection.geometricFE
#print axioms ESProjection.galoisRoute
