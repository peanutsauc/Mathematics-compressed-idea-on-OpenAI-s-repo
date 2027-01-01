import Std

/-! A real algebraic example for the stationary projection in Chapter 6.
We check polynomial reduction modulo t^6 - 2 and recovery after clearing
denominators. Irreducibility and the norm estimate are proved in the text. -/
set_option warningAsError true
namespace Curve.BranchCode

structure Sym where
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int
  f : Int

/-- Coefficients of u^t X u in increasing order for u=(1,t,t^2+t^3).
The output is a list of length six. -/
def coeff (X : Sym) : List Int :=
  [X.a+2*X.c, 2*X.d, X.b+2*X.e, 2*X.e+2*X.f, X.c+2*X.f, 2*X.c]

def value (t : Int) : List Int → Int
  | [] => 0
  | x :: xs => x + t * value t xs

def quad (X : Sym) (x y z : Int) : Int :=
  X.a*x^2 + X.b*y^2 + X.c*z^2 + 2*X.d*x*y + 2*X.e*x*z + 2*X.f*y*z

theorem reduction (X : Sym) (t : Int) :
    quad X 1 t (t^2+t^3) =
      value t (coeff X) + X.c*(t^6-2) := by
  simp only [quad, value, coeff]
  grind

theorem injective (X Y : Sym) (h : coeff X = coeff Y) : X = Y := by
  cases X
  cases Y
  simp only [coeff, List.cons.injEq, and_true] at h
  simp only [Sym.mk.injEq]
  omega

def outer (x y z : Int) : Sym :=
  ⟨x*x,y*y,z*z,x*y,x*z,y*z⟩

theorem projection (x y z p q r : Int) :
    quad (outer x y z) p q r = (x*p + y*q + z*r)^2 := by
  simp only [quad, outer]
  grind

def scale (k : Int) (X : Sym) : Sym :=
  ⟨k*X.a,k*X.b,k*X.c,k*X.d,k*X.e,k*X.f⟩

theorem crossMultiply (x y z p q r : Int)
    (h : coeff (scale (p*p+q*q+r*r) (outer x y z)) =
         coeff (scale (x*x+y*y+z*z) (outer p q r))) :
    scale (p*p+q*q+r*r) (outer x y z) =
    scale (x*x+y*y+z*z) (outer p q r) := injective _ _ h

end Curve.BranchCode
