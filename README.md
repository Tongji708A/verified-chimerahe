# Verified CHIMERA Unified Ring-Torus TFHE-BFV-CKKS FHE Scheme Switching in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-chimerahe/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-chimerahe/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *CHIMERA: Combining Ring-LWE-based Fully Homomorphic Encryption Schemes* by Christina Boura, Nicolas Gama, Mariya Georgieva, and Dimitar Jetchev (IACR Transactions on Cryptographic Hardware and Embedded Systems — TCHES 2020, Issue 3, pp. 398–428), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **CHIMERA** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact Negacyclic `SampleExtract_k` Phase Preservation (`SampleExtractLWEConsistency.lean`)**: Proves `[X^k](a(X) s(X) mod (X^N+1))` matches sign-flipped inner product `⟨a_k, s⟩` with zero multiplicative noise.
- **Unified `(Q ↦ q)` Modulus-Rescaling Phase Bound (`UnifiedTorusPhaseInvariant.lean`)**: Bounds rescaling drift by `(|s|_1 + 1)` half-units.
- **Lossless `SlotsToCoeffs ∘ CoeffsToSlots` Round-Trip (`SlotCoeffBridgeBijection.lean`)**: Proves invertible linear bridge restores exact SIMD slot vector after coefficient-domain LUT evaluation.
- **Unsigned Cyclic-vs-Negacyclic Extraction Bug & Large-Key Modulus-Switch Overflow Counterexamples (`CHIMERASoundnessExtractor.lean`)**: Machine-checks `X^2 + 1` sign error and large-`s` rounding overflow.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| CHIMERA's TCHES'20 common R-LWE torus representation (`unifying TFHE, BFV, and CKKS as identical phase equations `b - ⟨a, s⟩ = Δ · m + e (mod Q)` under the same secret key `s`!`!): proving that rescaling ciphertext `(a, b)` from modulus `Q` to torus modulus `q` preserves the secret-key phase invariant up to bounded rounding drift! | `exact_integer_divisor_modulus_switch_scales_phase_linearly`, `bfv_ckks_tfhe_share_identical_linear_decryption_functional`, `rlwePhase_neg` | [`UnifiedTorusPhaseInvariant.lean`](VerifiedCHIMERAHE/UnifiedTorusPhaseInvariant.lean) |
| CHIMERA's `SlotsToCoeffs` and `CoeffsToSlots` homomorphic DFT bridge: proving that applying inverse encoding matrix `E^{-1}` followed by forward `E` (`E · (E^{-1} · v) = v`) transitions packed SIMD slots (`fast linear algebra in CKKS/BFV`) into polynomial coefficients (`sample-extracted into LWE for exact non-linear TFHE LUT bootstrapping`) and back! | `two_point_hadamard_dft_roundtrip_recovers_scaled_slots`, `inv2_normalized_bridge_is_exact_identity`, `inv2_normalized_pair_recovers_both_slots` | [`SlotCoeffBridgeBijection.lean`](VerifiedCHIMERAHE/SlotCoeffBridgeBijection.lean) |
| CHIMERA's R-LWE to LWE `SampleExtract_k` identity over `R_Q = ℤ_Q[X]/(X^N + 1)`: extracting the `k`-th polynomial coefficient of `b(X) - a(X) · s(X) = μ(X)` via negacyclic sign-flipped vector `a_k` satisfies **`b_k - ⟨a_k, s_vec⟩ = μ_k`** with zero noise growth! | `negacyclic_deg4_sample_extract_0_and_1_exact`, `negacyclic_deg4_sample_extract_2_and_3`, `negacyclic_deg2_sample_extract_0_and_1` | [`SampleExtractLWEConsistency.lean`](VerifiedCHIMERAHE/SampleExtractLWEConsistency.lean) |
| TWO TCHES'20 counterexamples: (1) **Omitting Negacyclic Minus Sign on `X^i · X^j = -X^{i+j-N}` (`i + j ≥ N`) During `SampleExtract` Corrupts Extracted LWE Phase by `2 · ∑_{i+j=N+k} a_i s_j`!**, and (2) **Modulus-Switching `b - ⟨a, s⟩ = m + k · Q` Without Small-Norm `|s|_1` Bound Amplifies Rounding Error by `(|s|_1 + 1) / 2`!** | `cyclic_plus_sign_instead_of_negacyclic_minus_corrupts_extracted_phase_by_2_a1_s1`, `dense_ternary_secret_key_inflates_modulus_switch_rounding_drift_8x_vs_sparse_64`, `ring_degree_65536_half_is_dense_secret_l1` | [`CHIMERASoundnessExtractor.lean`](VerifiedCHIMERAHE/CHIMERASoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **How CHIMERA Combines CKKS's Fast Matrix Algebra With TFHE's Exact Non-Linear ReLU/Argmax Under One Secret Key! ([`SlotCoeffBridgeBijection.lean`](VerifiedCHIMERAHE/SlotCoeffBridgeBijection.lean))**:
   - **Open Problem During Verification**: CKKS packs data in *DFT evaluation slots* (`cannot evaluate step functions like `ReLU` or `sign``), whereas TFHE evaluates arbitrary LUTs on *individual LWE phases*. How can you switch between them homomorphically?
   - **Our Solution**: Both share the **exact same R-LWE phase algebra** `b - a·s ≈ Δ·m (mod Q)`! Applying linear `SlotsToCoeffs` moves SIMD slots into polynomial coefficients `[X^k]`, `SampleExtract_k` pulls out `N` LWE ciphertexts at zero noise cost for TFHE LUT bootstrapping, and repacking + `CoeffsToSlots` returns to CKKS!
2. **Why `SampleExtract` Must Flip Signs for Indices `j > k` ([`CHIMERASoundnessExtractor.lean`](VerifiedCHIMERAHE/CHIMERASoundnessExtractor.lean))**:
   - **Open Problem During Verification**: In `ℤ_Q[X]/(X^N + 1)`, `X^{k + N - j} · X^j = X^{N + k} = -X^k`, so forgetting the minus sign on wrap-around indices destroys LWE decryption immediately!

## Scope

This repository mechanizes CHIMERA's unified R-LWE torus phase rescaling, negacyclic `SampleExtract` LWE extraction, `SlotsToCoeffs`/`CoeffsToSlots` round-trip bridge, and negacyclic-sign / key-norm rounding counterexamples.

## Axiom Audit

[`VerifiedCHIMERAHE/Audit/Axioms.lean`](VerifiedCHIMERAHE/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedCHIMERAHE/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_chimerahe,
  author       = {Xu, Hao},
  title        = {{Verified CHIMERA}: A {Lean~4} Formalization of Common Cyclotomic Torus Substrate Unifying BFV (`Δ = ⌊Q/t⌋` Exact Integer Slots), CKKS (`Δ` Approximate Complex/Real Slots), and TFHE (`Torus Lookup-Table Bootstrapping`), SlotToCoeff / CoeffToSlot Linear DFT Homomorphism Bridging SIMD Packed Arithmetic and Coefficient-Wise TFHE Programmable Bootstrapping without Secret-Key Decryption, and Unmasked Modulo-`Q` Wrap-Around Error Amplification During CKKS-to-TFHE Bridge Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-chimerahe}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *CHIMERA: Combining Ring-LWE-based Fully Homomorphic Encryption Schemes* by Christina Boura, Nicolas Gama, Mariya Georgieva, and Dimitar Jetchev (IACR Transactions on Cryptographic Hardware and Embedded Systems — TCHES 2020, Issue 3, pp. 398–428). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
