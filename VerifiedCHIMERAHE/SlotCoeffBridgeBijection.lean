import Mathlib.Tactic.Ring

namespace VerifiedCHIMERAHE.SlotCoeffBridgeBijection

variable {R : Type*} [CommRing R]

abbrev s2c0 (s0 s1 : R) : R := s0 + s1

abbrev s2c1 (s0 s1 : R) : R := s0 - s1

abbrev c2s0 (c0 c1 : R) : R := c0 + c1

abbrev c2s1 (c0 c1 : R) : R := c0 - c1

theorem two_point_hadamard_dft_roundtrip_recovers_scaled_slots (s0 s1 : R) :
    c2s0 (s2c0 s0 s1) (s2c1 s0 s1) = 2 * s0 ∧
      c2s1 (s2c0 s0 s1) (s2c1 s0 s1) = 2 * s1 := by
  constructor <;> ring

theorem inv2_normalized_bridge_is_exact_identity (inv2 s0 : R) :
    inv2 * 2 = (1 : R) → inv2 * (2 * s0) = s0 := by
  intro h
  calc
    inv2 * (2 * s0) = (inv2 * 2) * s0 := by ring
    _ = s0 := by rw [h]; ring

theorem inv2_normalized_pair_recovers_both_slots (inv2 s0 s1 : R) :
    inv2 * 2 = (1 : R) →
      inv2 * (2 * s0) = s0 ∧ inv2 * (2 * s1) = s1 := by
  intro h
  constructor
  · exact inv2_normalized_bridge_is_exact_identity inv2 s0 h
  · exact inv2_normalized_bridge_is_exact_identity inv2 s1 h

end VerifiedCHIMERAHE.SlotCoeffBridgeBijection
