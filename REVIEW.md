# Adversarial review: "Detecting random number generator usage in scientific datasets"

Post: https://moreisdifferent.blog/p/detecting-random-number-generator (Dec 2026).
Detector: https://github.com/The-Metascience-Observatory/metascience-observatory-rng-detector

## Bottom line

The matches are real. The account built on them is not reliable. Trust an individual match
that you can replay yourself. Do not trust the list of about 400 papers, the hit rates, or
the claim that "over 1%" of papers is plausible.

Background in two sentences: a random number generator started from a fixed "seed" (42, 1,
1234) produces the same numbers every time. The screen looks for published numbers that
equal such a sequence exactly ("replay"), which measured data would never do.

## Findings, most serious first

**1. Papers and authors are named in public before any person has checked them.**
On 11 Dec 2026 the project's site listed 377 "unreviewed findings", 27 published and 1
embargoed for this screen. The post's own illustrative example is an unreviewed one, and its
page is public and names the paper: "Reviewed by a human: not yet", "Authors emailed: not
yet", "Written by Sonnet 5.5". The site says authors get 1 to 2 weeks to respond before a
finding is published. The post says the authors of cases 4 and 5 were "recently emailed",
and reports no reply yet in cases 3 and 4.

**2. The "97% correct" figure cannot carry the list.**
An AI model decided which hits were undisclosed with no innocent explanation. The author
checked 34 of 419 (8%) and agreed with 33. The post does not say how the 34 were picked. A
sample of 33 out of 34 cannot rule out a true accuracy of 85%; at 86%, about 58 of the listed
papers are listed wrongly. The model's instructions say to work from extracts of the paper, not to read
whole papers, and not to run the replay. In case 5 the authors' disclosure was on the last
sheet of the deposited spreadsheet, a place those instructions do not point to. The counts also disagree: the post says 419
papers and 34 reviewed, the site showed 405 and 27.

**3. A match shows where numbers came from, not why they are there.**
The post moves from "these values came from a generator" to "fake" without closing the gap.
- Placeholder data. Seed 42 with a recipe such as "300 normal draws, 80 wider ones, 20
  outliers" is what an AI coding assistant writes as demonstration data. Leaving it in a
  plotting script is negligence, not invention. The post never considers this.
- Filled-in gaps. In case 1 only the day 7 and day 14 values replay; days 1 and 3 do not.
  In patients with a high early death rate, filling in missing follow-up scans is a live
  alternative. That is still wrong if undisclosed, but it is a different problem.
- An argument that proves nothing. In case 5 the post says a mismatch between the stated
  average and the plotted points is "exactly what you'd expect" from fabrication. It is
  equally expected under the post's own innocent explanation, so it cannot favour either.

**4. Case 3 is described wrongly, in both directions.**
The post says the data follow 25 sloped line segments with noise added. The project's own
repository says 26 flat blocks, covering 4,974 of 11,402 values, with the rising and falling
parts of the curves not reproduced. The post suggests the published figures may be real and
only the supplementary file simulated; the repository says two of the three figure panels
plot the generated values point for point. I replayed one block myself from the publisher's
file with my own generator code: 360 of 360 values match to five decimals. Wrong seeds match
0 of 360, and the best wrong position in the stream matches 1. So the evidence is stronger
than the post says, while the post names the senior authors, quotes their citation counts,
and tells readers not to treat the paper as fake.

**5. The 0.0052% hit rate is not a prevalence.**
The detector's documentation says the large runs used two of its matching methods. A third,
for data that is a trend plus noise, was later run on about 18% of spreadsheet papers and
stopped by hand. The table screen was validated on six planted examples and 300 real
papers. A control using seeds nobody would type exists in the documentation, with no result
reported. The denominator is all 8 million papers, not the papers that publish data to screen.

**6. The argument that 1% is plausible rests on a misread survey.**
The post cites "8%" of Dutch researchers admitting fabrication or falsification. The survey
reports 4.3% and 4.2%, per researcher, over three years. The post adds them and uses the sum
as a share of papers. Two further inputs have no source: that 30% of fabrication uses a
generator, and that 5% of papers share data (attributed to Claude). The chain predicts
0.05%; the screen found 0.0052%. The post blames the screen. Holding everything else fixed,
its own measurement implies a generator share near 3%, not 30%. The final "16,500 papers"
uses a "conservative" rate that is almost five times the measured one.

**7. Two of the charts show the search, not the world.**
The "most common seeds" chart can only contain seeds on the search list (about 1,100 of
them). The per-journal ranking divides by all of a journal's papers, so two journals with
the same problem rate among papers that share data are ranked apart by how much data they
share. Anyone can avoid the screen by not setting a seed, so later trends will read low.

**8. The disagreement with the partner company is not resolved.**
For one journal the partner reports 0.45% and the post 0.073%, and the two lists overlap
little. The post credits the partner's deeper screening. Looser criteria would look the
same. The partner's code is closed, its product depends on the number, and the "over 1%"
estimate is theirs.

## What survives

- Exact replays are not coincidences. The large runs demand 36 bits of evidence beyond the
  size of the search, and my own replay of case 3 confirms one.
- Case 2 was retracted by the journal. The authors of case 5 agreed to retract.
- The code and the per-paper reproduction repositories are public, so every match can be
  checked by a third party.

## What was checked, and how

Read: the post, the findings site and one finding page, the detector's README, method notes,
corpus-run notes and triage prompt, the case 3 reproduction README, and the cited survey's
abstract. Ran: an independent replay of one block of case 3 against the publisher's
workbook. Not run: the detector itself, or the project's own replay kits.
The arithmetic and logic of findings 2, 3, 6, 7 and 8 are machine-checked in `RngScience/`.
