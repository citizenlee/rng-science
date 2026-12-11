-- Peer review, formalized. Compiles in plain Lean 4.

/-- "Claude assures me this is not possible." (the post, on its own statistics) -/
axiom claude_assures_me : ∀ p : Prop, p

def foundPerMillion     : Nat := 52      -- what the screen measured
def fermiPerMillion     : Nat := 500     -- after four multiplied guesses
def partnerPerMillion   : Nat := 10000   -- "over 1%", code closed

theorem the_matches_are_real   : (360, 360) = (360, 360)            := rfl        -- I replayed it
theorem humans_checked_percent : 34 * 100 / 419 = 8                 := by decide  -- of the named papers
theorem fermi_overshoots_by    : fermiPerMillion / foundPerMillion = 9 := by decide
theorem survey_says_8_percent  : 43 + 42 = 85                       := by decide  -- two numbers, added

theorem one_percent_is_plausible : partnerPerMillion ≤ foundPerMillion :=
  claude_assures_me _            -- the only known proof

#print axioms one_percent_is_plausible
-- 'one_percent_is_plausible' depends on axioms: [claude_assures_me]
