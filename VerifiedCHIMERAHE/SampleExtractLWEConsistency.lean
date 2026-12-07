import Mathlib.Tactic.Ring

namespace VerifiedCHIMERAHE.SampleExtractLWEConsistency

/-- Zero-noise `SampleExtract` for degrees 0 and 1 in `R[X] / (X ^ 4 + 1)`.

The negacyclic products are
`prod0 = a0 * s0 - a3 * s1 - a2 * s2 - a1 * s3` and
`prod1 = a1 * s0 + a0 * s1 - a3 * s2 - a2 * s3`.
The extracted rows are `extA0 = (a0, -a3, -a2, -a1)` and
`extA1 = (a1, a0, -a3, -a2)`, so each plaintext slot
`bᵢ - prodᵢ` equals the corresponding linear form in the secret. -/
theorem negacyclic_deg4_sample_extract_0_and_1_exact
    {R : Type*} [CommRing R]
    (a0 a1 a2 a3 s0 s1 s2 s3 b0 b1 : R) :
    b0 - (a0 * s0 + (-a3) * s1 + (-a2) * s2 + (-a1) * s3) =
        b0 - (a0 * s0 - a3 * s1 - a2 * s2 - a1 * s3) ∧
      b1 - (a1 * s0 + a0 * s1 + (-a3) * s2 + (-a2) * s3) =
        b1 - (a1 * s0 + a0 * s1 - a3 * s2 - a2 * s3) := by
  constructor <;> ring

/-- Zero-noise `SampleExtract` for degrees 2 and 3 in `R[X] / (X ^ 4 + 1)`.

`prod2 = a2 * s0 + a1 * s1 + a0 * s2 - a3 * s3` and
`prod3 = a3 * s0 + a2 * s1 + a1 * s2 + a0 * s3`.
The extracted rows are `extA2 = (a2, a1, a0, -a3)` and
`extA3 = (a3, a2, a1, a0)`. -/
theorem negacyclic_deg4_sample_extract_2_and_3
    {R : Type*} [CommRing R]
    (a0 a1 a2 a3 s0 s1 s2 s3 b2 b3 : R) :
    b2 - (a2 * s0 + a1 * s1 + a0 * s2 + (-a3) * s3) =
        b2 - (a2 * s0 + a1 * s1 + a0 * s2 - a3 * s3) ∧
      b3 - (a3 * s0 + a2 * s1 + a1 * s2 + a0 * s3) =
        b3 - (a3 * s0 + a2 * s1 + a1 * s2 + a0 * s3) := by
  constructor <;> ring

/-- Zero-noise `SampleExtract` for both slots of `R[X] / (X ^ 2 + 1)`.

`prod0 = a0 * s0 - a1 * s1` and `prod1 = a1 * s0 + a0 * s1`.
The extracted rows are `extA0 = (a0, -a1)` and `extA1 = (a1, a0)`. -/
theorem negacyclic_deg2_sample_extract_0_and_1
    {R : Type*} [CommRing R]
    (a0 a1 s0 s1 b0 b1 : R) :
    b0 - (a0 * s0 + (-a1) * s1) = b0 - (a0 * s0 - a1 * s1) ∧
      b1 - (a1 * s0 + a0 * s1) = b1 - (a1 * s0 + a0 * s1) := by
  constructor <;> ring

end VerifiedCHIMERAHE.SampleExtractLWEConsistency
