# Tensor Geometry and Arithmetic Cohomology

**[Read the textbook](Book.md)** · **[Tensor-Geometry-and-Arithmetic-Cohomology.pdf](Tensor-Geometry-and-Arithmetic-Cohomology.pdf)** · [Instructor guide](Instructor.md) · [Practice questions](questions.jsonl)

Why should tensor geometry interest a number theorist? Two tests can each succeed in their own choice of coordinates. The arithmetic question may demand **one choice that works for both**. In this eight-meeting graduate seminar we learn how to detect that distinction, starting with a rank-one matrix and ending with a comparison of leading coefficients.

The course follows selected arguments in the [December 2026 manuscripts](https://github.com/openai/math/tree/0364b3e06d1c3b91010358658966a9ae79491f15). It includes 24 exercises, an oral examination, solutions and links to the original proofs. Labels distinguish what the text proves, what a model illustrates and what a manuscript supplies. This is an independent AI-assisted reading course. The arrows between topics describe a teaching order. In particular the inverse problem in Chapter 3 is an optional exploration. The rank argument in Chapter 7 has its own inputs.

## Begin with a five-minute problem

Both maps from a plane to a line have rank one. How large is their common kernel? Try projection onto the first coordinate twice. Then keep the first projection and change the second to projection onto the second coordinate. The ranks stay fixed. The common kernel drops from a line to zero.

Carry that test through the course. When two answers disagree, name the discarded information. Find the first proof step that would use it. Give a repair and try the argument again with different data.

## Reading order

A first course in linear algebra and analysis suffices for the opening examples. For the later seminars bring algebraic number theory, exact sequences, elliptic curves and basic complex analysis. Follow the linked TeX passages when a proof relies on a research input.

| Seminar | Pages | What you should be able to do after it |
| --- | --- | --- |
| [1 · Placed tensors](Book.md#11-a-linear-map-at-each-site) | 5–7 | Derive the planar width formula and show why two cut ranks can misprice a sum. |
| [2 · Height](Book.md#21-how-much-rank-survives-at-a-prime) | 8–10 | Compare finite losses with a Euclidean norm using maximal minors. |
| [3 · Simultaneous measurements](Book.md#31-isolating-one-place-by-subtraction) | 11–13 | Recover a mixed moment and disprove a claim based on diagonal probes. |
| [4 · Arithmetic sections](Book.md#41-when-two-ranks-are-not-enough) | 14–16 | Compute a joint vanishing condition and distinguish length from Euler characteristic. |
| [5 · Spectral lengths](Book.md#51-from-a-seam-to-an-energy) | 17–19 | Extract a frequency and identify the precise role of the forest hypothesis. |
| [6 · Comparison](Book.md#61-the-shape-of-a-comparison) | 20–22 | Track a missing inverse through a cone and a change of regulator. |
| [7 · BSD rank](Book.md#71-two-inequalities-with-different-inputs) | 23–25 | Prove the moment bound and name the remaining arithmetic input for rationality. |
| [8 · BSD leading term](Book.md#81-a-number-left-after-cancellation) | 26–28 | Separate order, magnitude and phase in a local analytic argument. |

Begin with the [study protocol](Book.md#03-a-protocol-for-human-and-ai-readers). In the PDF the seminar titles on page 3 jump to the chapters and each exercise heading opens its solutions. Finish with the [oral examination](Book.md#e1-oral-examination) on page 29 before reading pages 30–38. The [source guide](Book.md#r1-reading-the-sources) on pages 39–40 decodes the paper numbers. For a deeper study of rank, consult the [dependency atlas](../preprints/bsd/atlas.html) alongside [the proof guide](../preprints/bsd/roadmap.md).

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
