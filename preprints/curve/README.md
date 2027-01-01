# The arithmetic tensor curve and the anonymous GLₙ proofs

**Explorations 9–10 · 31 December 2026 and 1 January 2027** · [Repository](../../README.md) · [Earlier GLₙ course](../gln/README.md) · [Arithmetic tensor geometry](../atg/README.md)

A trace at one prime forgets the characteristic polynomial. Even all good Frobenius polynomials can forget a Kummer extension. Even the motion of three zeros can forget how much of a point's height lies on the stationary branch. What extra measurement repairs each loss?

This seminar follows that question across OpenAI's arithmetic tensor curve and the anonymous Lean repository. It is a selective proof reconstruction with finite exercises. It does not certify either upstream project or give an independent proof of strong BSD.

## Three sources to keep separate

| Source | How to use it |
|---|---|
| [OpenAI, Family 389, guide and paper directory](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide) | The December 30 edition has a 36-page guide, 29 numbered papers and 10 companions. Its authors describe a common geometric construction. Start with the guide, then open the indicated lemmas. |
| [constantterm/gln at 9924a353b](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) | Read the Lean types, including the data quantified before each implication. The repository credits an anonymous author. We leave personal attribution open. |
| [The proofs in constantterm/gln, version 0.7.2](https://hexagonmath.org/pdf/2701.00220v1#page=1) | A separate expository account of the same anonymous commit, dated December 31. Compare its §§11–12 with Chapter 5 below. The account expressly disclaims a compilation check. |

[OpenAI's history](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/history.md) describes the scope and priority qualification. The [repository introduction](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185) explains the different verification stages. An overlap in named conclusions does not establish a translation from the anonymous code.

## The curve and the anonymous proofs

Each chapter includes a calculation to reproduce and an inference that would fail without an extra hypothesis.

| Chapter | Question to answer without looking | Companion |
|---|---|---|
| [1 · From a tensor price to a curve](Geometry.md) | Why does an orbit length fail to specify a local factor? | [Price and curve in the guide](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/guide/guide.tex#L215-L251) |
| [2 · One polynomial and many traces](Hecke.md) | Where is the full Hecke equation used a second time? | [HeckeRows.lean](../../lean/HeckeRows.lean) |
| [3 · Sparse matrix tests](Sparse.md) | Exactly which multiplicities survive a directed graph of insertions? | [ClosedLayers.lean](../../lean/ClosedLayers.lean) |
| [4 · Local and global reciprocity](Reciprocity.md) | How can a pole count a length locally and prove existence globally? | [PoleBlocks.lean](../../lean/PoleBlocks.lean) |
| [5 · A quantitative sign argument](Sign.md) | How can a fourth-order error leave a cubic cross term detectable? | [CrossGap.lean](../../lean/CrossGap.lean) |
| [6 · A point inside a multiple zero](Heights.md) | Why do four probes recover an axis while one exact share can distinguish rational point lines? | [SpectralWeights.lean](../../lean/SpectralWeights.lean) · [BranchCode.lean](../../lean/BranchCode.lean) |
| [7 · Strong BSD and arithmetic volumes](Volume.md) | Which equality is imported into XV, Theorem 4.1? | [VolumeUnits.lean](../../lean/VolumeUnits.lean) |

The sparse matrix classification, four-measurement exercise and degree-six precision bound are deductions in simplified models worked out here. These deductions are course exercises. The model hypotheses matter. A prime is not an isolated matrix unit, and an arbitrary vector in height coordinates need not be a rational point.

## The leading coefficient

**Exploration 10 · Chapters 8–12.** Paper XV uses a numerical result from the December 25 number-field paper. Follow its two deductions across the papers on synthetic arithmetic cohomology. All source links in these chapters are pinned to the same OpenAI revision as the first seven chapters. The names S2, S3 and S4 follow the titles on the manuscripts.

| Chapter | Question to answer without looking | Companion |
|---|---|---|
| [8 · How the Euler product reaches the center](Ray.md) | How do the prime windows fix the phase of a unit known through its modulus? | [The closing argument](Ray.md#85-recover-the-unit-from-a-potential) |
| [9 · Prime sums and two energies](Trace.md) | Why give every digit to a single Taylor coefficient? | [TraceBudget.lean](../../lean/TraceBudget.lean) |
| [10 · The arithmetic inverse](Descent.md) | What can remain in an arithmetic cone if every local realization is invertible? | [ColumnOrder.lean](../../lean/ColumnOrder.lean) · [GraphLift.lean](../../lean/GraphLift.lean) |
| [11 · The cost of a missing direction](Alphabet.md) | Which estimate works before descent, and what can be counted after it? | [CubeFibers.lean](../../lean/CubeFibers.lean) · [Projection lab](projection.html) |
| [12 · Marked periods and the circle](Marked.md) | Where do the two powers of two go, and how does the zeta residue remove the torus? | [MarkedPeriods.lean](../../lean/MarkedPeriods.lean) |

**Read with a pencil.** Begin with §8.5 and leave the harmonic value and the positive branch blank. Supply the positive branch from §§8.2–4 and Chapter 9. For the harmonic value, follow Chapters 10–11 through the geometric discrepancy or use the abelian part of descent and Chapter 12 through the circle. Return to §8.5, then attempt §12.7. The two deductions share inputs. Neither removes the need for finiteness, the comparison theorems or the smooth trace bound.

[Download projection.html](https://raw.githubusercontent.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/main/preprints/curve/projection.html) and open it locally. Change the projection and the size of the square, then select an output to trace its fiber. The rectangular count, full histogram and inverse problem in §§11.5–6 are exercises developed here.

## Reading atlas

[Download atlas.html](https://raw.githubusercontent.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/main/preprints/curve/atlas.html) and open it locally. [View its source](atlas.html). The search, seven reading routes and rotating-axis experiment run offline. Paper links require a connection.

The directory totals **19,125 paper pages**. The atlas indexes all **265** guide references, including 39 title links and 226 in-text references, with 261 distinct paper and destination pairs. Search `XV Theorem 4.1` to find the volume comparison or `VII` for an exact paper number. The page numbers are those supplied by the guide, checked against the directory's page ranges. PDF readers handle page fragments differently. Each result also links to the relevant guide source line. We have not independently inspected every PDF destination or read every page.

For a first pass on **GLₙ**, read Chapters 1, 2, 4 and 5. Return to Chapter 3 with the matrix lemma in VII open. For **strong BSD**, start at Chapter 7 and reconstruct its hypotheses backwards through Chapter 6. In particular distinguish the order formula, finiteness, calibration of a point, integral lattices and the numerical leading coefficient.

## Reproducible checks

From the repository root, with the pinned Lean toolchain and a modern Node.js installation, run

```sh
lake build
node preprints/curve/checks.js
node preprints/curve/projection-check.js
```

The twelve Lean modules in this seminar import Std and check finite statements. Their scopes are identified at the point of use. The build does not import or compile the upstream Lean project.

[projection-check.js](projection-check.js) compares the closed formulas against independent enumeration of **12,660** boxes containing **334,380** words and all **832** settings of the lab. It checks **1,875** marked determinants plus the strict allocation boundaries, visibility example and adjugate obstruction.

[checks.js](checks.js) constructs the tensor-word maps directly and performs exact elimination with integers. It tests every loopless directed graph on one to three labeled vertices at lengths zero through five. Across **69 graphs** it compares **3,674** graph and weight cases and tests **854** explicit nonzero witnesses. For the height exercise it checks **577** unoriented primitive integer directions in the box of radius five, finds a collision for three probes and checks injectivity for four on this sample. In the opposite direction, the degree-six example produces 577 different exact shares for these points from one fixed axis. The script checks the recovered coefficients and the precision bound by integer arithmetic. The general proofs are in Chapters 3 and 6.

To check the index against the original guide files, run the following with a Git checkout or bare clone containing the pinned OpenAI commit.

```sh
node preprints/curve/audit.js /path/to/openai-math
```

The audit reads two Git blobs and the embedded JSON, without executing upstream code. It verifies the titles, lengths, guide line numbers, labels, page hints, route coverage and destination counts. It does not check the mathematics behind a citation.

## Examination on Chapters 1–7

The [second examination and answer key](Marked.md#127-reconstruct-the-proof-with-the-book-closed) cover Chapters 8–12.

1. Remove the determinant condition at the one distinguished place. Explain which real exponent argument now has only a one-sided conclusion.
2. Exhibit a family of pair tests that reads every multiplicity if the types are labeled. Explain why an unlabeled Gram matrix leaves a permutation ambiguity.
3. In the sign argument replace the fourth power by the third. Produce a scalar counterexample before trying to improve a geometric estimate.
4. Starting with a known central order, list the data needed to compute the regulator on an integral basis. Identify a change of lattice invisible to the real span.
5. Propose a comparison for one partial volume in XV. Trace every input to ensure the numerical BSD equality has not been assumed along the way.

For the first four, solutions and failure examples occur in the corresponding chapters. The last is a research problem for this approach. A candidate must account for the normalizations on both sides before the equivalence in Theorem 4.1 becomes useful.
