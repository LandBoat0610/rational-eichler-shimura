import Init

/- Pure logic behind §6.1. The equivalence is used only through its right inverse.
   This file is deliberately independent of the external library. -/
namespace ESProof

universe u v

theorem chooseMatch {A : Type u} {B : Type v}
    {r : A → A → Prop} {s : B → B → Prop} {M : A → B → Prop}
    (e : Quot r → Quot s) (back : Quot s → Quot r)
    (rightInv : ∀ y, e (back y) = y)
    (graph : ∀ a b, e (Quot.mk r a) = Quot.mk s b ↔ M a b)
    (b : B) : ∃ a, M a b := by
  obtain ⟨a, ha⟩ := Quot.exists_rep (back (Quot.mk s b))
  exact ⟨a, (graph a b).mp ((congrArg e ha).trans (rightInv _))⟩

end ESProof

#print axioms ESProof.chooseMatch
