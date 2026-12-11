/-
  Part 6. Charts shaped by what was searched.
-/
import Mathlib

namespace RngScience.Selection

/-! ### The "most common seeds" chart -/

/-- The seeds a screen can report are the seeds in use that are also on its search list. -/
def reported (inUse searched : Finset ℕ) : Finset ℕ := inUse ∩ searched

/-- Every reported seed is on the search list. -/
theorem reported_subset (inUse searched : Finset ℕ) : reported inUse searched ⊆ searched :=
  Finset.inter_subset_right

/-- A seed off the list is never reported, however widely it is used. -/
theorem off_list_never_reported (inUse searched : Finset ℕ) (s : ℕ) (h : s ∉ searched) :
    s ∉ reported inUse searched := fun hs => h (reported_subset inUse searched hs)

/-- Two worlds that differ only off the list give the same chart. -/
theorem chart_blind_off_list (a b searched : Finset ℕ) (h : a ∩ searched = b ∩ searched) :
    reported a searched = reported b searched := h

/-- The list has 1,105 seeds.  That is under one in three million of the 32-bit seeds. -/
theorem search_list_share : (1105 : ℚ) / 2 ^ 32 < 1 / 3000000 := by norm_num

/-! ### Detection needs the seed to be on the list -/

/-- A value sequence is flagged when it equals the stream of some listed seed. -/
def flagged {S : Type*} (gen : ℕ → S) (searched : Finset ℕ) (d : S) : Prop :=
  ∃ s ∈ searched, gen s = d

/-- If different seeds give different streams, data from an unlisted seed is never flagged.
Not setting a seed is enough to avoid the screen. -/
theorem unlisted_seed_evades {S : Type*} (gen : ℕ → S) (hinj : Function.Injective gen)
    (searched : Finset ℕ) (s : ℕ) (h : s ∉ searched) : ¬ flagged gen searched (gen s) := by
  rintro ⟨t, ht, hts⟩
  exact h (hinj hts ▸ ht)

/-! ### Rates per journal -/

/-- A journal's rate over all its papers is the share of its papers that can be screened
times the rate among those. -/
def overallRate (screenableShare rateAmongScreenable : ℚ) : ℚ :=
  screenableShare * rateAmongScreenable

/-- Two journals with the same rate among screenable papers are ranked apart by data sharing
alone. -/
theorem same_rate_different_rank :
    overallRate (1 / 10) (1 / 1000) < overallRate (9 / 10) (1 / 1000) := by
  unfold overallRate; norm_num

/-- The ranking can reverse: a journal five times worse among screenable papers ranks better
overall because fewer of its papers share data. -/
theorem ranking_can_reverse :
    ∃ sA rA sB rB : ℚ, rA < rB ∧ overallRate sB rB < overallRate sA rA :=
  ⟨9 / 10, 1 / 1000, 1 / 10, 5 / 1000, by norm_num, by unfold overallRate; norm_num⟩

/-! ### Two screens that barely overlap -/

/-- Capture-recapture estimate of the number of cases from two screens that found `n₁` and
`n₂`, with `m` in common. -/
def lincolnPetersen (n₁ n₂ m : ℚ) : ℚ := n₁ * n₂ / m

/-- The smaller the overlap, the larger the implied number of cases. -/
theorem less_overlap_more_cases (n₁ n₂ m m' : ℚ) (h1 : 0 < n₁) (h2 : 0 < n₂) (hm : 0 < m)
    (hmm : m < m') : lincolnPetersen n₁ n₂ m' < lincolnPetersen n₁ n₂ m := by
  unfold lincolnPetersen
  exact div_lt_div_of_pos_left (mul_pos h1 h2) hm hmm

/-- If the two screens count the same thing, the share of the second screen's cases that the
first also found estimates the first screen's sensitivity.  Overlap under half means it
misses most cases. -/
theorem low_overlap_low_sensitivity (m n₂ : ℚ) (h2 : 0 < n₂) (h : 2 * m < n₂) :
    m / n₂ < 1 / 2 := by
  rw [div_lt_div_iff₀ h2 (by norm_num)]
  linarith

end RngScience.Selection
