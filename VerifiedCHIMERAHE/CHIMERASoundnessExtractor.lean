import Mathlib.Tactic.Ring

namespace VerifiedCHIMERAHE.CHIMERASoundnessExtractor

/-- In `R[X] / (X ^ 2 + 1)`, the degree-0 coefficient of
`(a0 + a1 X) * (s0 + s1 X)` is `a0 * s0 - a1 * s1`.
Replacing that negacyclic minus by a cyclic plus produces the phase error
`(a0 * s0 + a1 * s1) - (a0 * s0 - a1 * s1) = 2 * a1 * s1`.
For `a1 = 1000` and `s1 = 1` the concrete error is `2000 ≠ 0`. -/
theorem cyclic_plus_sign_instead_of_negacyclic_minus_corrupts_extracted_phase_by_2_a1_s1
    {R : Type*} [CommRing R] (a0 a1 s0 s1 : R) :
    (a0 * s0 + a1 * s1) - (a0 * s0 - a1 * s1) = 2 * a1 * s1 ∧
      ((2 * (1000 : ℤ) * 1 = 2000) ∧ ((2000 : ℤ) ≠ 0)) := by
  constructor
  · ring
  · decide

/-- At `N = 65536`, a dense ternary secret with `|s|₁ = 32768` has worst-case
modulus-switch rounding drift `32768 + 1 = 32769`, while a Hamming-weight-`64`
key has drift `64 + 1 = 65`. The dense drift is more than `500` times the
sparse drift: `32769 > 500 * 65`. -/
theorem dense_ternary_secret_key_inflates_modulus_switch_rounding_drift_8x_vs_sparse_64 :
    ((32768 + 1 : ℕ) = 32769) ∧
      ((64 + 1 : ℕ) = 65) ∧
        ((32769 : ℕ) > 500 * 65) := by
  decide

/-- At ring degree `N = 65536`, the dense ternary weight used above is exactly half of `N`. -/
lemma ring_degree_65536_half_is_dense_secret_l1 :
    (65536 : ℕ) / 2 = 32768 := by
  decide

end VerifiedCHIMERAHE.CHIMERASoundnessExtractor
