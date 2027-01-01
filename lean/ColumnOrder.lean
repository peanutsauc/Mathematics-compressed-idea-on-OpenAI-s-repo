import Std

/-! One-sided adjugate in rank two for noncommuting additive operators.
Only the commutations used by the proof are imposed. -/
set_option warningAsError true
namespace Curve.ColumnOrder

abbrev Vec (ι : Type) := ι → Int
abbrev Op (ι : Type) := Vec ι → Vec ι
variable {ι : Type}

def SubLinear (a : Op ι) : Prop := ∀ x y i, a (fun j => x j - y j) i = a x i - a y i
def Comm (a b : Op ι) : Prop := ∀ x i, a (b x) i = b (a x) i
def det (a b c d : Op ι) (x : Vec ι) (i : ι) : Int := a (d x) i - c (b x) i

/-- Apply Y to adj(Y)(x,y). The determinant is in column order. -/
theorem rightAdj (a b c d : Op ι)
    (ha : SubLinear a) (hb : SubLinear b) (hc : SubLinear c) (hd : SubLinear d)
    (hab : Comm a b) (had : Comm a d) (hcb : Comm c b) (hcd : Comm c d)
    (x y : Vec ι) (i : ι) :
    let u := fun j => d x j - b y j
    let v := fun j => a y j - c x j
    a u i + b v i = det a b c d x i ∧ c u i + d v i = det a b c d y i := by
  dsimp only [det]
  rw [ha, hb, hc, hd, hab y i, had y i, hcb x i, hcd x i]
  omega

/-- A genuinely noncommuting first column, with second column (0,I). -/
def upper (x : Vec Bool) : Vec Bool := fun i => if i then 0 else x true
def lower (x : Vec Bool) : Vec Bool := fun i => if i then x false else 0
def first : Vec Bool := fun i => if i then 0 else 1

theorem reverseFails :
    upper (lower first) false - lower (upper first) false = 1 := by decide

/-- The commutator obstruction with both operators placed in one row. -/
theorem sharedRowFails :
    lower (upper first) false - upper (lower first) false ≠ 0 := by decide

end Curve.ColumnOrder
