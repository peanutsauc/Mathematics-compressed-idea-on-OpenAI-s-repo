# 50. Which choices have to be simultaneous?

## 50.1 A failure in two dimensions

Return to the first input of Section 43.1. We need one piece of an arithmetic construction on which the Gaussian measurements work and **all** prescribed degree costs are small. Before reading any category theory, solve the following game. A row chooses an experiment. A column specifies which expense to measure. Consider the matrix
```math
U=\begin{pmatrix}0&12\\6&0\end{pmatrix}.
```
Every column admits a zero-cost row. Neither row keeps both costs below five. A distribution putting mass $`x`$ on row one has costs $`6(1-x)`$ and $`12x`$. The minimum worst cost is four at $`x=1/3`$. There is also a certificate of optimality. Put probabilities $`2/3,1/3`$ on the columns. Every row then costs four on average.

Now suppose the two experiments are performed on intervals retaining respectively $`1/100`$ and $`1/2`$ of the original mass. If we put the proposed weights $`1/3,2/3`$ on the original spaces, the first row occupies only $`1/101`$ of the retained mass. The first cost becomes $`600/101`$, larger than five. Even a perfect solution of the game gives the wrong bound if we randomize in the wrong units. In Chapter 56 we will construct a single interval with exactly the desired proportions, keeping the intersection lengths of the flags as well.

## 50.2 The result we intend to derive

Keep the fixed field and precision of Section 43.2. At each internal mesh slot $`j`$ write $`a_j,b_j,t_j`$ for its frequencies and thickness and put
```math
\lambda_j=\log(b_j/a_j),\quad \mu_j=t_j\lambda_j,\quad
 \nu_j=t_j(1/a_j-1/b_j),\quad
 H_j=C_0 t_j\nu_j\log(2/\lambda_j)+\mu_j\nu_j .
```
Here $`C_0\ge1`$ is the absolute station constant in the arithmetic input. The desired normalized bound on critical degree is a universal multiple of $`H_j`$. This is a bound per unit of **retained** length. The selected interval may be extraordinarily small.

**Conditional construction theorem.** Under the upstream hypotheses detailed below, there is one interval of a weighted product carrying the required ray certificate, with its prescribed lane actions, whose critical degree at every mesh slot is at most $`26000H_j`$. The same construction gives the real diagrams of Chapter 43. For prescribed suffixes and binomial outputs it satisfies the bound
```math
0\le D_S(\mu)-\deg_{\mathcal L'}\Pi
 \le C\big(\log(2/\rho)+J/k+\alpha R_K\big)t\nu
```
in standard part, with an absolute constant and the hypotheses of Sections 43.4 and 60.2. Chapters 51–59 establish the selection and passage to real parameters. Chapters 60–66 prove the local comparison and conclude. Chapter 67 gives an independent finite test of the mechanism.

This is a backward step in the book. The first reading of Chapters 43–48 may use the stated inputs. A second reading should replace the simultaneous interval, transport, real parameter and ramified index conclusions by the arguments here. The upstream basis of this implication is still substantial.

## 50.3 The four scales used in the proof

Work in an elementary extension of the set-theoretic structure in the [scale convention](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L6909-L6951). An internally finite set has an internal enumeration of length an internal natural number, possibly exceeding every ordinary integer. A theorem about all ordinary finite arrays transfers to these arrays when the theorem and its quantifiers are expressed internally. An externally specified list of answers does not automatically give such an array.

At a positive infinite scale $`G`$, a number is moderate if bounded in absolute value by $`G^j`$ for some standard positive integer $`j`$. It is negligible if bounded by $`G^{-j}`$ for every such $`j`$. The moderate numbers form a ring and the negligible numbers form a convex ideal. To see the ideal property, if $`|a|\le G^l`$ and $`b`$ is negligible, use $`|b|\le G^{-j-l}`$ for the desired $`j`$. Every moderate number outside the ideal has moderate inverse. The quotient is therefore an ordered field. Equality through $`G`$ means equality there. Standard part, when used later, collapses all ordinary infinitesimals among limited numbers.

Write $`d=d_0`$ and $`e_j=\exp((\log d)^j)`$. We use the high scale $`e_{50}`$ for representatives, $`T=e_{17}`$ for the strict global objects, $`S=e_9`$ for ordinary degrees and local lengths and $`e_5`$ for the tests on the ray certificate. If $`i<j`$, the ratio $`\log(e_j)/\log(e_i)`$ exceeds every standard number. Hence $`1/e_j`$ is negligible at $`e_i`$. The converse fails. For example $`1/T`$ is nonzero through $`T`$, yet zero through $`S`$. All changes of scale below first restrict to objects moderate at the destination. A vanishing error has to be checked again whenever it is divided by a small length.

**Uniformity lemma.** Suppose an internal array of errors is negligible at each internal index, including nonstandard ones. The maximum absolute value is attained at an internal index and is therefore negligible. Multiplying by a moderate count preserves this conclusion. A probability average needs no bound on the count because it is bounded by the maximum. If only standard indices were tested, the array supported at its last infinite index would defeat the argument. This difference will recur in the flag calculation.

## 50.4 The inputs and their outputs

**A. Primitive arithmetic and the two categories.** Use the [representation theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L32973-L33045), [interpolation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L33647-L33667), [saturation and optimization](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L35438-L35608), and the exact category, coding and matched reduction rules in their hypotheses. These supply common data, height presentations, primitive maps, local modules, an absolute station constant and the hypotheses for the two-score optimization. We do not derive their construction from ordinary number fields here.

**B. The geometric input.** Use [vertical flux](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L27765-L27858), the [mixing obstruction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L28512-L28580) and [Gaussian extraction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L29505-L29579) with the same graphs and comparator rules. The latter is a theorem about a large distance violation producing Gaussian flags on a vertical image. Its proof is a remaining dependency. Chapter 51 derives the needed witness bounds from these results.

**C. Families and propagation.** The coding of cuts and local query realizability, the matrix generation and packing rules used by [synchronization](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L39679-L39890), and the local module assumptions of [slicing](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L37283-L37409) are inputs. Chapters 52–58 explain precisely which simultaneous conclusions follow and which operations need the stronger rules. Chapter 59 uses the degree relaxation of Chapter 35. The arithmetic construction precedes the lists of real bands and probes.

**D. Ramification.** Use the common branch quotient description, its length and conductor estimates and the compatibility of integer-order restriction with the filtration. Chapter 61 states the ring calculation separately from the assertion that the arithmetic towers have that form. The argument does not construct a Witt-vector model from scratch.

Read [the mesh proposition](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40163-L40287) and [the target interval theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40808-L40841) with this distinction in mind. Given a candidate proof, underline each occurrence of a maximum, a division by length or a choice made over an entire family. Each needs a different justification.
