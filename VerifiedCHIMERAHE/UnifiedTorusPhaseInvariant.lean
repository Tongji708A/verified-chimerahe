import Mathlib.Tactic.Ring

namespace VerifiedCHIMERAHE.UnifiedTorusPhaseInvariant

/-- Exact integer divisor modulus switch: the scaled phase after splitting
`b` and `a · s` into a multiple of `k` plus a remainder equals the original
noise corrected by the remainder difference. -/
theorem exact_integer_divisor_modulus_switch_scales_phase_linearly
    (a_dot_s b delta_big delta_small k m e b_sw r_b as_sw r_as : Int)
    (hphase : b - a_dot_s = delta_big * m + e)
    (hdelta : delta_big = k * delta_small)
    (hb : b = k * b_sw + r_b)
    (has_ : a_dot_s = k * as_sw + r_as) :
    k * (b_sw - as_sw - delta_small * m) = e - (r_b - r_as) := by
  subst hdelta
  subst hb
  subst has_
  rw [← sub_eq_zero]
  have hdiff :
      k * (b_sw - as_sw - delta_small * m) - (e - (r_b - r_as)) =
        (k * b_sw + r_b) - (k * as_sw + r_as) - (k * delta_small * m + e) := by
    ring
  rw [hdiff, hphase]
  ring

/-- Shared RLWE phase `b - a * s` used by BFV, CKKS, and TFHE decryption. -/
def rlwePhase {R : Type*} [CommRing R] (a b s : R) : R :=
  b - a * s

/-- The phase is additively homomorphic in the ciphertext pair `(a, b)` for a fixed secret. -/
theorem bfv_ckks_tfhe_share_identical_linear_decryption_functional
    {R : Type*} [CommRing R] (a1 a2 b1 b2 s : R) :
    rlwePhase (a1 + a2) (b1 + b2) s =
      rlwePhase a1 b1 s + rlwePhase a2 b2 s := by
  unfold rlwePhase
  ring

/-- Negating both ciphertext components negates the shared RLWE phase. -/
lemma rlwePhase_neg {R : Type*} [CommRing R] (a b s : R) :
    rlwePhase (-a) (-b) s = -rlwePhase a b s := by
  unfold rlwePhase
  ring

end VerifiedCHIMERAHE.UnifiedTorusPhaseInvariant
