import Std

/-! Four stationary-component measurements in an orthonormal 3-space.
An integer model of the polynomial argument after clearing denominators. -/
set_option warningAsError true
namespace Curve.SpectralWeights

def det (a b c d e f : Int) : Int :=
  a*b*c + 2*d*e*f - a*f^2 - b*e^2 - c*d^2

theorem singular (x y z u v w : Int) :
    det (x*x-u*u) (y*y-v*v) (z*z-w*w) (x*y-u*v) (x*z-u*w) (y*z-v*w) = 0 := by
  simp only [det]
  grind

theorem kernel (a b c d e f : Int) (trace : a+b+c = 0)
    (p : a+c+2*e = 0) (q : a+c-2*e = 0) (r : b+c+2*f = 0)
    (s : 9*a+16*b+25*c+24*d+30*e+40*f = 0) :
    a = -6*d ∧ b = 0 ∧ c = 6*d ∧ e = 0 ∧ f = -3*d := by omega

theorem kernelDet (d : Int) : det (-6*d) 0 (6*d) d 0 (-3*d) = 48*d*d*d := by
  simp only [det]
  grind

theorem unique (a b c d e f : Int) (trace : a+b+c = 0)
    (p : a+c+2*e = 0) (q : a+c-2*e = 0) (r : b+c+2*f = 0)
    (s : 9*a+16*b+25*c+24*d+30*e+40*f = 0) (low : det a b c d e f = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ e = 0 ∧ f = 0 := by
  obtain ⟨ha,hb,hc,he,hf⟩ := kernel a b c d e f trace p q r s
  rw [ha,hb,hc,he,hf,kernelDet] at low
  have hd : d = 0 := by
    by_cases h : d = 0
    · exact h
    · have pos : (48 : Int) ≠ 0 := by decide
      exact False.elim ((Int.mul_ne_zero (Int.mul_ne_zero (Int.mul_ne_zero pos h) h) h) low)
  omega

theorem lagrange (x y z u v w : Int) :
    (x^2+y^2+z^2)*(u^2+v^2+w^2) =
    (x*u+y*v+z*w)^2 + (y*w-z*v)^2 + (z*u-x*w)^2 + (x*v-y*u)^2 := by grind

end Curve.SpectralWeights
