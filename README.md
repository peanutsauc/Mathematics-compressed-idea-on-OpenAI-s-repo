# One proof idea at a time

[![Lean](https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/actions/workflows/lean.yml/badge.svg?branch=main)](https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/actions/workflows/lean.yml)

**[Browse the 16 ideas with their Lean proofs](CONTENTS.md)** · [Lean source](lean/Ideas.lean)

### Why does sharing n bits across a triangle cost at least 3n/2?

Each corner needs n bits across its cut. Add the three inequalities. Every edge appears twice.

```lean
theorem triangleCost (ab bc ca n : Nat)
    (a : n ≤ ab + ca) (b : n ≤ ab + bc) (c : n ≤ bc + ca) :
    3*n ≤ 2*(ab + bc + ca) := by omega
```

[From this example to arithmetic tensor geometry](preprints/geometry.md#382-how-far-does-one-bit-travel)

## [All sumset sizes of four integers](preprints/spectrum/README.md)

**Research draft on Nathanson’s Problem 10.** For every positive order $`h`$, we give a recursive formula for the full range and its cardinality. A count of edges, triangles and parallelograms in each representation fiber leads to a short list of corrections. [Compute the range and witnesses](preprints/spectrum/spectrum.py) · [Orders 1–30](preprints/spectrum/sizes.txt) · [Lean proof of the complete range and count](preprints/spectrum/Lean.md)

## [Seven below the maximum](preprints/seven/README.md)

**Research note.** For a set of four integers, how many distinct sums of exactly $`h`$ elements can occur? We give a proof that for $`h\ge 6`$ the top twenty candidate sizes have exactly one gap, $`\binom{h+3}{3}-7`$. The exclusion holds already for $`h\ge4`$. The argument uses overlaps of lattice directions in a projected simplex.

[Proof](preprints/seven/README.md) · [Constructions](preprints/seven/Witnesses.md) · [Lean lemmas](lean/SevenGap.lean) · [Finite certificates](preprints/seven/small.csv)

## The strong BSD coefficient · Exploration 10

**[Chapters 8–12](preprints/curve/README.md#the-leading-coefficient)** follow Paper XV's citation into the number-field proof. Start with [how the Euler product fixes the sign](preprints/curve/Ray.md), or work backward from [the regulator inside a period matrix](preprints/curve/Marked.md). The two proofs of the regular value share a subtle requirement. [Why do the local Lie coordinates need an arithmetic inverse?](preprints/curve/Descent.md)

[Count every fiber of a projected box](preprints/curve/Alphabet.md) · [Five new Lean modules and reproducible checks](preprints/curve/README.md#reproducible-checks)

## The arithmetic tensor curve · Exploration 9

**[Seven chapters on OpenAI's Family 389](preprints/curve/README.md)** follow the construction from tensor prices to [simultaneous Hecke equations](preprints/curve/Hecke.md), [local poles](preprints/curve/Reciprocity.md) and [heights of individual points](preprints/curve/Heights.md). Compare [the anonymous proof's sign estimate](preprints/curve/Sign.md) and audit [the use of the numerical BSD formula in XV](preprints/curve/Volume.md).

[Reading atlas for all 39 papers](preprints/curve/atlas.html) · [Seven Lean modules and exact experiments](preprints/curve/README.md#reproducible-checks)

## Anonymous GLₙ submission

**[Why does a limiting law choose a single value?](preprints/gln/Selectors.md)** Chapters 16–20 trace [prime crossing](preprints/gln/PrimeCrossing.md), [overlapping cells](preprints/gln/Filling.md) and [the dimension argument](preprints/gln/Coherence.md). Then study a [sharp bound for approximate selections](preprints/gln/Stability.md) developed in these notes. [Offline experiments](preprints/gln/selectors.html) · [Exact checks](preprints/gln/rigidity.py) · [Guide to all 20 chapters and Lean files](preprints/gln/README.md)

**[How can one cover supply every coefficient prime?](preprints/gln/Companions.md)** Trace [the geometry of digit shifts](preprints/gln/Boxes.md), [matrix detection](preprints/gln/Probes.md), [exact recovery from approximate readings](preprints/gln/Precision.md) and [the passage from virtual traces to representations](preprints/gln/Realization.md). Chapters 11–15 include five Lean modules, [finite checks](preprints/gln/companions.py) and [two offline experiments](preprints/gln/precision.html).

**[What does reciprocity recover at a missing prime?](preprints/gln/Reciprocity.md)** Follow the [construction and uniqueness argument](preprints/gln/Assembly.md), see [how monodromy escapes the characteristic polynomial](preprints/gln/Monodromy.md), then derive the minimum rank tests for [block lengths](preprints/gln/RankTests.md) and [labelled segments](preprints/gln/Linked.md). [Try the offline laboratory](preprints/gln/ranks.html). Five new Lean modules check the finite arguments under explicit hypotheses.

**[From a crossing tensor to prime codes](preprints/gln/README.md)** follows five mathematical constructions in [constantterm/gln](https://github.com/constantterm/gln). Trace [two square-root estimates](preprints/gln/Codes.md), distinguish [three meanings of shtuka](preprints/gln/Shtukas.md), or try the [barcode laboratory](preprints/gln/bands.html). The [index](preprints/gln/Index.md) pairs 29 challenge statements with their solution declarations. The first five Lean modules check selected finite arguments.

## Graduate proof studies

**[Attempt the research problem without hints](textbook/trials/FirstAttempt.md)**. For an independent attempt, give a fresh reader only the contents of that file. Record the first proof before opening the [transfer problems](textbook/trials/Transfer.md) or the [examiner's key](textbook/trials/Examiner.md).

**[Tensor-Methods.pdf](textbook/trials/Tensor-Methods.pdf)** is a 56-page study edition for a second group. It omits the elliptic argument. Its [matrix laboratory](textbook/trials/Matrix.md) and [six Lean theorems](lean/MatrixLab.lean) connect local tensor losses to a Taylor coefficient. Give this group the same research question after the reading.

**[Tensor Geometry and Strong BSD](textbook/deep/README.md)** · [340-page PDF](textbook/deep/Tensor-Geometry-and-Strong-BSD.pdf) · [Deep.lean](lean/Deep.lean) · [Motion.lean](lean/Motion.lean) · [Worked examination](textbook/deep/Problems.md)

**[One interval for every test](textbook/deep/README.md#intervals-and-local-indices)** spans Chapters 50–67. Start with [a two-row game](textbook/deep/ScaleBook.md), then derive the [common interval](textbook/deep/Mixture.md) and the [ramified degree estimate](textbook/deep/ProbeBound.md). Two finite refinements optimize the [maximum](lean/Ramps.lean) and [total](lean/ThresholdCost.lean) displacement of thresholds. Eight Lean modules prove 89 selected statements. Try the [two-branch laboratory](textbook/deep/LocalLab.md) or the [80-mark examination](textbook/trials/Intervals.md). The arithmetic construction is conditional on the inputs in Section 50.4.

**[Construct the tensor model](textbook/deep/README.md#constructing-the-tensor-model)** in Chapters 26–33. Starting with the [vertical flag](textbook/deep/Vertical.md), learn why [two primes](textbook/deep/Twists.md) are used to recover independent measurements, how [one tree](textbook/deep/Mean.md) approximates several means and why the [degree bounds](textbook/deep/Probes.md) must hold before packing selects a word. Chapters 34–48 develop the arithmetic square inputs under explicit hypotheses. Try the [closed-book examination](textbook/trials/Tensorization.md). Four Lean modules check 26 selected steps.

**[Arithmetic squares and reconstruction](textbook/deep/README.md#arithmetic-squares-and-reconstruction)** spans Chapters 34–49. Start with the [polynomial laboratory](textbook/deep/PolynomialLab.md), then follow [quotient reconstruction](textbook/deep/Reconstruction.md) and the [area bound](textbook/deep/Area.md) used to build the first model. [Section 43.1](textbook/deep/BasicSquare.md) identifies the earlier arithmetic results used there and points to the derivations in Chapters 50–66. Six Lean modules prove 60 selected results, including [recovery of the delays from finitely many observations](lean/Delays.lean#L104-L114). Try the [square examination](textbook/trials/Squares.md) before reading the [solutions](textbook/trials/SquaresKey.md).

**[Prove the packing theorem](textbook/deep/README.md#proof-of-the-packing-theorem)** in Chapters 20–25. How can you force a close pair without putting all the flags in one probability space? Construct [the center](textbook/deep/Center.md), build [one coupling](textbook/deep/Coupling.md) and [compare predictions across scales](textbook/deep/Packing.md). [CutBalance.lean](lean/CutBalance.lean) and [Packing.lean](lean/Packing.lean) check 13 steps. Try the [five packing problems](textbook/trials/Packing.md) before reading the solutions.

**[Study the finiteness argument](textbook/deep/README.md#the-finiteness-argument)** in Chapters 15–19. Start with the [Selmer tower](textbook/deep/Periods.md), prove the [geometry of flags](textbook/deep/Flags.md), then compare [one small difference](textbook/deep/Collision.md) with [repeated measurements](textbook/deep/Detection.md). The [conditional deduction](textbook/deep/Assembly.md) identifies the required arithmetic inputs. Try the [closed-book examination](textbook/trials/Finiteness.md) on changed hypotheses.

**[Prove the formula on four curves](textbook/deep/README.md#four-curves-and-a-general-reduction)**. Work through [rank zero](textbook/deep/Anchor.md) and [rank one](textbook/deep/Derivative.md), then take the [two-curve examination](textbook/trials/TwoCurves.md) before reading its [solution](textbook/deep/Isogeny.md). The examples use established theorems. [Chapter 13](textbook/deep/Central.md) isolates the additional hypotheses needed in the arbitrary-rank deduction. The new [descent and bounds](lean/Anchors.lean), [specialization](lean/Central.lean) and [isogeny](lean/Isogeny.lean) modules check 29 selected steps in Lean.

**[Chapter 9 · One global tensor from local estimates](textbook/deep/Newton.md)** asks how to discard an exponentially small fraction of a tensor power while controlling its norm. The answer leads to Newton cuts and simultaneous approximation. [Chapter 10](textbook/deep/Discovery.md) asks what a relative leading coefficient can determine, constructs a false solution that passes several tests, then isolates the missing arithmetic inputs. The 17 theorems in [Newton.lean](lean/Newton.lean) and [Discovery.lean](lean/Discovery.lean) check parts of these arguments. The full BSD deduction remains conditional here.

**[Chapter 8 · Moving tensors and reading coefficients](textbook/deep/Motion.md)** develops the exterior-algebra proof of joint convexity and the weighted Gauss extension. Five solved problems and 22 Lean theorems accompany the chapter.

When does averaging cut ranks fail by an unbounded amount? How can one probability law work for every tensor? Start with [the cut obstruction](textbook/deep/Restrictions.md) and [simultaneous comparison](textbook/deep/TwoErrors.md). For the arithmetic route, [compute three ranks from one cubic field](textbook/deep/Descent.md) and work through [the leading coefficient calculation](textbook/deep/Calibration.md). The [source guide](textbook/deep/Sources.md) distinguishes proved steps from research inputs.

## Graduate seminar

**[Tensor Geometry and Arithmetic Cohomology](textbook/README.md)** · [Read online](textbook/Book.md) · [PDF](textbook/Tensor-Geometry-and-Arithmetic-Cohomology.pdf) · [Lean proofs](lean/Seminar.lean)

Eight seminars connect arithmetic tensor geometry to the BSD rank and leading coefficient arguments. Each of the 24 lessons has a companion page with definitions, a theorem, a worked example and runnable Lean code. [Find a theorem by chapter](textbook/README.md#studying-the-lean-proofs). The [instructor guide](textbook/Instructor.md) includes oral questions and a practice generator for human and AI readers.

## Research notes

| Question | Reading path |
| --- | --- |
| Why does a Frobenius cycle contribute a local Euler factor? | [Cusp forms as covers](preprints/gln/Covers.md) · [Traces in Lean](lean/CycleReturn.lean) |
| What fixes the BSD leading coefficient? | [Synthetic arithmetic cohomology and strong BSD](preprints/bsd/strong.md) · [Check the release log](preprints/bsd/updates.py) |
| How does the proposed proof of the BSD rank conjecture work? | [Both rank inequalities](preprints/bsd/roadmap.md) · [Find any of the 177 results](preprints/bsd/atlas.html) |
| Can a random Gram matrix produce a basis? | [Positive probability](preprints/bsd/paper.md) · [Sampling bounds](preprints/bsd/sampling.md) |
| Why does an arithmetic tensor have a geometric value? | [Connections across fields](preprints/atg/routes.md) · [Height inequality](preprints/atg/height.md) |
| Can global losses recover the joint law at one prime? | [Inverse problem and Fisher information](preprints/atg/recovery.md) |

## Read by question

| Question | Notes |
| --- | --- |
| Why do repeated Taylor degrees kill a determinant? | [π and series](preprints/approximation.md) |
| What does a walk reveal about where it began? | [Prime walks and sunflowers](preprints/combinatorics.md) |
| How can a polynomial move a vector out of a subspace? | [Hilbert space operators](preprints/operators.md) |
| How do you count zeros without locating them? | [Rank and divisibility](preprints/zeros.md) |
| Why does a prime appearing exactly three times matter? | [Beal and Fermat](preprints/powers.md) |
| What can two orthogonal vectors tell us about optimization? | [Geometry and topology](preprints/geometry.md) |

## Scope

Independent, AI-assisted reading notes on selected [OpenAI manuscripts](https://github.com/openai/math), [Claude research](https://github.com/anthropics/formal-math) and the [anonymous GLₙ submission](https://github.com/constantterm/gln). The notes credit the original work, including classical arguments formalized by Claude. Each Lean proof checks the specific step or simplified model named in the [index](CONTENTS.md), [seminar](textbook/README.md#studying-the-lean-proofs), [proof studies](textbook/deep/README.md) or [GLₙ guide](preprints/gln/README.md). The full research claims remain with the cited authors.

[Lean builds](https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/actions/workflows/lean.yml) · Lean 4.24.0 · Standard library only · Run `lake build`
