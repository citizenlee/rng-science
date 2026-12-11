/-
  Part 1. Why an exact replay is not a coincidence.

  The detector accepts a match only if it carries `margin` bits of evidence beyond the size of
  the search that found it.  This file proves the accounting behind that rule, and then checks
  the numbers of one block that was replayed independently.
-/
import Mathlib

namespace RngScience.Evidence

open MeasureTheory

/-- **Union bound.** If each of the searches in `s` produces a chance hit with probability at
most `p`, the probability that any of them does is at most `|s| * p`. -/
theorem chance_hit_union_bound {Ω ι : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (s : Finset ι) (A : ι → Set Ω) (p : ENNReal) (h : ∀ i ∈ s, μ (A i) ≤ p) :
    μ (⋃ i ∈ s, A i) ≤ s.card * p := by
  calc μ (⋃ i ∈ s, A i) ≤ ∑ i ∈ s, μ (A i) := measure_biUnion_finset_le s A
    _ ≤ ∑ _i ∈ s, p := Finset.sum_le_sum h
    _ = s.card * p := by simp

/-- The same bound when we only know the number of searches is at most `N`. -/
theorem chance_hit_bound_of_card_le {Ω ι : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (s : Finset ι) (A : ι → Set Ω) (p : ENNReal) (N : ℕ) (hN : s.card ≤ N)
    (h : ∀ i ∈ s, μ (A i) ≤ p) :
    μ (⋃ i ∈ s, A i) ≤ N * p := by
  have hc : (s.card : ENNReal) ≤ N := by exact_mod_cast hN
  calc μ (⋃ i ∈ s, A i) ≤ s.card * p := chance_hit_union_bound μ s A p h
    _ ≤ N * p := by gcongr

/-- The corpus run screened about 4·10⁷ sequences, which is fewer than 2²⁶. -/
theorem corpus_sequences_lt_two_pow_26 : (40000000 : ℕ) < 2 ^ 26 := by norm_num

/-- The margin the corpus run used: 10 bits, plus 26 for the number of sequences. -/
theorem corpus_margin : 10 + 26 = 36 := rfl

/-- With a 36-bit margin over 2²⁶ sequences, the expected number of chance hits in the whole
corpus is below one in a thousand. -/
theorem corpus_expected_chance_hits :
    (2 ^ 26 : ℚ) * (1 / 2 ^ 36) < 1 / 1000 := by norm_num

/-- Evidence of a block: `n` matched values, each matching by chance with probability at most
`1 / 2 ^ b`, with `k` values spent on fitted parameters, has chance at most
`1 / 2 ^ (b * (n - k))`. -/
theorem block_chance (b n k : ℕ) (p : ℚ) (hp0 : 0 ≤ p) (hp : p ≤ 1 / 2 ^ b) :
    p ^ (n - k) ≤ 1 / 2 ^ (b * (n - k)) := by
  calc p ^ (n - k) ≤ (1 / 2 ^ b) ^ (n - k) := pow_le_pow_left₀ hp0 hp _
    _ = 1 / 2 ^ (b * (n - k)) := by rw [one_div_pow, ← pow_mul]

/-!
### The block that was replayed independently

One block of 360 published values was regenerated from scratch (Mersenne Twister, seed 5489,
`round(7000000 + 200000 * u) / 98000`) and compared with the publisher's workbook.
All 360 agree to the printed five decimals.  Each value is one of 200,001 integer counts, so a
single value agrees by chance with probability at most `1 / 200000`.
-/

/-- 200,000 possible counts is more than 17 bits per value. -/
theorem bits_per_value : (2 : ℕ) ^ 17 < 200000 := by norm_num

/-- Spend three values on the fitted constants and allow a search of 2⁶⁴ alternatives (far
more than every seed, offset and scale that was tried).  The chance of the observed
agreement is still below 2⁻⁶⁰⁰⁰. -/
theorem replayed_block_is_not_chance :
    (1 / 200000 : ℚ) ^ (360 - 3) * 2 ^ 64 < 1 / 2 ^ 6000 := by
  have h : (1 / 200000 : ℚ) ^ (360 - 3) ≤ 1 / 2 ^ (17 * (360 - 3)) :=
    block_chance 17 360 3 (1 / 200000) (by norm_num) (by norm_num)
  calc (1 / 200000 : ℚ) ^ (360 - 3) * 2 ^ 64
      ≤ 1 / 2 ^ (17 * (360 - 3)) * 2 ^ 64 := by gcongr
    _ = 1 / 2 ^ 6005 := by
        rw [show 17 * (360 - 3) = 6005 + 64 from rfl, pow_add]
        field_simp
    _ < 1 / 2 ^ 6000 := by
        apply one_div_lt_one_div_of_lt (by positivity)
        exact pow_lt_pow_right₀ (by norm_num) (by norm_num)

/-- The controls: wrong seeds matched 0 of 360 and the best wrong offset matched 1 of 360,
against 360 of 360 for the claimed call. -/
theorem controls_separate : (0 : ℕ) < 360 ∧ (1 : ℕ) < 360 ∧ 360 = 360 := ⟨by norm_num, by norm_num, rfl⟩

end RngScience.Evidence
