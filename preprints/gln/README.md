# From a crossing tensor to prime codes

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

Three comparisons with the [earlier textbook](../../textbook/deep/README.md) are useful for a seminar.

* In [Chapter 26](../../textbook/deep/Vertical.md) disjoint coordinates must survive reconstruction. In the present `World`, disjoint support is recorded using stabilizers of sites. It is the hypothesis under which tensor ranks multiply.
* In [Chapter 55](../../textbook/deep/Minimax.md) a choice must work against many tests. In the present volume lemma the test is a full matrix, and block sums combine tests before minimax is applied.
* In [Chapter 57](../../textbook/deep/FlagLaws.md) mixed differences recover a joint law from simultaneous thresholds. Here a mixed difference of **interval** ranks counts births and deaths with prescribed endpoints. The nonnegativity proof uses a quotient of an intersection by the sum of two larger-interval intersections.

These are connections between operations. Inferring that either development supplies the other one's arithmetic hypotheses would require comparison theorems.

## What is checked here?

The five standard-library modules below contain 27 Lean theorems. They build in **this repository's Lean 4.24.0 project**. They are independent of the submitted Mathlib project.

| Local Lean file | Scope |
| --- | --- |
| [NearSpan.lean](../../lean/NearSpan.lean) | Integer separation after clearing denominators, including equality at the threshold |
| [ChargeMoments.lean](../../lean/ChargeMoments.lean) | Fourth moments on arbitrary finite lists of signed integer coefficients |
| [ProfileRank.lean](../../lean/ProfileRank.lean) | Finite scalar rank identities and the loss below the joint threshold |
| [BarRanks.lean](../../lean/BarRanks.lean) | Counting inversion and capacity for arbitrary lists of bars |
| [CycleReturn.lean](../../lean/CycleReturn.lean) | Unsigned trace inversion and a signed collision at every power |

Run from the root of this repository with Lean and Python 3.10 or later.

```sh
lake build
python preprints/gln/checks.py
```

[checks.py](checks.py) uses rational row reduction, explicit sign enumeration, determinants and matrix powers. Its 26,122 cases include 3,876 interval multisets on five cells, 729 triples of subspaces over the rationals, 4,282 signed permutations and a rank-two example with noncommuting steps. The general vector-space proofs in Chapter 4 are written proofs. The finite checks exercise the formulas on both sides of the construction.

## Source audit and verification boundary

All source links use [commit 9924a353](https://github.com/constantterm/gln/commit/9924a353b78b2920c20fdf585ae0e302d6206451). Its only change from [2e2c0bfd](https://github.com/constantterm/gln/commit/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474) is the README. The [comparator configuration](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/comparator.json) requests 3,858 names, including 29 directly in `Results`. The [challenge](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37621-L37638) gives target statements with placeholders. The [solution root](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/All.lean#L1-L6) imports the implementations.

With a local Git clone containing the pinned commit and parent, run the optional read-only [source audit](audit.py). A bare clone also works.

```sh
python preprints/gln/audit.py /path/to/gln
```

The script compares the 29 declaration headers after whitespace normalization, checks the [index](Index.md) against both trees of declarations and validates cited files and line ranges. All 29 headers matched at this snapshot. Text comparisons cannot resolve notation or check the semantics of the definitions. The audit never evaluates code from that clone.

[Andrew V. Sutherland's verification report](https://math.mit.edu/~drew/gln/) concerns the upstream Lean 4.34.1 library. Its 30 December 2026 update records six checks passing, including comparator after a change to memory allocation settings. Two checks produced no verdict because of the export size. Sutherland distinguishes checking the challenge from deciding whether the formal statements capture the intended mathematics. We have not replayed that library or audited all its definitions.
