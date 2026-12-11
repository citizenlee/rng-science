/-
  Part 4. A match shows where numbers came from, not why.
-/
import Mathlib

namespace RngScience.Provenance

/-- Ways generated numbers can end up in a paper presented as data. -/
inductive Origin
  | invented            -- results made up
  | placeholderLeftIn   -- demonstration data in a plotting script never replaced
  | imputedMissing      -- missing follow-up values filled in
  | disclosedElsewhere  -- synthetic copy, disclosed in a deposit the screen does not read
  deriving DecidableEq, Repr

/-- The replay test.  It fires for every origin: the numbers come from the generator in each. -/
def replayMatches : Origin → Bool := fun _ => true

/-- **No decoder exists.** No rule can recover the origin from the outcome of the replay
test alone. -/
theorem match_does_not_determine_origin :
    ¬ ∃ f : Bool → Origin, ∀ o, f (replayMatches o) = o := by
  rintro ⟨f, hf⟩
  have h1 : f true = Origin.invented := hf Origin.invented
  have h2 : f true = Origin.placeholderLeftIn := hf Origin.placeholderLeftIn
  exact Origin.noConfusion (h1.symm.trans h2)

/-- Posterior odds are prior odds times the likelihood ratio (Bayes' rule in odds form). -/
def posteriorOdds (priorOdds pGivenH pGivenAlt : ℚ) : ℚ := priorOdds * (pGivenH / pGivenAlt)

/-- **Evidence that is equally likely under both explanations changes nothing.**
The post calls a mismatch between the stated mean and the plotted points' mean "exactly what
you'd expect" if the answer was decided first.  It is equally expected if real summary
statistics were used to simulate a shareable copy.  Then the odds do not move. -/
theorem nondiscriminating_evidence (o p : ℚ) (hp : p ≠ 0) : posteriorOdds o p p = o := by
  unfold posteriorOdds
  rw [div_self hp, mul_one]

/-- Evidence moves the odds towards a hypothesis only if it is more likely under it. -/
theorem evidence_helps_iff (o p q : ℚ) (ho : 0 < o) (hq : 0 < q) :
    o < posteriorOdds o p q ↔ q < p := by
  unfold posteriorOdds
  rw [lt_mul_iff_one_lt_right ho, one_lt_div hq]

end RngScience.Provenance
