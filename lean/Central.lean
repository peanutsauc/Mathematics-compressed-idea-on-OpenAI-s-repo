import Deep
import Std

/-!
# The central weight and the last comparison
Only additive valuations and exact specialization of rational samples
are formalized. All line identifications are explicit hypotheses.
-/
set_option warningAsError true

namespace Central

theorem pairingDet (e b : Int) (sign : e = 1 ∨ e = -1) :
    0 * b - e*e = -1 := by
  rcases sign with h | h <;> rw [h] <;> grind

theorem selfDualDegree (d a : Int) (selfDual : d = -d + a) (unit : a = 0) :
    d = 0 := by omega

theorem contract (z m line quo finite omitted extended L : Int)
    (index : z + m = quo + finite - line)
    (unimodular : line = 0)
    (evaluation : quo = L + extended)
    (condition : finite = omitted - extended) :
    z + m = L + omitted := by omega

theorem centralDefect (z m line quo finite omitted extended L B : Int)
    (index : z + m = quo + finite - line)
    (selfDual : line = -line)
    (evaluation : quo = L + extended)
    (condition : finite = omitted - extended)
    (volume : m = B + omitted) :
    z = L - B := by
  have unit := selfDualDegree line 0 (by omega) rfl
  have eq := contract z m line quo finite omitted extended L
    index unit evaluation condition
  omega

/-- Valuations in specified integral bases. No central defect formula
or vanishing of the section's valuation is a field of this structure. -/
structure Data where
  z : Int
  m : Int
  line : Int
  quo : Int
  finite : Int
  omitted : Int
  extended : Int
  L : Int
  B : Int
  index : z + m = quo + finite - line
  selfDual : line = -line
  evaluation : quo = L + extended
  condition : finite = omitted - extended
  volume : m = B + omitted

theorem readDefect (D : Data) : D.z = D.L - D.B :=
  centralDefect _ _ _ _ _ _ _ _ _ D.index D.selfDual D.evaluation
    D.condition D.volume

/-- At prime p only the p-th progression is used. -/
theorem allPlaces {I : Type} (a d : Nat → Nat)
    (pos : ∀ n, 0 < d n) (bounded : Deep.Controlled a d)
    (limit : Deep.TendsToOne a d)
    (branch : I → Nat → Prop) (prog : ∀ p, Deep.Progression (branch p))
    (v w : I → Nat → Int)
    (stable : ∀ p n, branch p n → v p n = v p 0 ∧ w p n = w p 0)
    (exactValue : ∀ p n, branch p n → a n = d n → v p n = w p n)
    (X Y : I → Data) (atX : ∀ p, v p 0 = (X p).z)
    (atY : ∀ p, w p 0 = (Y p).z)
    (anchor : ∀ p, (Y p).L = (Y p).B) :
    ∀ p, (X p).L = (X p).B := by
  intro p
  have eq := Deep.specialize a d pos bounded limit (branch p) (prog p)
    (v p) (w p) 0 (stable p) (exactValue p)
  rw [atX p, atY p, readDefect, readDefect, anchor p] at eq
  omega

theorem centeredOrder (r a t z o : Int)
    (zero : t = 0) (base : z = 0) (one : o = 1)
    (product : a + r*z = t + r*o) : a = r := by
  rw [zero, base, one] at product
  simpa using product

theorem centeredValue (r f t z o : Rat)
    (calibrated : t = 0) (slope : z = o)
    (product : f + r*z = t + r*o) : f = 0 := by
  rw [calibrated, slope] at product
  grind

end Central
