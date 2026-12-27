# Tensor Geometry and Strong BSD

**[Tensor-Geometry-and-Strong-BSD.pdf](Tensor-Geometry-and-Strong-BSD.pdf)** · [Chapter 8](Motion.md) · [Motion.lean](../../lean/Motion.lean) · [Deep.lean](../../lean/Deep.lean) · [Worked examination](Problems.md) · [Original manuscripts and dependencies](Sources.md)

Suppose an elliptic curve and a pair of twists give you an exact quotient of leading coefficients. Which individual leading coefficient have you learned? In the example of conductor 389 the quotient leaves two independent unknowns. Calculating three Selmer groups, correcting for missing Euler factors and fixing the two unknowns require three different arguments. The distinction becomes visible even at the prime three.

This is the first set of proof studies following the [eight-meeting seminar](../README.md). It follows two routes. The tensor geometry route develops measurements compatible with arithmetic. The elliptic route starts from specified inputs in the arithmetic cohomology papers and reconstructs selected proofs downstream. Chapter 2 is **not** a proof of those inputs. The numbering below is local to this book.

## Where to begin

| Pages | Chapter | What you should be able to prove after reading |
| --- | --- | --- |
| 3–9 | [1. What a tensor remembers](Restrictions.md) | Derive the divergence formula for the direct-sum defect. Classify exactly which averages of cuts stay within bounded distance of a spectral log. |
| 10–19 | [2. Rank under two kinds of error](TwoErrors.md) | Bound a minor in two ways. Classify equality in a height bound. Choose a law for all tests with fixed geometry, then pass from field-level comparison to the algebraic closure under Input A. |
| 20–26 | [3. From exact samples to a harmonic germ](Sampling.md) | Locate a reciprocal determinant. Obtain one common denominator and prove uniqueness from a progression whose only accumulation is at infinity. |
| 27–33 | [4. Three ranks from one cubic field](Descent.md) | Compute the 2-Selmer groups, rational ranks and 2-primary Tate–Shafarevich groups of the example and its two twists, using standard background in descent. |
| 34–39 | [5. Fixing the absolute coefficient](Calibration.md) | Deduce the leading coefficient conditionally. Track which comparison uses dimension, which uses rank and which needs an absolute calibration. |
| 40–48 | [6. Proof workshop and solutions](Problems.md) | Solve eight exam questions, then reconstruct four Lean labs. Find counterexamples to weakened hypotheses. |
| 49–50 | [7. Reading the original proofs](Sources.md) | Locate the corresponding arguments in the pinned source edition and identify the hypotheses the studies import. |
| 51–68 | [8. Moving tensors and reading coefficients](Motion.md) | Prove joint convexity by exterior algebra, derive a first-order height bound and recover the weighted Gauss extension by interpolation. Five problems with solutions and two Lean labs follow the proofs. |

**For a tensor seminar**, work through Chapters 1 and 2, then solve Questions 1 and 2. Continue with [Chapter 8](Motion.md). Prove the exterior identity on one subset before looking at the wire argument. When deriving joint convexity, explain why the number of moving legs survives the split even though their dimensions change. Reconstruct the proof of Theorem 2.10 with no common choice across fields at the start. Explain why compactness of the local spaces cannot select the initial geometric functional.

**For an arithmetic seminar**, start with Chapter 4. Only after the three algebraic ranks have been justified, read Sections 5.1–5.3. Go back to Chapter 3 to reconstruct the analytic comparison they use. Finish Chapter 5 and Questions 3–8. In the final presentation, write every arithmetic input on the board before the first cancellation.

**For an AI reader or examiner**, supply one chapter and the questions in Section 6.1 without the solutions. Ask for a complete derivation, a list of the hypotheses consumed and one counterexample after removing a hypothesis. Grade the three separately. Reject a solution that uses the desired leading coefficient as an input, infers full finiteness from one primary component, or uses the identity theorem at a boundary accumulation point. Compare with Section 6.2 only after recording the attempted proof.

## What the Lean files establish

The [17 theorems for Chapters 1–6](../../lean/Deep.lean) and [22 theorems for Chapter 8](../../lean/Motion.lean) use Lean 4.24.0 with its standard library. The links below open the exact statements. The names after each link are assumptions or steps to audit when translating the theorem back into mathematics.

| Sections | Checked statements | What still has to be supplied |
| --- | --- | --- |
| 1.9 | [Unbounded multiplicative gap](../../lean/Deep.lean#L15-L20) | The ranks and the passage to logarithms. |
| 2.3 | [Signed row expansion and size](../../lean/Deep.lean#L33-L65) | Expansion of the determinant and the rank criterion for vanishing terms. |
| 3.2 | [Reciprocal valuation](../../lean/Deep.lean#L69-L71) | The actual determinant-line identification and its regularity. |
| 3.3–3.4 | [Common grid and simultaneous tail](../../lean/Deep.lean#L174-L269) | Local constancy of the clearing factors, pointwise divisibility and convergence for the specified samples. |
| 3.4 and 5.5 | [Grid isolation, exact tail and specialization](../../lean/Deep.lean#L78-L137) | The interpretation of the two locally constant functions as valuations. |
| 4.5–4.9 | [Two polynomial identities, dyadic obstruction and local exclusion](../../lean/Deep.lean#L141-L164) | The integer identities model the algebra. The field, Kummer map, local image and Selmer computation are proved in prose. |
| 5.6 | [Calibration equations](../../lean/Deep.lean#L167-L172) | An integer model of additive discrepancies. The analytic and arithmetic comparisons are separate inputs. |
| 8.4 | [Exterior operators](../../lean/Motion.lean#L13-L108) | The signs and cancellation hold on all Boolean occupancy functions. The integral matrix interpretation is in the text. |
| 8.7 | [Midpoint induction](../../lean/Motion.lean#L110-L195) | An integer theorem for any family satisfying the splitting inequalities. The real geometry and wire construction are proved in prose. |
| 8.14–8.17 | [Binomial maximizers and ties](../../lean/Motion.lean#L197-L324) | The recurrence, the ratio and the exact integer criterion are checked. Passage to logarithms and limiting slopes is in the chapter. |

Run these from the repository root.

```sh
lake build
lake env lean -DwarningAsError=true lean/Deep.lean
lake env lean -DwarningAsError=true lean/Motion.lean
python textbook/deep/verify.py
```

The Python check needs Python 3.10+ and no third-party packages. It checks finite matrix identities, the cubic-field arithmetic, local point counts, exterior signs, wire ratios, binomial modes, the plotted data, source links within this directory and agreement of printed code blocks with the Lean file. A finite test is evidence about its examples only. To regenerate Figure 8.1 run `python textbook/deep/envelopes.py`. To typeset the book, install ReportLab and the Tectonic executable and run the following from the root.

```sh
python textbook/deep/press.py textbook/deep/Tensor-Geometry-and-Strong-BSD.pdf
```

## How the studies fit the larger curriculum

The earlier [seminar book](../Book.md) gives the map of the subject. The studies here expand particular proofs across that map. A complete graduate treatment would still have to cover the following material.

| Volume | Material developed here | Central work still needed for a self-contained route |
| --- | --- | --- |
| I. Tensor restriction and spectra | Chapter 1 | Prove the strict spectral comparison theorem and its hypotheses from the order axioms. |
| II. Arithmetic tensor geometry | Chapters 2 and 8 | Construct the comparison laws of Input A over individual number fields. Derive the multi-place height inequality with Newton cuts, then develop cone values. |
| III. Arithmetic cohomology | The two-term local model in Section 3.2 | Construct the category, exact sequences, realizations and integral determinant lines. |
| IV. Periods and Galois comparison | Sections 3.3 and 5.5 identify the required valuations | Construct the marks and prove global determinant divisibility and specialization. |
| V. Analytic realization | Sections 3.5–3.9 | Obtain the section potentials, reflection, regularity and growth from the arithmetic construction. |
| VI. Rank and finiteness | The particular 2-descent in Chapter 4 | Establish both general rank inequalities and full finiteness of the Tate–Shafarevich group. |
| VII. The strong formula | The conditional deductions in Chapter 5 | Prove the central volume comparison, the anchor inputs and the descent of arithmetic coordinates over number fields. |

This is an independent, AI-assisted exposition. It does not certify the complete strong BSD argument or reproduce the upstream Lean development. [Chapter 7](Sources.md) and [Section 8.18](Motion.md#818-source-guide) give the specific source edition and dependencies so that revisions can be compared theorem by theorem.
