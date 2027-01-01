import Std

/-! Two independent translations in the rank-two determinant model.
All identities are polynomial identities over integers. -/
set_option warningAsError true
namespace Curve.HeckeRows

abbrev Row := Int × Int

structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int

def act (x : Row) (A : Mat) : Row :=
  (x.1*A.a + x.2*A.c, x.1*A.b + x.2*A.d)
def wedge (x y : Row) : Int := x.1*y.2 - x.2*y.1
def det (A : Mat) : Int := A.a*A.d - A.b*A.c
def tr (A : Mat) : Int := A.a + A.d
def shift (x : Row) (A : Mat) (t : Int) : Row :=
  (x.1 + t * (act x A).1, x.2 + t * (act x A).2)

theorem insert (x y : Row) (A : Mat) :
    wedge (act x A) y + wedge x (act y A) = tr A * wedge x y := by
  simp only [wedge, act, tr]
  grind

theorem both (x y : Row) (A : Mat) :
    wedge (act x A) (act y A) = det A * wedge x y := by
  simp only [wedge, act, det]
  grind

theorem polynomial (x y : Row) (A : Mat) (t : Int) :
    wedge (shift x A t) (shift y A t) =
      (1 + t * tr A + t^2 * det A) * wedge x y := by
  simp only [wedge, act, det, tr, shift]
  grind

theorem oneLeg (x y : Row) (A : Mat) :
    wedge (act (act x A) A) y - tr A * wedge (act x A) y + det A * wedge x y = 0 := by
  simp only [wedge, act, tr, det]
  grind

theorem nonzeroRecovers (x y : Row) (A : Mat) (z : Int)
    (nz : wedge x y ≠ 0)
    (h : wedge (act x A) y + wedge x (act y A) = z * wedge x y) :
    tr A = z := by
  rw [insert] at h
  exact Int.eq_of_mul_eq_mul_right nz h

theorem traceAlone :
    tr ⟨1,0,0,3⟩ = tr ⟨2,0,0,2⟩ ∧ det ⟨1,0,0,3⟩ ≠ det ⟨2,0,0,2⟩ := by decide

end Curve.HeckeRows
