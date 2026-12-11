/-
  Part 5. The estimate that "over 1%" is plausible.

  The post multiplies four numbers.  This file checks the source of the first, shows the chain
  is linear in an unsourced input, and compares its output with the post's own measurement.
-/
import Mathlib

namespace RngScience.Fermi

/-! ### The survey figure -/

/-- The cited survey reports fabrication at 4.3% and falsification at 4.2% of respondents. -/
def fabrication : ℚ := 43 / 1000
def falsification : ℚ := 42 / 1000

/-- The post's "8%" is the two added together. -/
theorem eight_percent_is_a_sum : fabrication + falsification = 85 / 1000 := by
  unfold fabrication falsification; norm_num

/-- Adding them is right only if nobody did both.  With any overlap the share who did either
is smaller. -/
theorem either_le_sum (overlap : ℚ) (h : 0 ≤ overlap) :
    fabrication + falsification - overlap ≤ fabrication + falsification := by linarith

/-- A share of researchers is not a share of papers.  If a share `r` of researchers each
fabricated in one of their `k` papers, the share of papers affected is `r / k`. -/
theorem papers_from_researchers (f n k : ℚ) (hn : n ≠ 0) (hk : k ≠ 0) :
    f / (n * k) = f / n / k := by
  field_simp

/-- For researchers with ten or more papers in the period, that is at least ten times lower. -/
theorem paper_rate_le (r : ℚ) (k : ℕ) (hr : 0 ≤ r) (hk : 10 ≤ k) : r / k ≤ r / 10 := by
  have h : (10 : ℚ) ≤ k := by exact_mod_cast hk
  exact div_le_div_of_nonneg_left hr (by norm_num) h

/-! ### The chain -/

/-- The post's chain, with the unsourced "share of fabrication that uses a generator" left as
a variable `x`: 10% of papers × `x` × 5% share data, × 4/3 for figures, × 1/4 for fixed seeds. -/
def detectable (x : ℚ) : ℚ := 1 / 10 * x * (1 / 20) * (4 / 3) * (1 / 4)

/-- With the post's `x = 30%` the chain gives its 0.05%. -/
theorem chain_at_30_percent : detectable (3 / 10) = 5 / 10000 := by
  unfold detectable; norm_num

/-- The intermediate steps as the post states them. -/
theorem chain_steps :
    (1 / 10 : ℚ) * (3 / 10) = 3 / 100 ∧
    (3 / 100 : ℚ) * (1 / 20) = 15 / 10000 ∧
    (15 / 10000 : ℚ) * (4 / 3) = 20 / 10000 ∧
    (20 / 10000 : ℚ) * (1 / 4) = 5 / 10000 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num

/-- The chain is proportional to the unsourced input. -/
theorem chain_is_linear (x : ℚ) : detectable x = x / 600 := by
  unfold detectable; ring

/-! ### Against the measurement -/

/-- What the screen found: 419 papers in 7,965,839. -/
def observed : ℚ := 419 / 7965839

/-- The observed rate is the post's 0.0052%, to the stated precision. -/
theorem observed_is_52_per_million : 52 / 1000000 < observed ∧ observed < 53 / 1000000 := by
  unfold observed; constructor <;> norm_num

/-- The chain predicts more than nine times what was found. -/
theorem prediction_exceeds_observation : 9 * observed < detectable (3 / 10) := by
  unfold observed detectable; norm_num

/-- Holding the other inputs fixed, the measurement corresponds to a generator share of
about 3%, not 30%. -/
theorem implied_generator_share :
    ∃ x : ℚ, detectable x = observed ∧ 3 / 100 < x ∧ x < 4 / 100 := by
  refine ⟨600 * observed, ?_, ?_, ?_⟩
  · rw [chain_is_linear]; ring
  · unfold observed; norm_num
  · unfold observed; norm_num

/-- The "16,500 papers" figure is the stated 0.025% of 66 million documents. -/
theorem sixteen_thousand_five_hundred : (66000000 : ℚ) * (25 / 100000) = 16500 := by norm_num

/-- That "conservative" rate is more than 4.7 times the rate that was measured. -/
theorem conservative_rate_is_not_conservative : 47 / 10 * observed < 25 / 100000 := by
  unfold observed; norm_num

/-- At the measured rate the same 66 million documents give under 3,500. -/
theorem at_measured_rate : (66000000 : ℚ) * observed < 3500 := by
  unfold observed; norm_num

/-- The partner's figure for one journal is more than six times the post's own. -/
theorem partner_gap : (6 : ℚ) < (45 / 10000) / (73 / 100000) := by norm_num

end RngScience.Fermi
