/-
  Part 2. The fingerprint does not depend on scale or offset.

  A plotted coordinate is `a + b * value`, and a draw is `loc + scale * z`.  So the published
  numbers are a straight-line image of the generator's standard stream.  The detector looks up
  a ratio of differences, which this file proves is unchanged by any such map, and proves is
  the only thing that needs to agree.
-/
import Mathlib

namespace RngScience.Fingerprint

variable {K : Type*} [Field K]

/-- The fingerprint of three consecutive values. -/
def ratio (x0 x1 x2 : K) : K := (x2 - x0) / (x1 - x0)

/-- **Soundness.** A change of scale and offset leaves the fingerprint unchanged. -/
theorem ratio_affine (a b z0 z1 z2 : K) (hb : b ≠ 0) :
    ratio (a + b * z0) (a + b * z1) (a + b * z2) = ratio z0 z1 z2 := by
  unfold ratio
  rw [show a + b * z2 - (a + b * z0) = b * (z2 - z0) by ring,
    show a + b * z1 - (a + b * z0) = b * (z1 - z0) by ring]
  exact mul_div_mul_left _ _ hb

/-- **Completeness.** If two triples have the same fingerprint, one is a straight-line image
of the other. -/
theorem ratio_complete (x0 x1 x2 z0 z1 z2 : K) (hx : x1 ≠ x0) (hz : z1 ≠ z0)
    (h : ratio x0 x1 x2 = ratio z0 z1 z2) :
    ∃ a b : K, b ≠ 0 ∧ x0 = a + b * z0 ∧ x1 = a + b * z1 ∧ x2 = a + b * z2 := by
  have hx' : x1 - x0 ≠ 0 := sub_ne_zero.mpr hx
  have hz' : z1 - z0 ≠ 0 := sub_ne_zero.mpr hz
  unfold ratio at h
  rw [div_eq_div_iff hx' hz'] at h
  refine ⟨x0 - (x1 - x0) / (z1 - z0) * z0, (x1 - x0) / (z1 - z0), div_ne_zero hx' hz', ?_, ?_, ?_⟩
  · ring
  · field_simp
    ring
  · field_simp
    linear_combination h

/-- The fingerprint of four values is a pair of ratios; it is invariant too. -/
theorem fingerprint4_affine (a b z0 z1 z2 z3 : K) (hb : b ≠ 0) :
    (ratio (a + b * z0) (a + b * z1) (a + b * z2), ratio (a + b * z0) (a + b * z1) (a + b * z3))
      = (ratio z0 z1 z2, ratio z0 z1 z3) := by
  rw [ratio_affine a b z0 z1 z2 hb, ratio_affine a b z0 z1 z3 hb]

end RngScience.Fingerprint
