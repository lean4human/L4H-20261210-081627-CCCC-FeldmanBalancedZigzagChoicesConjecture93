import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sets
import Mathlib.Data.ZMod.Basic

open scoped BigOperators

abbrev FeldmanZigzagForm := Fin 6

def feldmanZigzagII : FeldmanZigzagForm := 1
def feldmanZigzagIII : FeldmanZigzagForm := 2
def feldmanZigzagIV : FeldmanZigzagForm := 3
def feldmanZigzagV : FeldmanZigzagForm := 4

/-- The six ordered pairs in the order I through VI in Equation (2). -/
def feldmanZigzagFormPair (n k : Nat) (f : FeldmanZigzagForm) : ZMod n × ZMod n :=
  [((1 : ZMod n), (k : ZMod n) - 1),
    ((k : ZMod n), 1 - (k : ZMod n)),
    (-1, (k : ZMod n)),
    ((k : ZMod n) - 1, -(k : ZMod n)),
    (-(k : ZMod n), 1),
    (1 - (k : ZMod n), -1)].get f

def feldmanZigzagAllowedAtTwo (f : FeldmanZigzagForm) : Prop :=
  f = feldmanZigzagII ∨ f = feldmanZigzagIII ∨ f = feldmanZigzagIV ∨ f = feldmanZigzagV

instance (f : FeldmanZigzagForm) : Decidable (feldmanZigzagAllowedAtTwo f) := by
  simp only [feldmanZigzagAllowedAtTwo]
  infer_instance

/-- Index i represents class i + 2. Each choice retains its form label. -/
def FeldmanZigzagChoices (t : Nat) :=
  {choose : Fin (3 * t - 3) → FeldmanZigzagForm //
    ∀ i, i.val = 0 → feldmanZigzagAllowedAtTwo (choose i)}

noncomputable instance (t : Nat) : Fintype (FeldmanZigzagChoices t) := by
  classical
  unfold FeldmanZigzagChoices
  infer_instance

def feldmanZigzagClassIndex {t : Nat} (i : Fin (3 * t - 3)) : Nat := i.val + 2

def feldmanZigzagImbalance {t : Nat} (c : FeldmanZigzagChoices t) (v : ZMod (3 * t)) : Int :=
  ∑ i,
    let e := feldmanZigzagFormPair (3 * t) (feldmanZigzagClassIndex i) (c.1 i)
    (if e.1 = v then 1 else 0) - (if e.2 = v then 1 else 0)

def FeldmanZigzagBalanced {t : Nat} (c : FeldmanZigzagChoices t) : Prop :=
  ∀ v : ZMod (3 * t), v ≠ 0 → feldmanZigzagImbalance c v = 0

noncomputable instance {t : Nat} (c : FeldmanZigzagChoices t) :
    Decidable (FeldmanZigzagBalanced c) :=
  Classical.propDecidable _

noncomputable def feldmanZigzagCount (t : Nat) : Nat := by
  classical
  exact ((Finset.univ : Finset (FeldmanZigzagChoices t)).filter
    fun c => FeldmanZigzagBalanced c).card

/-- Feldman, arXiv:2609.26114v1, Conjecture 9.3, with the initial value a(2) = 4. -/
def wishpool_target_prop : Prop :=
  feldmanZigzagCount 2 = 4 ∧
    (∀ r : Nat, 2 ≤ r → feldmanZigzagCount (2 * r) = 4 * feldmanZigzagCount (2 * r - 1)) ∧
    (∀ r : Nat, 1 ≤ r → (2 * r) * feldmanZigzagCount (2 * r + 1) =
      6 * (2 * r - 1) * feldmanZigzagCount (2 * r))
