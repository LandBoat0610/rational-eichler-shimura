import Lean

/-!
  Small independent checks for the accompanying note.  Tested against Lean 4.12.0.
  No mathlib or constantterm/gln import.  This is NOT a formalization of the
  cohomological duality, the Hecke correspondence, or arithmetic geometry.

  Model for Cl(K) of order two: the two coordinates label the intersection
  and quotient ideals of a cusp. A component has fixed xor of these labels.
  `step` encodes the transpose AFTER the geometric lattice count.
-/
namespace ESChecks

abbrev F := Bool → Bool → Int

def eps : Bool → Int | false => 1 | true => -1

def h : F := fun a _ => eps a

def component (c : Bool → Int) : F := fun a b => c (Bool.xor a b)

def step (q : Int) (e : Bool) (f : F) : F :=
  fun a b => f (Bool.xor a e) b + q * f a (Bool.xor b e)

-- The class is nonzero modulo functions pulled back from components.
theorem survives : ¬ ∃ c : Bool → Int, h = component c := by
  rintro ⟨c, hc⟩
  have l : (1 : Int) = c false := congrFun (congrFun hc false) false
  have r : (-1 : Int) = c false := congrFun (congrFun hc true) true
  omega

-- The transfer preserves the subspace one must quotient out.
theorem descends (q : Int) (e : Bool) (c : Bool → Int) :
    step q e (component c) = component (fun x => (1+q) * c (Bool.xor x e)) := by
  funext a b
  cases a <;> cases b <;> cases e <;>
    simp [step, component, Int.add_mul]

theorem boundaryEigen (q : Int) (e a b : Bool) :
    step q e h a b = (q + eps e) * h a b := by
  cases a <;> cases e <;> simp [step, h, eps] <;> omega

-- A polynomial in good Hecke operators, acting on the dual eigenline.
-- `plus` and `act` suffice: distribute products before evaluating.
inductive Word where
  | constant : Int → Word
  | plus : Word → Word → Word
  | act : Int → Bool → Word → Word

def value : Word → Int
  | .constant n => n
  | .plus f g => value f + value g
  | .act q e f => (q + eps e) * value f

def applyWord : Word → F → F
  | .constant n, x => fun a b => n * x a b
  | .plus f g, x => fun a b => applyWord f x a b + applyWord g x a b
  | .act q e f, x => step q e (applyWord f x)

theorem eigenWord (w : Word) (a b : Bool) :
    applyWord w h a b = value w * h a b := by
  induction w generalizing a b with
  | constant n => rfl
  | plus f g hf hg => simp only [applyWord, value, hf, hg, Int.add_mul]
  | act q e f hf =>
    simp only [applyWord, value, step, hf]
    rw [Int.mul_left_comm q, ← Int.mul_add]
    change value f * step q e h a b = _
    rw [boundaryEigen, ← Int.mul_assoc, Int.mul_comm (value f)]

-- In the quotient, equality of the two actions forces equality of their values.
theorem respectsRelations (w z : Word) (c : Bool → Int)
    (he : ∀ a b, applyWord w h a b - applyWord z h a b = component c a b) :
    value w = value z := by
  have h₀ := he false false
  have h₁ := he true true
  simp [eigenWord, component, h, eps] at h₀ h₁
  omega

theorem normTwo : (2 : Int) + eps true ≠ 3 ∧ (2 : Int) + eps true ≠ -3 := by decide

theorem zeroPoints (q : Int) (d : Nat) (hd : 0 < d) :
    ¬ 0 < (1 + q - (q + eps false)) ^ d := by
  have hz : 1 + q - (q + eps false) = 0 := by change 1 + q - (q + 1) = 0; omega
  rw [hz]
  cases d with
  | zero => omega
  | succ n => simp [Int.pow_succ]

-- g has norm 5 and g^2 has trace 10. If g fixes a nonzero point of
-- B[3], then g^2 does too. Here `fixed` records that implication only.
theorem modThree (d : Nat) (hd : d = 1 ∨ d = 2)
    (fixed : 3 ∣ (1 + 5 - 0 : Nat) ^ d → 3 ∣ (1 + 5^2 - 10 : Nat) ^ d) : False := by
  rcases hd with rfl | rfl <;> revert fixed <;> decide

-- Numerical projection of the rank, index and real-place formulas.
theorem rankTwo (g d : Nat) (hd : d ∣ 2) (hg : 2*g = 2*d*1) :
    g = d ∧ (d = 1 ∨ d = 2) ∧ (2*d ∣ 2 → d = 1) := by
  have hle := Nat.le_of_dvd (by decide : 0 < 2) hd
  have hne : d ≠ 0 := by
    intro h0
    subst d
    simp at hd
  refine ⟨by omega, by omega, ?_⟩
  intro hr
  have := Nat.le_of_dvd (by decide : 0 < 2) hr
  omega

#print axioms respectsRelations
#print axioms survives
#print axioms descends
#print axioms boundaryEigen
#print axioms normTwo
#print axioms zeroPoints
#print axioms modThree
#print axioms rankTwo
end ESChecks
