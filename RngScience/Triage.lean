/-
  Part 3. What "33 of 34 correct" supports.

  The list of flagged papers was produced by an AI triage step.  A person checked 34 of them
  and agreed with 33.  This file works out what accuracy that sample can and cannot rule out.
-/
import Mathlib

namespace RngScience.Triage

/-- Probability of at least 33 agreements in 34 independent checks, when each check agrees
with probability `p`. -/
def tail (p : ℚ) : ℚ := p ^ 34 + 34 * p ^ 33 * (1 - p)

/-- `tail` is the upper tail of the binomial distribution with 34 trials. -/
theorem tail_is_binomial (p : ℚ) :
    tail p = (Nat.choose 34 34 : ℚ) * p ^ 34 * (1 - p) ^ 0
           + (Nat.choose 34 33 : ℚ) * p ^ 33 * (1 - p) ^ 1 := by
  have h33 : Nat.choose 34 33 = 34 := by decide
  rw [Nat.choose_self, h33]
  unfold tail
  push_cast
  ring

/-- An exact one-sided test at the 2.5% level cannot reject a true accuracy of 85%. -/
theorem cannot_reject_85 : (1 / 40 : ℚ) ≤ tail (17 / 20) := by
  unfold tail; norm_num

/-- The same test does reject 84%.  So the exact lower bound lies between 84% and 85%. -/
theorem can_reject_84 : tail (21 / 25) < 1 / 40 := by
  unfold tail; norm_num

/-- A value `L` lies inside the Wilson score interval for `k` successes in `n` trials at
critical value `z` when `(k/n - L)² ≤ z² · L(1 - L) / n`. -/
def insideWilson (k n : ℕ) (z L : ℚ) : Prop :=
  ((k : ℚ) / n - L) ^ 2 ≤ z ^ 2 * (L * (1 - L)) / n

/-- 86% is inside the 95% Wilson interval for 33 of 34. -/
theorem wilson_contains_86 : insideWilson 33 34 (196 / 100) (86 / 100) := by
  unfold insideWilson; norm_num

/-- 85% is just outside it.  So the Wilson lower bound lies between 85% and 86%. -/
theorem wilson_excludes_85 : ¬ insideWilson 33 34 (196 / 100) (85 / 100) := by
  unfold insideWilson; norm_num

/-- The fraction of the list a person checked is under 9%. -/
theorem fraction_reviewed : (34 : ℚ) / 419 < 9 / 100 := by norm_num

/-- At an accuracy the sample cannot exclude (86%), more than 58 of the 419 listed papers
would be listed wrongly. -/
theorem wrongly_listed_at_86 : (58 : ℚ) < 419 * (1 - 86 / 100) := by norm_num

/-- The counts in the post and on the findings site do not agree. -/
theorem counts_do_not_reconcile : 377 + 27 + 1 = 405 ∧ (405 : ℕ) ≠ 419 ∧ (27 : ℕ) ≠ 34 := by
  decide

end RngScience.Triage
