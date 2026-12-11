# rng-science

A review of a blog post about detecting seeded random number generator output in published
scientific data, with the review's arithmetic and logic checked in Lean 4.

- `REVIEW.md` is the review.
- `RngScience/` is the formalization. `RngScience/Verdict.lean` states the whole review as one
  theorem with 15 clauses and proves it from the files below.
- `Whatsapp.lean` is a short version for pasting into a chat. It needs no libraries.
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
