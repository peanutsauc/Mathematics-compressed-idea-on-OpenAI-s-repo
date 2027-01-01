# The GLₙ submission, from tensors to reciprocity and companions

[Exploration 9](../curve/README.md) compares the anonymous declarations with OpenAI's arithmetic tensor curve. [Follow the sign estimate](../curve/Sign.md) from the readable account back to Lean.

**Exploration 8 · 31 December 2026** · [Start at Chapter 16](PrimeCrossing.md) · [Selection experiments](selectors.html) · [Exact checks](rigidity.py)

Two arguments supply the inputs used in [Chapter 12](Boxes.md). Chapters [16](PrimeCrossing.md) and [17](Filling.md) explain why an average over many primes can bound every power at one prime. Chapters [18](Coherence.md) and [19](Selectors.md) show how a rank obstruction forces a limiting probability law to choose a single value. [Chapter 20](Stability.md) extends the selection argument in a separate approximation problem and proves a sharp formula for the worst error.

**Try it.** Open [selectors.html](selectors.html) offline. Change a single fixed coordinate into a choice between zero and one. Then compare the dimensions before and after taking translates. In the second experiment increase the number of pieces with dimension held fixed. [The proof](Stability.md#203-two-finite-estimates) explains how the error bounds are calculated.

## Compatible systems from a single cover

**Exploration 7 · 31 December 2026** · [Start at Chapter 11](Companions.md) · [Interactive experiments](precision.html) · [Reproduce the finite checks](companions.py)

How can approximate measurements at many places lead to a single exact action? We return to the compatibility step in [Chapter 7](Assembly.md). The proof first transfers a polynomial relation. A separate geometric estimate gives accuracy at large powers. A reversible recurrence then forces equality at all powers. [Chapter 15](Realization.md) explains why that still leaves a representation to construct, and what the source means by a motive.

**Try it.** Download [precision.html](precision.html) and open it offline. Compare the three coordinate vectors with all seven directions. Then remove the last observation of a periodic sequence and see why two starting blocks can fit the very same readings.

## Global reciprocity and local monodromy

**Exploration 6 · 31 December 2026** · [Start at Chapter 6](Reciprocity.md) · [Monodromy laboratory](ranks.html) · [Reproduce the experiments](monodromy.py)

What can an infinite list of Frobenius polynomials tell you about one missing prime? [Chapter 6](Reciprocity.md) defines the matching problem and [Chapter 7](Assembly.md) follows the finite-cover, transfer and gluing arguments. [Chapter 8](Monodromy.md) gives a two-dimensional counterexample and reconstructs the extra local comparison. Chapters [9](RankTests.md) and [10](Linked.md) derive minimum sets of powers that suffice under two different promises. The minimum can fall from two tests to one, or even to zero, as more structure becomes available.

**Try it.** Download [ranks.html](ranks.html) and open it locally. In the first example, remove power 4 to see an undetected rival. Select power 2 instead. Switch to **Lengths only** and repeat. The change in the answer comes from which rivals are allowed.

## From a crossing tensor to prime codes

**Exploration 5 · 30 December 2026** · [All 29 Results declarations](Index.md) · [Interactive band laboratory](bands.html) · [Repository](../../README.md)

How could a lower bound for a four-terminal tensor enter an argument about the zeros of the Riemann zeta function? The most revealing intermediate object in the anonymous [constantterm/gln submission](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/README.md) is a **prime code**. It is a family of geometric subobjects indexed by a group. Multiplication by a prime class moves the family, while a measurement at that prime sees little change. The uniformity required for every positive power of the prime is crucial.

These independent, AI-assisted notes work through selected definitions, proof terms and consequences. The source gives its author as anonymous. The names in monospace refer to the cited Lean development. The finite models, calculations and exercises are our exposition. We make no claim of priority or independent certification of the submission.

## Choose a first problem

| Starting question | Chapter | What you will be able to derive |
| --- | --- | --- |
| Why can an arbitrarily thin tube gain an entire rational direction? | [1. The crossing tensor](Crossing.md) | An exact threshold, a restricted flattening obstruction and the fourth moment of a signed sum |
| Where does the exponent $`1/2`$ come from? | [2. Prime codes](Codes.md) | Two different square-root estimates and the exact normalization of the Hecke test |
| What does the word “shtuka” mean in this repository? | [3. Three signatures](Shtukas.md) | A trace-duality test, a finite-rank modular argument and an $`L^1`$ distance from three readings |
| How many coordinates does a collection of intervals need? | [4. Barcodes](Bars.md) | Existence, uniqueness of the endpoint multiset, a sharp dimension formula and its converse |
| How does one prime produce several local factors? | [5. Cusp forms as covers](Covers.md) | A return-map determinant formula and an obstruction to recovering cycles from all traces |
| What does a good prime observe? | [6. Reciprocity](Reciprocity.md) | The order of quantifiers, inverse Frobenius, transport of fields and the half-weight shift |
| Where is the global action constructed? | [7. Assembly](Assembly.md) | The finite-cover input, dualization, and a single intertwiner from matched constituents |
| What can all characteristic polynomials miss? | [8. Monodromy](Monodromy.md) | A formula for rank excess in an extension and reconstruction by labelled cuts |
| How many rank measurements suffice? | [9. The scalar problem](RankTests.md) | A sharp criterion, a filtered matrix witness and a minimum sampling algorithm |
| What does knowing the endpoints buy? | [10. Linked segments](Linked.md) | The first positive rectangle, exact intervals of strict rank increase and the labelled optimum |
| How can a single cover supply every coefficient prime? | [11. Companions](Companions.md) | An induced trace, a common translated recurrence and the degree bound |
| Where does the geometry enter? | [12. Boxes](Boxes.md) | A real frame, an integral module, controlled digit shifts and the cost of removing an auxiliary coordinate |
| Can one valuation shell expose a nonzero matrix? | [13. Matrix probes](Probes.md) | The largest-entry argument and an optimal finite sampling distribution |
| When does an approximate tail imply an identity? | [14. Precision](Precision.md) | Reversibility, a sharp erasure threshold and a two-candidate error bound |
| Why is a virtual trace insufficient? | [15. Realization](Realization.md) | The source's definition of a motive, weight separation, continuity and Newton identities |
| Why is the power absent from the error bound? | [16. Prime crossing](PrimeCrossing.md) | Two endpoint comparisons, the tensor codimension identity and the grid constants |
| Why can the cells overlap? | [17. Filling](Filling.md) | A Shearer inequality, a signed integral correction and a two-scale argument |
| How does integrality force a dimension bound? | [18. Coherence](Coherence.md) | The incompatible estimates for removal of one index |
| When is a random limit deterministic? | [19. Selectors](Selectors.md) | Splicing, uniqueness modulo null sets and the continuous representative |
| What if every fit may have errors? | [20. Stability](Stability.md) | A sharp bound in measure for ultrametric targets, with a finite-menu formula |

For a first pass with linear algebra, start with Chapter 4. Download [bands.html](bands.html) and open it offline. Choose **Touching**, then **A free cell**. Both have peak dimension one. Only the second can reuse its first coordinate. In **Twin A** and **Twin B** even adjacent ranks agree. Select the cell $`(1,3)`$ to identify the missing information.

## A route through the submitted proof

This map follows selected calls and typeclass inputs to the **classical zeta conjunct** of [Results.riemann_hypothesis_standard_and_pairs](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L132-L137). The other conjuncts have their own proofs. Arrows record selected dependencies, including hypotheses supplied by instances. The profile and barcode chapters are separate studies.

```mermaid
flowchart TD
    S["Crossing obstruction"] --> P["Matrix costs"]
    P --> M["Local volumes"]
    M --> C["Charged models"]
    C --> T["Theta construction"]
    N["Level and character"] --> T
    T --> A["Prime code"]
    A --> R["Curve with sections"]
    D["Riemann–Roch input"] --> R
    R --> B["Orbit estimates"]
    G["Graphs and heights"] --> B
    B --> W["Weil inequality"]
    I["Independent primes"] --> W
    W --> H["Positive slack"]
    H --> V["Transform convergence"]
    Z["Real-axis input"] --> V
    V --> F["Residue vanishing"]
    F --> Q["Classical zeta conclusion"]
```

| Step to inspect | Source location | Question to ask |
| --- | --- | --- |
| Negate the seed, then build costs | [Seed](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/PlanarCrossing/Defs.lean#L34-L39) · [cost constructor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/CostComplexityMeasures/Main.lean#L26-L27) | Which constants precede the unbounded sequence of sizes? |
| Select volumes, then take limits | [minimax](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Cube/Volumes/Main.lean#L15-L28) · [initial models](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Cube/Main.lean#L8-L12) · [charges](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/ChargedBits/Main.lean#L144-L152) | Which tuple works for every full matrix? Which constant works at every register size? |
| Build a family with prime congruences | [code definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/Code.lean#L25-L49) · [level construction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/Main.lean#L33-L49) | Which finite exceptional set is allowed to depend on the depth? |
| Convert the code to an inequality | [curves](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/CodesAndCurves/Main.lean#L42-L55) · [graph input](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Main.lean#L7-L15) · [orbits](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Theorems.lean#L10-L36) | Where is a period distinguished from a power of a period? |
| Move from a bump to a complex zero | [test](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/WeilInequality.lean#L9-L50) · [residue](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Hecke/WeilInequality.lean#L126-L135) · [reflection](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Hecke/Zeta.lean#L33-L50) | Why can the test depend on the proposed zero? |

For the other two paths, begin at [the exported shtuka declaration](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Definitions.lean#L62-L63) and [the cusp form declaration](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L122-L125). Read each type before following its name. In particular, `St_shtuka_rank` defines a proposition in a separate file, and `IsBarcode` is a predicate. Neither name is a synonym for the exported `shtukas_definition`.

## Connections with arithmetic tensor geometry

Four comparisons with the [earlier textbook](../../textbook/deep/README.md) are useful for a seminar.

* In [Chapter 26](../../textbook/deep/Vertical.md) disjoint coordinates must survive reconstruction. In the present `World`, disjoint support is recorded using stabilizers of sites. It is the hypothesis under which tensor ranks multiply.
* [Chapter 16](PrimeCrossing.md) computes how an excess changes after adjoining a tensor factor on separate sites. [Chapter 17](Filling.md) uses submodularity of projected ranks instead. The first identity needs independence. The second estimate survives dependencies.
* In [Chapter 55](../../textbook/deep/Minimax.md) a choice must work against many tests. In the present volume lemma the test is a full matrix, and block sums combine tests before minimax is applied.
* In [Chapter 57](../../textbook/deep/FlagLaws.md) mixed differences recover a joint law from simultaneous thresholds. Here a mixed difference of **interval** ranks counts births and deaths with prescribed endpoints. The nonnegativity proof uses a quotient of an intersection by the sum of two larger-interval intersections.

These are connections between operations. Inferring that either development supplies the other one's arithmetic hypotheses would require comparison theorems.

## What is checked here?

Explorations 5 through 8 contribute 27, 36, 43 and 32 named Lean theorems respectively in twenty standard-library modules. They build in **this repository's Lean 4.24.0 project**. They are independent of the submitted Mathlib project.

| Local Lean file | Scope |
| --- | --- |
| [NearSpan.lean](../../lean/NearSpan.lean) | Integer separation after clearing denominators, including equality at the threshold |
| [ChargeMoments.lean](../../lean/ChargeMoments.lean) | Fourth moments on arbitrary finite lists of signed integer coefficients |
| [ProfileRank.lean](../../lean/ProfileRank.lean) | Finite scalar rank identities and the loss below the joint threshold |
| [BarRanks.lean](../../lean/BarRanks.lean) | Counting inversion and capacity for arbitrary lists of bars |
| [CycleReturn.lean](../../lean/CycleReturn.lean) | Unsigned trace inversion and a signed collision at every power |
| [SumTransport.lean](../../lean/SumTransport.lean) | Assemble coordinate bijections and a simultaneous intertwiner from a given splitting and constituent matches |
| [RankGaps.lean](../../lean/RankGaps.lean) | Necessary and sufficient tests for dominated block profiles, including undetected rivals |
| [ProbeSchedule.lean](../../lean/ProbeSchedule.lean) | Adjacent intervals, executable scan and minimum cardinality for sorted positive lengths |
| [SegmentCuts.lean](../../lean/SegmentCuts.lean) | Count inversion, the rectangle identity and the strict window of a weighted move |
| [LinkedTests.lean](../../lean/LinkedTests.lean) | Optimal interval tests given the two first-step properties proved on paper in Chapter 10 |
| [UnitWindows.lean](../../lean/UnitWindows.lean) | Reversible congruences for integer recurrences and equality from accurate blocks |
| [BlockFaults.lean](../../lean/BlockFaults.lean) | Failure counts, the erasure threshold, a periodic witness and the two-candidate bound |
| [IncidenceProbes.lean](../../lean/IncidenceProbes.lean) | Double counting and rigidity of equal-mass designs with specified pair incidences |
| [TransferLoss.lean](../../lean/TransferLoss.lean) | Two nested counts of exceptions, a shell contradiction and a defect estimate |
| [NewtonTraces.lean](../../lean/NewtonTraces.lean) | Newton identities and recovery through any fixed degree for integer roots |
| [CrossingBudget.lean](../../lean/CrossingBudget.lean) | Conditional pair, grid and model bounds after clearing denominators |
| [PeriodCover.lean](../../lean/PeriodCover.lean) | Weighted incidence proof with marginal inputs and a signed two-period estimate |
| [LastIncrement.lean](../../lean/LastIncrement.lean) | A jump in a deletion chain and the incompatible flatness estimate |
| [SelectorCuts.lean](../../lean/SelectorCuts.lean) | Independence of spliced differences for integer functions with exceptional sets |
| [BallPatterns.lean](../../lean/BallPatterns.lean) | Exact Hamming savings and the error bound given a list of covering predictions |

Run from the root of this repository with Lean and Python 3.10 or later.

```sh
lake build
python preprints/gln/checks.py
python preprints/gln/monodromy.py
python preprints/gln/companions.py
python preprints/gln/rigidity.py
```

[checks.py](checks.py) uses rational row reduction, explicit sign enumeration, determinants and matrix powers. Its 26,122 cases include 3,876 interval multisets on five cells, 729 triples of subspaces over the rationals, 4,282 signed permutations and a rank-two example with noncommuting steps. The general vector-space proofs in Chapter 4 are written proofs. The finite checks exercise the formulas on both sides of the construction.

[monodromy.py](monodromy.py) compares the proposed rules with explicit rivals on 566,339 reference-and-sample combinations. It also checks 7,800 powers of the filtered matrices of Chapter 9. The labelled grids include 1,571 unordered pairs with identical support and scalar ranks but incomparable cuts. Those pairs explain why the order assumption matters.

| Enumeration | References | Strict ordered comparisons | Samples checked across references |
| --- | ---: | ---: | ---: |
| Partitions in dimensions 0 through 12 | 272 | 5,492 | 497,043 |
| Five positions on one line, up to four segments | 3,876 | 6,153 | 62,016 |
| Three positions on each of two lines of degrees 1 and 2, up to four segments | 1,820 | 983 | 7,280 |

[companions.py](companions.py) checks the following finite models against independently computed states, counts or products. The projective sampling optimum and the error-tolerance results are consequences developed in these notes. The analytic and arithmetic inputs in the source remain separate.

| Experiment | Cases |
| --- | ---: |
| Reversible recurrence and initial state, orders 1–4 modulo 2, 3 and 4 | 40,042 |
| Erasure and corruption boundary witnesses | 144 |
| Nonzero matrices over six small field and dimension choices | 86,447 |
| Integer allocations on projective directions | 2,223 |
| Compensated register shifts | 1,989,898 |
| Integer root multisets for Newton recovery | 3,432 |

[rigidity.py](rigidity.py) tests the finite arguments in Chapters 16–20. The analytic compactness, arithmetic inputs and the general approximation theorems are outside the local Lean build. The finite checks include the following.

| Experiment | Cases |
| --- | ---: |
| Scale and approximation bounds | 2,703 |
| Coordinate covers and binary subspaces through dimension four | 282,960 |
| Signed period examples | 65,536 |
| Deletion chains meeting the growth condition | 87,933 |
| Complete binary selection families on one to five sites | 363 |
| Affine parameter tests at three primes | 9,216 |
| Prediction lists and thresholds | 1,008 |
| Balanced choices with one to four target balls per site | 10,000 |

## Source audit and verification boundary

For a separate analysis of the statements see [Martin Raum's reading of the challenge](https://hexagonmath.org/pdf/2612.12112v1), especially §4.4 on inertia. The finite sampling results here are deductions from the indicated hypotheses. They do not certify the submitted Langlands results.

All source links use [commit 9924a353](https://github.com/constantterm/gln/commit/9924a353b78b2920c20fdf585ae0e302d6206451). Its only change from [2e2c0bfd](https://github.com/constantterm/gln/commit/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474) is the README. The [comparator configuration](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/comparator.json) requests 3,858 names, including 29 directly in `Results`. The [challenge](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37621-L37638) gives target statements with placeholders. The [solution root](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/All.lean#L1-L6) imports the implementations.

With a local Git clone containing the pinned commit and parent, run the optional read-only [source audit](audit.py). A bare clone also works.

```sh
python preprints/gln/audit.py /path/to/gln
```

The script compares the 29 declaration headers after whitespace normalization, checks the [index](Index.md) against both trees of declarations and validates cited files and line ranges. All 29 headers matched at this snapshot. Text comparisons cannot resolve notation or check the semantics of the definitions. The audit never evaluates code from that clone.

[Andrew V. Sutherland's verification report](https://math.mit.edu/~drew/gln/) concerns the upstream Lean 4.34.1 library. Its 31 December 2026 update records six checks passing, including comparator after a change to memory allocation settings. Two checks produced no verdict because of the export size. Sutherland distinguishes checking the challenge from deciding whether the formal statements capture the intended mathematics. We have not replayed that library or audited all its definitions.
