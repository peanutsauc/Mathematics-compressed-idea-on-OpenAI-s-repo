# Tensor Geometry and Strong BSD

**Further reading after the book.** [Follow the numerical coefficient over number fields](../../preprints/curve/README.md#the-leading-coefficient) and reconstruct the comparison with the arithmetic tensor curve. The later chapters contain solutions. Keep them separate from a blind attempt.

**For a blind attempt**, send only the raw text of [FirstAttempt.md](../trials/FirstAttempt.md) to a fresh reader. Save the submission before showing this page, the book or the [five transfer problems](../trials/Transfer.md). The [examiner's notes](../trials/Examiner.md) contain a separate research rubric and complete solutions to those five problems. No independent participant results are reported here.

**For a study group**, distribute [Tensor-Methods.pdf](../trials/Tensor-Methods.pdf) as a file before giving the same research question. This 56-page selection retains Chapters 1, 2, 8 and 9, omits the elliptic-curve argument and adds [a laboratory on singular matrices](../trials/Matrix.md). Page 50 contains the problem alone. Pages 51–56 recover a Taylor coefficient from arithmetic samples, compute it three ways and challenge the proof with four counterexamples. A reader of the full book can instead be assessed on reconstruction.

**[Tensor-Geometry-and-Strong-BSD.pdf](Tensor-Geometry-and-Strong-BSD.pdf)** · 340 pages · [Intervals and local indices](#intervals-and-local-indices) · [Arithmetic squares](#arithmetic-squares-and-reconstruction) · [Tensor model](#constructing-the-tensor-model) · [Packing theorem](#proof-of-the-packing-theorem) · [Four curves](#four-curves-and-a-general-reduction) · [Exam sheet](../trials/TwoCurves.md) · [Lean index](#what-the-lean-files-establish) · [Worked examination](Problems.md) · [Original manuscripts and dependencies](Sources.md)

Suppose an elliptic curve and a pair of twists give you an exact quotient of leading coefficients. Which individual leading coefficient have you learned? In the example of conductor 389 the quotient leaves two independent unknowns. Calculating three Selmer groups, correcting for missing Euler factors and fixing the two unknowns require three different arguments. The distinction becomes visible even at the prime three.

This is the first set of proof studies following the [eight-meeting seminar](../README.md). It follows three routes. The tensor geometry route develops measurements compatible with arithmetic. The elliptic route starts from specified inputs in the arithmetic cohomology papers and reconstructs selected proofs downstream. Chapter 2 is **not** a proof of those inputs. The finiteness route traces one of the hypotheses of Chapter 13 back to its arithmetic and geometric inputs. The numbering below is local to this book.

## Four curves and a general reduction

To learn how to give an entire proof in examples, read Chapters 11 and 12, close the book, then try [TwoCurves.md](../trials/TwoCurves.md). Its text also appears on page 119. Work without the following page until you can account for every primary component of the Tate–Shafarevich group and every factor in the coefficient. This exam assumes the two reference calculations. It is separate from the unaided research exercise.

| Task | Where to check the proof | Main outside results |
| --- | --- | --- |
| Compute a central value in two normalizations and prove triviality of the whole group | [Chapter 11](Anchor.md) | Modularity, theta identities and Rubin’s CM theorem |
| Certify a generator and isolate the derivative using an integer square | [Chapter 12](Derivative.md) | Canonical heights, modular twists, Tian–Yuan–Zhang, Kobayashi and Li–Tian–Yan–Zhu |
| Transfer both results through isogenies, computing the new factors | [Chapter 14](Isogeny.md) | The preceding two proofs, rational Tate modules and the criterion for good reduction |
| Identify the remaining work for an arbitrary target | [Chapter 13](Central.md) | The arithmetic and analytic inputs in Sections 13.4–13.9 remain hypotheses in this text |

The four examples use established theorems and cover ranks zero and one. The proof for an arbitrary rational curve is conditional. In particular, the conductor-389 calculation in Chapter 4 computes algebraic ranks and two-primary groups. It does not establish the full rank-two formula on its own.

## The finiteness argument

Start on page 125. Can the finiteness of every Selmer group rule out infinitely many locally trivial torsors? Explain the obstruction at one prime and the different obstruction across all primes. Build a family that survives every possible choice of a difference, then learn why the two comparisons must concern one measurement in one model.

The proof of the packing estimate in Section 17.9 assumes a simultaneous classical law. Section 16.1 shows why that extra hypothesis can fail. Chapters 20–24 prove the general packing theorem under the hypotheses of Section 20.1. Chapters 26–33 derive tensorization and the three degree bounds from arithmetic inputs. Chapters 34–48 derive quotient reconstruction and the initial square from the inputs listed below. The earlier simultaneous arithmetic construction, field data, switches and mask propagation still require separate proofs. Section 19.8 tracks the [December 25 correction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/README.md) and explains what finiteness would supply to the BSD argument.

**Assess transfer.** Give a human or a fresh model only the [five questions](../trials/Finiteness.md) after study. The altered exponents and ternary coefficients require new calculations. Grade the first attempt against the [30-mark key](../trials/FinitenessKey.md). This test covers the finiteness chapters and is separate from the blind BSD study. No participant results are claimed.

## Proof of the packing theorem

Read pages 154–188 after Chapters 16–17. If three line flags do not have a common probability law, how can a bound on a join force two endpoints to be close? The argument uses two variations of a minimizing flag. Changing the duration of its last legs bounds how much we know about the endpoint. Adding weight to a fresh register gives a prediction. A single coupling lets us compare those predictions even when they were made under different measures.

Reconstruct the estimates in Section 24.3 before reading Section 24.4. Explain which contraction finds a lower bound, which compares scales and why a common target is essential in Section 23.5. Chapter 22 uses a diagonal subsequence for the countable collection of tests needed here. Section 25.5 names the remaining arithmetic inputs. The proof of packing by itself gives neither finiteness nor the leading coefficient.

**After study**, hand a fresh reader the [closed-book examination](../trials/Packing.md) alone. It varies the cost, prior, observations and error scales. Compare the first submission with the [worked solutions and marking guide](../trials/PackingKey.md). No independent reader results are claimed.

## Constructing the tensor model

Read pages 189–227 after Chapters 16, 17, 20 and 25. The model has to work for every word before a close pair is chosen. Start with the two-coordinate example in Section 26.6. It shows why changing a local lattice gives an optimizer that can fail to scale linearly. Reconstruct the homogeneous mean in Section 31.6, then justify every earlier step that construction needs.

| Question to answer without notes | Where to check | What still enters as a hypothesis |
|---|---|---|
| How does the index of a local change control a global distance? | [26.3–26.6](Vertical.md) | The local displacement and index theorems and the existence of good optimizing cuts |
| What pays for the failure of reduction to commute with grading? | [27.4–27.5](Grading.md) | Arithmetic reduction, degree and reconstruction rules |
| Why do Gaussian laws survive in each component of a slice? | [28.2–28.4](Gaussian.md) | An initial Gaussian family and the splitting rules for bundles |
| Why choose a model by a sequence of optimizations? | [29.1–29.5](Extremal.md) | One full model meeting the initial bounds, with compactness from Chapter 27 |
| How do orthogonality and conditioning lead to independence? | [30.1–30.5](Twists.md) | Two active primes with the comparisons derived in Chapters 27–28 |
| How can good scales be used simultaneously? | [31.3–31.6](Mean.md) | A common list of nonnegative costs |
| Why is a different arithmetic model for each word insufficient? | [33.1–33.5](Probes.md) | The initial-square theorem, field data and the separate switch estimates |

The [examination](../trials/Tensorization.md) varies the support error, event mass, grid length, tree accuracy and continuity estimate for bit readings. Distribute it alone after studying Chapters 26–32. The [worked key](../trials/TensorizationKey.md) gives 30 marks and includes counterexamples. These exercises test reconstruction of individual arguments. No blind proof of strong BSD by an independent reader has been recorded here.

## Arithmetic squares and reconstruction

The guide on page 228 opens three routes through Chapters 34–49. For a first calculation, start on page 281 with [the polynomial laboratory](PolynomialLab.md). Compute the first five nonzero section spaces by hand. Change the test polynomial to one sharing a factor with the constraints and identify the exact division step that fails.

| Question | Proof to reconstruct | What is still an input |
|---|---|---|
| Can a square be rebuilt after many small quotients? | [Chapters 34–42](Reconstruction.md) return to [Section 27.1](Grading.md). Use the intersection argument in Section 42.4. | Ambient category and tower calculus, folded input squares, invariance, bounded budgets and positive limiting group masses |
| Where does the first folded square come from? | [Chapters 43–47](BasicSquare.md) derive the realization and constrained kernel formulas. A proof of the [area estimate](Area.md) must account for the shorter shift of the vanishing sections. | Arithmetic interval selection, local station diagrams, passage to real bands and the uniform degree estimates listed in Section 43.1 |
| How do readings on that square acquire a distance? | [Chapter 48](GaussianLimit.md) constructs the states, repairs the finite tables and returns to [Section 33.1](Probes.md). | The ray certificate, transport of letters and completeness of the height-zero flag cone |

Try the [eight-question examination](../trials/Squares.md) without notes before opening the [worked key](../trials/SquaresKey.md). The 60 marks cover altered hypotheses and counterexamples. The [finite checks](verify_square.py) independently compute polynomial kernels by elimination. Section 48.7 separates the conditional finiteness route from the integral and analytic comparisons still required for a general leading coefficient.

## Intervals and local indices

The guide on page 285 opens Chapters 50–67. Return to [Section 43.1](BasicSquare.md) after this unit. It uses three conclusions that we can now reconstruct from the earlier hypotheses in [Section 50.4](ScaleBook.md).

| Question | Where the proof turns | What still enters as an input |
| --- | --- | --- |
| Can one choice control every mesh slot? | [Selection](Selection.md) makes the array internal. [Minimax](Minimax.md) bounds its columns. [Weighting](Mixture.md) compensates for the lengths lost by slicing. | Individual existence at new indices, the common presentation and score rules, packing and synchronization generators. |
| Why do the measurements survive that choice? | [Joint laws](FlagLaws.md) uses mixed differences. [Transport](Leaves.md) keeps the correct intersections. [Real bands](RealBands.md) transports the enclosing label. | The original ray certificate, exact diagram and restriction rules, and the weak curve hypotheses for relaxation. |
| Why can many extra conditions have one price? | [Pascal inversion](Pascal.md) creates vanishing. [Excess cancellation](Excess.md) descends an inequality. [Normalization](Slack.md) restores the thresholds after division by the retained fraction. | The local station quotient, conductor comparison, absolute station constant and specialization of the filtered diagrams. |

**Try a finite problem first.** For the threshold list `0, 5, 5, 5, 5`, require every increment to be zero or one. How small can you make the largest correction? How small can you make their sum? [Sections 63.3–63.4](Ramps.md) and [64.3–64.5](Slack.md) develop two finite refinements and explain how the second improves the local estimate for sparse violations. [Chapter 67](LocalLab.md) is an independent calculation in a two-branch model.

Take the [80-mark examination](../trials/Intervals.md) before reading its [worked key](../trials/IntervalsKey.md). The [reproducible checks](verify_intervals.py) compare both optimizers with exhaustive searches and compute projected ranks directly from the original matrices. These tests and the Lean proofs of finite statements leave the upstream arithmetic inputs and the general leading-coefficient comparison open in this exposition.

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
| 69–80 | [9. One global tensor from local estimates](Newton.md) | Solve a sharp deletion problem. Prove the multi-place height bound from the stated comparison inputs. Track the cost of auxiliary denominators and the order of the limits. |
| 81–93 | [10. Discovering a relative route to strong BSD](Discovery.md) | Find the ambiguity left by balanced products. Derive a conditional formula, construct counterexamples to weaker arguments and identify the arithmetic hypotheses still needed. |
| 94–101 | [11. A complete calculation in rank zero](Anchor.md) | Compute four isogeny Selmer groups, identify a modular form, evaluate its Mellin integral and remove the odd-primary groups. |
| 102–108 | [12. A derivative, a generator and every prime](Derivative.md) | Prove the generator by height bounds. Control an infinite Fourier tail, isolate a square and account for bad reduction at five. |
| 109–118 | [13. From one central value to every rank](Central.md) | Compute the determinant contraction, specialize on prime-dependent progressions and reconstruct the conditional one-twist argument. |
| 119–124 | [14. Can you transfer the proof to another curve?](Isogeny.md) | Solve two further cases by computing component groups, periods and the index on the free lattice. |
| 125–128 | [15. What finite descent leaves open](Periods.md) | Prove the Selmer image formula and preserve large periods for every signed difference. |
| 129–134 | [16. Geometry without a joint probability law](Flags.md) | Use pivot sets and minors to derive curvature, four-point bounds and layer convexity. |
| 135–140 | [17. Finding one pair after averaging](Collision.md) | Turn local image sizes into a join bound, apply packing and prove a special case by Gaussian comparison. |
| 141–146 | [18. Detecting a digit through two reductions](Detection.md) | Derive both interleaving estimates, interpolate witnesses and control the endpoint error. |
| 147–153 | [19. One model for all differences](Assembly.md) | Check the conversion factor and conditioning losses, then prove finiteness under explicit inputs. |
| 154–159 | [20. How to work with two flags at a time](RankLattices.md) | Build the pair law and prove the directed action inequality without a triple law. |
| 160–165 | [21. The common center and its two variations](Center.md) | Minimize over cuts, differentiate the optimum and find unused registers. |
| 166–172 | [22. From an entropy bound to a common measure](Coupling.md) | Extract limiting valuations and construct one coupling on different chains. |
| 173–177 | [23. What the second variation measures](Variation.md) | Separate the prediction error from squared distance and bound the discrepancy. |
| 178–183 | [24. A prediction at many scales](Packing.md) | Compare two contractions, transfer the prediction and prove the finite-scale and sharp estimates. |
| 184–188 | [25. Which independence does the proof need?](Independence.md) | Prove independence of fresh pairs from specified model properties. Identify the remaining inputs. |
| 189–194 | [26. A vertical flag from local changes of lattice](Vertical.md) | Derive the support inequality, stability, height and increments. |
| 195–199 | [27. Comparing two orders of modification](Grading.md) | Control errors in reduction on successive quotients and prove a comparison of degrees. |
| 200–203 | [28. Keeping the Gaussian coordinates after a split](Gaussian.md) | Recover conditional laws of the apartment and two inequalities for changes of model. |
| 204–208 | [29. Selecting a model that survives conditioning](Extremal.md) | Optimize over budgets, then force exact transport of expressions. |
| 209–213 | [30. Why the argument uses two primes](Twists.md) | Use small and large twists, prove the product isometry and obtain independence. |
| 214–217 | [31. A homogeneous mean from small scales](Mean.md) | Prove simultaneous approximation with an explicit bound on the number of leaves. |
| 218–222 | [32. Entropy bounds for two readings](Readings.md) | Estimate the effect of changing a rare bit, then repair both margins of the joint law. |
| 223–227 | [33. Choosing the model before the signed difference](Probes.md) | Verify two threshold inequalities and deduce the common degree bounds of Chapter 19. |
| 228 | [Arithmetic squares and reconstruction](#arithmetic-squares-and-reconstruction) | A second contents page links to the two constructions and the polynomial laboratory. |
| 229–232 | [34. What an arithmetic square must do](SquareRules.md) | Derive the error bound for repeated predicates and exactness on neutral cuts. |
| 233–235 | [35. Recovering degree after small objects disappear](Relaxation.md) | Maximize degree over representatives and compare two lattice changes. |
| 236–238 | [36. Reading a vertical degree from horizontal sections](Tape.md) | Recover height from the deficit of sections and prove the division lemma. |
| 239–241 | [37. Recovering sections from one prime](Digits.md) | Balance a generator and prove recovery at a single prime. |
| 242–245 | [38. Deriving the delay flag from constrained sections](Delays.md) | Construct an attaining cut using all shifts and distinguish the two one-sided derivatives. |
| 246–249 | [39. When the vertical and horizontal constructions agree](SlotLaws.md) | Force a cut by its digits and lift a move to a slot. |
| 250–252 | [40. Taking a quotient at two optimizing widths](Quotients.md) | Prove the corrected kernel identity and allow a second history on a quotient. |
| 253–255 | [41. Keeping a budget across arbitrarily many quotients](Budgets.md) | Sum critical degrees and probe deficits with no minimum bin size. |
| 256–259 | [42. Reconstructing a folded square](Reconstruction.md) | Identify the two digit reductions by measuring their intersection. |
| 260–262 | [43. From simultaneous arithmetic data to a basic square](BasicSquare.md) | Check weights, matrix ranks and the two budget bounds from simultaneous arithmetic inputs. |
| 263–265 | [44. Two ways to read a prime](Shells.md) | Use long bars to commute projection and short bars to read digits from a period. |
| 266–268 | [45. Two periods determine every branch](Realization.md) | Use two split primes and a joint kernel-image estimate to recover all branch lengths. |
| 269–272 | [46. The area bound and the missing width](Area.md) | Derive the area bound by comparing stations and summing degrees. |
| 273–275 | [47. Locating the kernel inside the delay flag](Restriction.md) | Exclude cancellation across block boundaries and recover the optimizing cuts. |
| 276–280 | [48. Gaussian flags and a balanced refinement](GaussianLimit.md) | Pass from the ray certificate to height-zero flags and bound a controlled flip. |
| 281–284 | [49. A polynomial laboratory and an inverse problem](PolynomialLab.md) | Compute a constrained polynomial module, break a kernel formula and recover a multiset of delays. |
| 286–288 | [50. Which choices have to be simultaneous?](ScaleBook.md) | Separate internal uniformity, four precisions and the upstream inputs. |
| 289–291 | [51. What a single interval must witness](Witness.md) | Read the two scores and show that all chosen cuts pass the generator tests. |
| 292–294 | [52. An internal family from individual existence](Selection.md) | Use germs, a finite cover and saturation to choose witnesses simultaneously. |
| 295–297 | [53. Extending a passing cut to every slot](Synchronization.md) | Split at a bit boundary and pair a branch injection with its complement. |
| 298–300 | [54. Why repetition preserves the degree](Amplification.md) | Transport both charges and obtain the mean bound of 3,000. |
| 301–303 | [55. Solving the finite game inside the model](Minimax.md) | Prove the minimax implication, trim the support and obtain 26,000. |
| 304–306 | [56. Building the interval with the right weights](Mixture.md) | Solve for the product coefficients and recover the desired post-slice probabilities. |
| 307–309 | [57. The joint law survives the mixture](FlagLaws.md) | Recover joint cell masses, control representative errors and mix Gaussian couplings. |
| 310–312 | [58. Moving arrays of flags through the square](Leaves.md) | Transport a permuted pair and identify which matrices can mix lanes. |
| 313–315 | [59. Real bands and the direction of a degree inequality](RealBands.md) | Keep the enclosing label while identifying the actual real band. |
| 316–318 | [60. One lattice for many interpolation conditions](IndexGain.md) | Rewrite a tuple of local conditions as a change of lattice on one image. |
| 319–322 | [61. Pascal inversion over a common lattice](Pascal.md) | Derive orders of vanishing with a common unit and inverse Pascal. |
| 323–325 | [62. Why excess intersections cancel](Excess.md) | Compare two reductions on one shared window and descend the numerical inequality. |
| 326–328 | [63. Repairing integer thresholds optimally](Ramps.md) | Prove the exact least possible maximum displacement of integer thresholds. |
| 329–331 | [64. Paying the error after normalization](Slack.md) | Remove the loss from dividing by the interval fraction and minimize the average change. |
| 332–334 | [65. From a local index to the probe bound](ProbeBound.md) | Combine the restriction, width and ramification terms in the degree deficit. |
| 335–337 | [66. Real orders, completed coefficients and inertia](Inertia.md) | Pass to real orders and show which local coefficients preserve the common lattice. |
| 338–340 | [67. A laboratory with two branches](LocalLab.md) | Compute the rank changes over truncated polynomial rings and test two failure modes. |

**For a tensor seminar**, work through Chapters 1 and 2, then solve Questions 1 and 2. Continue with [Chapter 8](Motion.md). Prove the exterior identity on one subset before looking at the wire argument. When deriving joint convexity, explain why the number of moving legs survives the split even though their dimensions change. Reconstruct the proof of Theorem 2.10 with no common choice across fields at the start. Explain why compactness of the local spaces cannot select the initial geometric functional.

**For an arithmetic seminar**, start with Chapter 4. Only after the three algebraic ranks have been justified, read Sections 5.1–5.3. Go back to Chapter 3 to reconstruct the analytic comparison they use. Finish Chapter 5 and Questions 3–8. In the final presentation, write every arithmetic input on the board before the first cancellation.

**For a discovery seminar**, hand out only Section 9.1 and collect proposed deletion rules. In Section 9.8, stop before the approximation lemma and ask where the denominators can go. Start Chapter 10 by asking the class for two analytic families with identical relative data. Require a test that separates them and state what that test still misses.

**For guided reconstruction**, supply one chapter and the questions in Section 6.1 without the solutions. Ask for a complete derivation, a list of the hypotheses consumed and one counterexample after removing a hypothesis. Grade the three separately. Reject a solution that uses the desired leading coefficient as an input, infers full finiteness from one primary component, or uses the identity theorem at a boundary accumulation point. Compare with Section 6.2 only after recording the attempted proof.

## What the Lean files establish

The [17 theorems for Chapters 1–6](../../lean/Deep.lean), [22 theorems for Chapter 8](../../lean/Motion.lean), [9 for Chapter 9](../../lean/Newton.lean), [8 for Chapter 10](../../lean/Discovery.lean), [13 for Chapters 11–12](../../lean/Anchors.lean), [8 for Chapter 13](../../lean/Central.lean), [8 for Chapter 14](../../lean/Isogeny.lean), [6 for Chapter 15](../../lean/Periods.lean), [7 for Chapter 18](../../lean/Layers.lean), [6 for Chapters 18–19](../../lean/Repetition.lean), [5 on cut order and balance](../../lean/CutBalance.lean), [8 on the packing estimates](../../lean/Packing.lean), [8 on vertical flags and grading](../../lean/Vertical.lean), [6 on selection and twists](../../lean/Terms.lean), [7 on interpolation and reading flags](../../lean/Readings.lean), [5 on probe costs](../../lean/Probes.lean), 60 in the six modules for Chapters 34–49, 89 in eight modules for Chapters 50–67 and [6 for the methods laboratory](../../lean/MatrixLab.lean) use Lean 4.24.0 with its standard library. The links below open the exact statements. The names after each link are assumptions or steps to audit when translating the theorem back into mathematics.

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
| 9.6–9.13 | [Prefix cover, surviving terms and finite estimates](../../lean/Newton.lean#L19-L152) | The order argument uses arbitrary alphabets. Rational scores model the inequalities. The number field, local norms, approximation lemma and real comparison are in the text or cited inputs. |
| 10.6–10.13 | [Balanced products, classification and calibration](../../lean/Discovery.lean#L23-L117) | The scores are rational and the lists abstract. Finiteness, the analytic comparison and the arithmetic values of the reference curves require separate proofs. |
| 11.2–12.3 | [Translation, isogeny, duplication and local tests](../../lean/Anchors.lean#L12-L63) | The group maps, Kummer comparison and reduction from rational points to the finite residue tests are justified in the text. |
| 12.4–12.10 | [Index exclusion, derivative interval and integer square](../../lean/Anchors.lean#L66-L121) | The bounds are modeled over rational numbers. Real heights, Mellin integration and the integrality theorem are separate inputs to the formal part. |
| 13.3–13.11 | [Contraction and simultaneous conclusion from separate branches](../../lean/Central.lean#L13-L90) | The proof imports the earlier exact progression theorem. It assumes specific coordinate equations in integral bases. |
| 14.4–14.8 | [Local residues, primitive image and the two cancellations](../../lean/Isogeny.lean#L18-L51) | Cohomology, real components and the canonical height limit are treated in prose. |
| 15.3–15.5 | [Binary words, period bounds and lifting fibres](../../lean/Periods.lean#L16-L81) | The Kummer maps and the period predicate are justified in the text. |
| 18.2–18.4 | [Short intervals, excess and the two-test budget](../../lean/Layers.lean#L14-L81) | Uses integer weights on a discrete grid. The continuous layer theorem is an input. |
| 18.6–19.7 | [Cancellation, repeated sums and the same-measurement contradiction](../../lean/Repetition.lean#L12-L76) | The scalar inequalities are proved in integer units. Arithmetic witnesses and the flag realization remain outside Lean. |
| 20.2–22.4, 25.2 | [Cut minimizers, balance and zero sets](../../lean/CutBalance.lean#L12-L77) | The cut operations are abstract and the values integral. Limits, entropy and the construction of the coupling are in the text. |
| 24.1–24.5 | [Contraction, excess and restoration of distance](../../lean/Packing.lean#L9-L73) | The scalar results use rational numbers. The geometric hypotheses and passage to the sharp bound require the proofs in the book. |
| 26.4–28.4 | [Support, height, error control and rigidity](../../lean/Vertical.lean#L9-L75) | Scalar consequences of the support inequalities and degree rules over the rationals. |
| 29.3–30.3 | [Transport of terms, weighted energy and two twists](../../lean/Terms.lean#L33-L117) | The proof on arbitrary finite expressions assumes the earlier distance equalities and the midpoint rule. The weighted list proof is finite. |
| 31.3–32.4 | [Common trees, good weight, bit restoration and marginal repair](../../lean/Readings.lean#L23-L94) | The tree induction assumes interpolation respects the product map. The limit construction and entropy estimates are in the text. |
| 33.3–33.5 | [Thresholds, mesh error, three costs and replication](../../lean/Probes.lean#L9-L42) | The scalar inequalities take the initial degree estimates as hypotheses. |
| 34–35 | [Seven proofs on predicates, rebate and normalization](../../lean/Degree.lean) | Abstract metric operations and scalar order comparisons. The category construction is in the text. |
| 38, 49 | [Sixteen proofs on profiles and the inverse problem](../../lean/Delays.lean) | Arbitrary finite lists of integer delays, including recovery up to permutation, and a rational optimizer inequality. |
| 40–42 | [Ten proofs for intervals and budgets](../../lean/Bins.lean) | The chain estimate is by induction. The strict rank limit and its category are external to Lean. |
| 44–45 | [Nine proofs on shells and equality of contributions](../../lean/Shells.lean) | The local equations and the real-period argument are inputs to the finite calculations. |
| 46–47 | [Nine proofs on mesh sums and discrepancies](../../lean/Area.lean) | Arbitrary finite right-endpoint sums on a uniform rational mesh. Prime number estimates and block localization are in the text. |
| 48 | [Nine proofs for the finite refinement](../../lean/GaussianLimit.lean) | The table construction preserves both lists of counts. The probability limits and ray certificate are outside Lean. |
| 51–54 | [Witness.lean](../../lean/Witness.lean) · 10 | Penalty and length comparisons, propagation of averaging error on arbitrary binary trees. Selection in the external model is in the text. |
| 55 | [Menu.lean](../../lean/Menu.lean) · 10 | Integer quantization, domination of rational payoffs and trimming. The convex separation argument is given in Section 55.3. |
| 56–57 | [Mixture.lean](../../lean/Mixture.lean) · 10 | Weighted rectangular differences, clipping, normalization and distance bands for finite rational data. |
| 61 | [Differences.lean](../../lean/Differences.lean) · 11 | Arbitrary-order forward differences of binomial columns and Pascal inversion over the rationals. The integral polynomial proof appears in Section 61.3. |
| 62 | [Excess.lean](../../lean/Excess.lean) · 10 | Scalar inequalities on mixed windows, block telescoping and induction over filtration splits. Identifications of reductions are geometric inputs. |
| 63 | [Ramps.lean](../../lean/Ramps.lean) · 16 | The greatest minorant, attainment of prefix minima and an exact criterion for any uniform error budget. |
| 64 | [ThresholdCost.lean](../../lean/ThresholdCost.lean) · 8 | Every admissible final height has an attaining path, with an if-and-only-if test for a given total displacement budget. |
| 61, 64–66 | [Losses.lean](../../lean/Losses.lean) · 14 | Row survival, rounding bounds, comparison through a common smaller cut and arithmetic assembly of degree inequalities. |
| M.4–M.8 | [Kernel equation, pairing and determinant expansion](../../lean/MatrixLab.lean#L20-L49) | The polynomial family has three rows. The general Smith basis argument and the analytic uniqueness proof are in the text. |

Run these from the repository root.

```sh
lake build
lake env lean -DwarningAsError=true lean/Deep.lean
lake env lean -DwarningAsError=true lean/Motion.lean
lake env lean -DwarningAsError=true lean/Newton.lean
lake env lean -DwarningAsError=true lean/Discovery.lean
lake env lean -DwarningAsError=true lean/MatrixLab.lean
lake env lean -DwarningAsError=true lean/Anchors.lean
lake env lean -DwarningAsError=true lean/Central.lean
lake env lean -DwarningAsError=true lean/Isogeny.lean
lake env lean -DwarningAsError=true lean/Periods.lean
lake env lean -DwarningAsError=true lean/Layers.lean
lake env lean -DwarningAsError=true lean/Repetition.lean
lake env lean -DwarningAsError=true lean/CutBalance.lean
lake env lean -DwarningAsError=true lean/Packing.lean
lake env lean -DwarningAsError=true lean/Vertical.lean
lake env lean -DwarningAsError=true lean/Terms.lean
lake env lean -DwarningAsError=true lean/Readings.lean
lake env lean -DwarningAsError=true lean/Probes.lean
lake env lean -DwarningAsError=true lean/Degree.lean
lake env lean -DwarningAsError=true lean/Delays.lean
lake env lean -DwarningAsError=true lean/Bins.lean
lake env lean -DwarningAsError=true lean/Shells.lean
lake env lean -DwarningAsError=true lean/Area.lean
lake env lean -DwarningAsError=true lean/GaussianLimit.lean
lake env lean -DwarningAsError=true lean/Witness.lean
lake env lean -DwarningAsError=true lean/Menu.lean
lake env lean -DwarningAsError=true lean/Mixture.lean
lake env lean -DwarningAsError=true lean/Differences.lean
lake env lean -DwarningAsError=true lean/Excess.lean
lake env lean -DwarningAsError=true lean/Ramps.lean
lake env lean -DwarningAsError=true lean/Losses.lean
lake env lean -DwarningAsError=true lean/ThresholdCost.lean
python textbook/deep/verify.py
python textbook/deep/verify_anchors.py
python textbook/trials/verify_discovery.py
python textbook/deep/verify_finiteness.py
python textbook/deep/verify_packing.py
python textbook/deep/verify_tensorization.py
python textbook/deep/verify_square.py
python textbook/deep/verify_intervals.py
```

All eight Python checks use Python 3.10+ and the standard library. The first checks finite matrix identities, the cubic-field arithmetic, local point counts, exterior signs, wire ratios, binomial modes, the plotted data, source links within this directory and agreement of printed code blocks with the Lean files. The second checks the two isogeny descents, the height and exponential inequalities, the Fourier coefficients against point counts, the valuation calculations and the companion curves. The third checks the examples, including 32,768 prefix families and 37,449 lists for the transfer problems, plus the lattice basis, pairing and determinant calculations of the methods edition. The fourth checks signed coefficients, cyclic torsion images, all 441 pairs of full flags in the three-dimensional space over the two-element field, the minimum-minor formula, sorting costs, wraparound and common thresholds. The fifth checks 147 families of minimizing cuts, the conditional coupling on 102 chains, shared rounding and 1,500 scalar contractions using exact arithmetic. The sixth checks support and contraction on 28,561 pairs, conditional laws, equal-weight interpolation on a tripod, marker arrangements, 40,588 table repairs, binomial inversion and 1,305,088 threshold positions. The seventh checks 157 kernel and overlap cases, 11,440 delay multisets, 6,558 uniform sums, 9,330 uneven meshes, 10,153 table repairs and the separate examination examples. The eighth checks 559 distributions, 729 pairs of joint laws, 2,844 threshold tables, 1,615 exact forward differences, 2,169 two-branch ranks and 128 mixed-window examples, plus the examination data. A finite test is evidence about its examples only. To regenerate Figures 8.1 and 64.1 run `python textbook/deep/envelopes.py`. To typeset the book, install ReportLab and the Tectonic executable and run the following from the root.

```sh
python textbook/deep/press.py textbook/deep/Tensor-Geometry-and-Strong-BSD.pdf
python textbook/deep/press.py --methods textbook/trials/Tensor-Methods.pdf
```

## How the studies fit the larger curriculum

The earlier [seminar book](../Book.md) gives the map of the subject. The studies here expand particular proofs across that map. A complete graduate treatment would still have to cover the following material.

| Volume | Material developed here | Central work still needed for a self-contained route |
| --- | --- | --- |
| I. Tensor restriction and spectra | Chapter 1 | Prove the strict spectral comparison theorem and its hypotheses from the order axioms. |
| II. Arithmetic tensor geometry | Chapters 2, 8 and 9 | Construct the comparison laws of Input A over individual number fields and develop cone values. |
| III. Arithmetic cohomology | Local models in Sections 3.2, 10.3–10.4 and 13.3–13.5 | Construct the category, exact sequences, realizations and integral determinant lines. |
| IV. Periods and Galois comparison | Sections 3.3, 5.5 and 13.2–13.8 derive the valuation identities from coordinate inputs | Construct the marks and prove global determinant divisibility and specialization. |
| V. Analytic realization | Sections 3.5–3.9 | Obtain the section potentials, reflection, regularity and growth from the arithmetic construction. |
| VI. Rank and finiteness | The 2-descent in Chapter 4, the four cases in Chapters 11, 12 and 14 and conditional finiteness in Chapters 15–19 with packing and tensorization developed in Chapters 20–33 and the square constructions in Chapters 34–48 and 50–66 | Prove both general rank inequalities, the upstream inputs of Section 50.4, the simultaneous field data and the remaining switch and propagation estimates. |
| VII. The strong formula | The reference curves and the conditional deductions in Chapters 5, 10 and 13 | Prove the central volume comparison, global section identities and the descent of arithmetic coordinates over number fields. |

This is an independent, AI-assisted exposition. It does not certify the complete strong BSD argument or reproduce the upstream Lean development. [Chapter 7](Sources.md), [Section 8.18](Motion.md#818-source-guide) and the source notes in Chapters 9–48 and 50–66 give the specific source edition and dependencies so that revisions can be compared theorem by theorem.
