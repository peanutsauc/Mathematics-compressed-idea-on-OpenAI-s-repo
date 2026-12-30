# Tensor Geometry and Arithmetic Cohomology

**[Read the textbook](Book.md)** · **[Tensor-Geometry-and-Arithmetic-Cohomology.pdf](Tensor-Geometry-and-Arithmetic-Cohomology.pdf)** · [Lean proofs](../lean/Seminar.lean) · [Instructor guide](Instructor.md) · [Practice questions](questions.jsonl)

Why should tensor geometry interest a number theorist? Two tests can each succeed in their own choice of coordinates. The arithmetic question may demand **one choice that works for both**. In this eight-meeting graduate seminar we learn how to detect that distinction, starting with a rank-one matrix and ending with a comparison of leading coefficients.

The course follows selected arguments in the [December 2026 manuscripts](https://github.com/openai/math/tree/0364b3e06d1c3b91010358658966a9ae79491f15). It includes 24 mathematical exercises with solutions, 24 additional Lean challenges, an oral examination and links to the original proofs. Labels distinguish what the text proves, what a model illustrates and what a manuscript supplies. This is an independent AI-assisted reading course. The arrows between topics describe a teaching order. In particular the inverse problem in Chapter 3 is an optional exploration. The rank argument in Chapter 7 has its own inputs.

## From the seminar to full proofs

**Independent research exercise.** Before distributing the book, send only the text of [FirstAttempt.md](trials/FirstAttempt.md). A [second examination](trials/Transfer.md) tests five related problems after the first submission. Keep the [worked key](trials/Examiner.md) separate. To test transfer after instruction, give a different group the [methods edition](trials/Tensor-Methods.pdf) before the research question. Its last chapter contains a [matrix problem](trials/Matrix.md) and [Lean calculations](../lean/MatrixLab.lean).

Use this seminar as a roadmap. The next book, **[Tensor Geometry and Strong BSD](deep/README.md)**, expands selected steps into 340 pages of proofs and worked problems. Begin with [the tensor restriction semiring](deep/Restrictions.md) or [the conductor-389 descent](deep/Descent.md). Follow [Moving tensors and reading coefficients](deep/Motion.md) for joint convexity and the [Lean proof of the exterior identity](../lean/Motion.lean#L102-L108). In [Chapter 9](deep/Newton.md) use local deformations to build one global tensor. In [Chapter 10](deep/Discovery.md) find the information that disappears in a relative comparison, then recover it under explicit hypotheses. For complete worked cases, study [the first absolute value](deep/Anchor.md) and [the derivative](deep/Derivative.md). Reconstruct the formula on [two more curves](trials/TwoCurves.md) before opening the [solution](deep/Isogeny.md). The [central weight](deep/Central.md) chapter lists what the general argument still assumes. Chapters 15–19 [derive a conditional finiteness theorem](deep/README.md#the-finiteness-argument) from the geometry of filtrations and arithmetic comparison data. Chapters 20–25 [prove the packing theorem](deep/README.md#proof-of-the-packing-theorem) used there, then derive its independence hypothesis from specified tensor-model properties. Test your understanding on [a different cost and a different prior](trials/Packing.md). Chapters 26–33 [construct the tensor model from earlier arithmetic inputs](deep/README.md#constructing-the-tensor-model) and derive the degree estimates used for the common model. Work through the [five questions](trials/Tensorization.md) before reading the [solutions](trials/TensorizationKey.md). Chapters 34–49 [develop the arithmetic square constructions](deep/README.md#arithmetic-squares-and-reconstruction) under named arithmetic hypotheses. Start with [the polynomial example](deep/PolynomialLab.md) or take the [square examination](trials/Squares.md) before opening the [key](trials/SquaresKey.md). The [sampling module](../lean/Deep.lean) includes a theorem giving one exact arithmetic progression for a finite family of samples under explicit local and convergence assumptions. See the [source guide](deep/Sources.md) for the unresolved dependencies of this exposition.

Chapters 50–67 reconstruct the [simultaneous interval and local estimates](deep/README.md#intervals-and-local-indices) from the stated upstream inputs. Begin with the [two-row game](deep/ScaleBook.md) or the [two-branch calculation](deep/LocalLab.md). Compare the [optimal worst correction](deep/Ramps.md) with the [optimal total correction](deep/Slack.md), then try the [examination](trials/Intervals.md) before opening the [worked key](trials/IntervalsKey.md).

## Begin with a five-minute problem

Both maps from a plane to a line have rank one. How large is their common kernel? Try projection onto the first coordinate twice. Then keep the first projection and change the second to projection onto the second coordinate. The ranks stay fixed. The common kernel drops from a line to zero.

Carry that test through the course. When two answers disagree, name the discarded information. Find the first proof step that would use it. Give a repair and try the argument again with different data.

## Reading order

A first course in linear algebra and analysis suffices for the opening examples. For the later seminars bring algebraic number theory, exact sequences, elliptic curves and basic complex analysis. Follow the linked TeX passages when a proof relies on a research input.

| Seminar | Pages | What you should be able to do after it |
| --- | --- | --- |
| [1 · Placed tensors](Book.md#11-a-linear-map-at-each-site) | 5–10 | Derive the planar width formula and show why two cut ranks can misprice a sum. |
| [2 · Height](Book.md#21-how-much-rank-survives-at-a-prime) | 11–16 | Compare finite losses with a Euclidean norm using maximal minors. |
| [3 · Simultaneous measurements](Book.md#31-isolating-one-place-by-subtraction) | 17–22 | Recover a mixed moment and disprove a claim based on diagonal probes. |
| [4 · Arithmetic sections](Book.md#41-when-two-ranks-are-not-enough) | 23–28 | Compute a joint vanishing condition and distinguish length from Euler characteristic. |
| [5 · Spectral lengths](Book.md#51-from-a-seam-to-an-energy) | 29–34 | Extract a frequency and identify the precise role of the forest hypothesis. |
| [6 · Comparison](Book.md#61-the-shape-of-a-comparison) | 35–40 | Track a missing inverse through a cone and a change of regulator. |
| [7 · BSD rank](Book.md#71-two-inequalities-with-different-inputs) | 41–46 | Prove the moment bound and name the remaining arithmetic input for rationality. |
| [8 · BSD leading term](Book.md#81-a-number-left-after-cancellation) | 47–52 | Separate order, magnitude and phase in a local analytic argument. |

Begin with the [study protocol](Book.md#03-a-protocol-for-human-and-ai-readers). In the PDF the seminar titles on page 3 jump to the chapters and each exercise heading opens its solutions. Finish with the [oral examination](Book.md#e1-oral-examination) on page 53 before reading pages 54–62. The [source guide](Book.md#r1-reading-the-sources) on pages 63–64 decodes the paper numbers. For a deeper study of rank, consult the [dependency atlas](../preprints/bsd/atlas.html) alongside [the proof guide](../preprints/bsd/roadmap.md).

## Studying the Lean proofs

The 64-page edition pairs every mathematical lesson with a page marked L. In the PDF the center link in the footer switches between the two. In Markdown, scroll to the Lean block directly after the source readings. Each block has a definition, theorem, worked example, proof walkthrough and a short challenge. The source link opens the exact lines in [Seminar.lean](../lean/Seminar.lean).

Start with Section 1.3. Predict the gap when two rows of roots are proportional. Read the statement of `gapSquare` and cover the proof. Expand the definition on paper, then in Lean. Finally, change the four numbers in the example. A new example that compiles tests your prediction. A theorem with variables explains when it holds.

| Chapter | Section 1 | Section 2 | Section 3 |
| --- | --- | --- | --- |
| 1 | [`outerMinor`](Book.md#11-a-linear-map-at-each-site) | [`projectedWalk`](Book.md#12-why-the-plane-gives-half-a-perimeter) | [`gapSquare`](Book.md#13-a-sum-detects-a-bad-substitution) |
| 2 | [`deeper`](Book.md#21-how-much-rank-survives-at-a-prime) | [`minorFloor`](Book.md#22-the-height-left-after-paying-for-rank) | [`noCommonMix`](Book.md#23-one-law-must-work-for-every-input) |
| 3 | [`isolate`](Book.md#31-isolating-one-place-by-subtraction) | [`swapMoment`](Book.md#32-recovering-a-joint-distribution) | [`varianceGap`](Book.md#33-information-in-the-curvature) |
| 4 | [`jointZero`](Book.md#41-when-two-ranks-are-not-enough) | [`jetCover`](Book.md#42-vanishing-in-two-directions) | [`euler`](Book.md#43-euler-characteristics-and-obstructions) |
| 5 | [`readEnergy`](Book.md#51-from-a-seam-to-an-energy) | [`recoverOne`](Book.md#52-recovering-a-frequency-by-translation) | [`cycleTerm`](Book.md#53-a-forest-is-a-mathematical-hypothesis) |
| 6 | [`transport`](Book.md#61-the-shape-of-a-comparison) | [`coneZero`](Book.md#62-the-product-formula-with-an-error-term) | [`shear`](Book.md#63-a-height-inside-a-period-matrix) |
| 7 | [`rankUpper`](Book.md#71-two-inequalities-with-different-inputs) | [`tailCost` + `finiteTail`](Book.md#72-when-a-moment-estimate-forces-a-basis) | [`degreeOne`](Book.md#73-the-gap-between-real-directions-and-points) |
| 8 | [`calibrate`](Book.md#81-a-number-left-after-cancellation) | [`descend`](Book.md#82-why-relative-measurements-leave-a-constant) | [`positiveUnit`](Book.md#83-choosing-the-positive-branch) |

Each link takes you to the corresponding lesson. These 25 named lemmas and 24 worked examples use Lean 4.24.0 and its standard library. Some prove general algebraic or combinatorial facts. Others check a finite model or a deduction under explicit hypotheses. For instance, `readEnergy` assumes a Riemann–Roch equation and a vanishing implication. The theorem does not construct arithmetic cohomology.

### How to check a lesson

Copy a single fenced Lean block into a fresh file with `import Std` at the top. All the blocks are self-contained. To verify the entire set from the repository root, use the pinned Lean toolchain and run the following commands.

```sh
lake build
lake env lean -DwarningAsError=true lean/Seminar.lean
python textbook/sync_lean.py
```

The default build includes both `Ideas` and `Seminar`. The Python check compares every code block and link against the compiled source. After editing the blocks in [Book.md](Book.md), run `python textbook/sync_lean.py --write` to regenerate the Lean file and refresh line numbers. Rebuild and rerun the check. Edits made only to the generated file will be overwritten.

### Reading a Lean statement

- `def` names an object. `unfold` exposes its defining expression.
- `theorem` gives a reusable statement. Arguments before the final colon are parameters and hypotheses. Read the result to its right before opening the proof.
- `example` checks a particular claim without giving it a reusable name. `decide` evaluates a decidable proposition when Lean can compute it.
- `rw [h]` uses an equality or logical equivalence. `rw [← h]` reverses the direction.
- `omega` handles linear arithmetic on natural numbers and integers. `grind` can also solve the polynomial identities in these lessons. Neither tactic imports the analytic hypotheses of the papers.

## Teaching an AI reader

Give the learner one lesson without its solutions. Ask it to state the claim and quantifiers, work the example and identify one unsupported inference. In a new context give it the corresponding question alone. After saving its response ask a changed-hypothesis question from the instructor guide. Report the exact score and proof review separately. Public examples and parameter changes alone cannot establish unfamiliarity or general mathematical ability.

Run the following from this folder with Python 3.10 or later. The assessment uses only the standard library. The published sample uses seed 17. Choose another integer for new data.

```sh
python practice.py questions 17 > prompts.jsonl
python practice.py grade 17 answers.jsonl
python practice.py key 17
python -B test_practice.py
```

Give the learner only the contents of `prompts.jsonl` and the instruction below. Collect its response as UTF-8 `answers.jsonl`. In Windows PowerShell 5.1 use `| Set-Content -Encoding UTF8 prompts.jsonl` for UTF-8 redirection.

> Return one JSON object per line with exactly three fields. Copy the string `id`. Use an integer array for `answer` in the requested order. Give a short mathematical argument in the string `justification`. Reduce fractions with positive denominator. Give no other output.

The grader accepts any row order and requires all eight IDs, once each. Exit codes are 0 for exact agreement, 1 for an incorrect array and 2 for an invalid submission. It checks that a justification is present. An instructor must assess its validity. No API calls, model training or automatic proof verification take place.

## Rebuild the book

[Book.md](Book.md) is the text source. [build.py](build.py) supplies typography, navigation, a cover and four mathematical figures. Install Python 3.10+, ReportLab and the Tectonic TeX engine on your path. Tectonic may download TeX packages on the first run. This command writes the PDF to the selected output directory.

```sh
python build.py ../output/Tensor-Geometry-and-Arithmetic-Cohomology.pdf
```
