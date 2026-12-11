/-
  The verdict, as one theorem.

  Each clause is a finding of the review.  The proof walks through them in order and cites
  the lemma that carries each one.
-/
import RngScience.Evidence
import RngScience.Fingerprint
import RngScience.Triage
import RngScience.Provenance
import RngScience.Fermi
import RngScience.Selection

namespace RngScience

open Evidence Fingerprint Triage Provenance Fermi Selection

/-- **The matches are real; the account built on them is not supported.** -/
theorem verdict :
    -- What holds up
    -- (1) the replayed block is not a coincidence
    ((1 / 200000 : ℚ) ^ (360 - 3) * 2 ^ 64 < 1 / 2 ^ 6000) ∧
    -- (2) the corpus threshold keeps chance hits under one in a thousand
    ((2 ^ 26 : ℚ) * (1 / 2 ^ 36) < 1 / 1000) ∧
    -- (3) the lookup key ignores scale and offset
    (∀ a b z0 z1 z2 : ℚ, b ≠ 0 →
      ratio (a + b * z0) (a + b * z1) (a + b * z2) = ratio z0 z1 z2) ∧
    -- What does not
    -- (4) 33 of 34 cannot exclude 85% accuracy
    ((1 / 40 : ℚ) ≤ tail (17 / 20)) ∧
    -- (5) at 86%, more than 58 listed papers are listed wrongly
    ((58 : ℚ) < 419 * (1 - 86 / 100)) ∧
    -- (6) under 9% of the list was checked by a person
    ((34 : ℚ) / 419 < 9 / 100) ∧
    -- (7) a match cannot tell the possible origins apart
    (¬ ∃ f : Bool → Origin, ∀ o, f (replayMatches o) = o) ∧
    -- (8) evidence equally likely under both readings leaves the odds where they were
    (∀ o p : ℚ, p ≠ 0 → posteriorOdds o p p = o) ∧
    -- (9) the survey's "8%" is two figures added
    (fabrication + falsification = 85 / 1000) ∧
    -- (10) the chain predicts over nine times what was measured
    (9 * observed < detectable (3 / 10)) ∧
    -- (11) the measurement implies a generator share near 3%, not 30%
    (∃ x : ℚ, detectable x = observed ∧ 3 / 100 < x ∧ x < 4 / 100) ∧
    -- (12) the "conservative" rate is over 4.7 times the measured one
    (47 / 10 * observed < 25 / 100000) ∧
    -- (13) a seed off the search list never appears in the chart
    (∀ inUse searched : Finset ℕ, ∀ s, s ∉ searched → s ∉ reported inUse searched) ∧
    -- (14) the journal ranking can reverse on data sharing alone
    (∃ sA rA sB rB : ℚ, rA < rB ∧ overallRate sB rB < overallRate sA rA) ∧
    -- (15) the two screens disagree by more than a factor of six on one journal
    ((6 : ℚ) < (45 / 10000) / (73 / 100000)) := by
  -- (1) Independent replay: 360 of 360 values, three spent on fitted constants, 2⁶⁴ tries.
  refine ⟨replayed_block_is_not_chance, ?_⟩
  -- (2) 36 bits of margin over 2²⁶ sequences.
  refine ⟨corpus_expected_chance_hits, ?_⟩
  -- (3) Ratios of differences cancel the scale and drop the offset.
  refine ⟨fun a b z0 z1 z2 hb => ratio_affine a b z0 z1 z2 hb, ?_⟩
  -- (4) Exact binomial tail at p = 0.85 is above 2.5%.
  refine ⟨cannot_reject_85, ?_⟩
  -- (5) 419 × 14% = 58.66.
  refine ⟨wrongly_listed_at_86, ?_⟩
  -- (6) 34 / 419 = 8.1%.
  refine ⟨fraction_reviewed, ?_⟩
  -- (7) The test returns the same answer for every origin, so no decoder exists.
  refine ⟨match_does_not_determine_origin, ?_⟩
  -- (8) Likelihood ratio 1.
  refine ⟨fun o p hp => nondiscriminating_evidence o p hp, ?_⟩
  -- (9) 4.3% + 4.2%.
  refine ⟨eight_percent_is_a_sum, ?_⟩
  -- (10) 0.05% predicted against 0.0052% found.
  refine ⟨prediction_exceeds_observation, ?_⟩
  -- (11) Solve the linear chain for the unsourced input.
  refine ⟨implied_generator_share, ?_⟩
  -- (12) 0.025% against 0.0052%.
  refine ⟨conservative_rate_is_not_conservative, ?_⟩
  -- (13) The chart is an intersection with the list.
  refine ⟨fun inUse searched s hs => off_list_never_reported inUse searched s hs, ?_⟩
  -- (14) An explicit pair of journals.
  refine ⟨ranking_can_reverse, ?_⟩
  -- (15) 0.45% against 0.073%.
  exact partner_gap

end RngScience
