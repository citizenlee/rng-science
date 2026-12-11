# rng-science

A critical review of one blog post, with the review's arithmetic and logic checked in Lean 4.

## Context

In December 2026 Dan Elton published
["Detecting random number generator usage in scientific datasets"](https://moreisdifferent.blog/p/detecting-random-number-generator)
and open-sourced the detector behind it,
[rngdetect](https://github.com/The-Metascience-Observatory/metascience-observatory-rng-detector).

The idea is simple and good. A random number generator started from a fixed "seed" (42, 1,
1234) produces the same numbers every time. If the data points in a paper's table,
supplementary file or figure equal such a sequence exactly, they came from a call like
`np.random.seed(42); np.random.normal(...)` and not from a measurement. The post reports
screening about 8 million open-access papers, flags 419 of them, walks through five cases,
and argues that an estimate of "over 1%" of empirical papers is plausible.

This repository is what came out of reading that post adversarially. The short version:

- **The matches are real.** One block of case 3 was replayed here from the publisher's own
  file with independent generator code: 360 of 360 values match, against 0 for wrong seeds.
- **The account built on them is weaker.** Most of the listed papers were classified by an
  AI model and not checked by a person, the hit rates are not prevalences, and the "1% is
  plausible" estimate rests on a misread survey and unsourced inputs.

The Lean part started as a joke ("formalize the review") and turned out to be a decent
discipline: every number in the review that can be checked by arithmetic is checked.

Nothing here is a claim about any paper's authors. The review concerns the post's methods
and inferences. It was written in one sitting with an AI assistant, the post's author was
not contacted, and the site figures quoted are as they stood on 11 December 2026.
Corrections are welcome as issues.

## Contents

- `REVIEW.md` is the review.
- `RngScience/` is the formalization. `RngScience/Verdict.lean` states the whole review as one
  theorem with 15 clauses and proves it from the files below.
- `Whatsapp.lean` is the three-line version for pasting into a chat. It needs no libraries.
- `fun/seedcheck.py` reports who in a WhatsApp export repeats themselves most.

| file | what it proves |
|---|---|
| `Evidence.lean` | the union bound behind the detector's threshold; an independently replayed block of 360 values has chance below 2⁻⁶⁰⁰⁰ |
| `Fingerprint.lean` | the lookup key is unchanged by scale and offset, and determines the values up to scale and offset |
| `Triage.lean` | 33 of 34 cannot exclude 85% accuracy (exact binomial and Wilson) |
| `Provenance.lean` | a replay match cannot identify the origin; evidence equally likely under two readings leaves the odds unchanged |
| `Fermi.lean` | the "1% is plausible" chain, its sources, and its tenfold gap from the measurement |
| `Selection.lean` | seed chart, journal ranking, evasion, and overlap between two screens |

What the proofs cover: that the conclusions follow from the numbers. They do not prove the
numbers were read correctly from the post; `REVIEW.md` says what was checked by hand.

## Build

```bash
curl -sSf https://elan.lean-lang.org/elan-init.sh | sh    # once
lake exe cache get                                         # prebuilt Mathlib, several GB
lake build
lake env lean Whatsapp.lean
```

`#print axioms RngScience.verdict` gives `propext, Classical.choice, Quot.sound`: no `sorry`.
