# 10. Why an arithmetic inverse determines the leading coefficient

[Contents](README.md) · [Previous · Prime graphs](Trace.md) · [Next · Counting directions](Alphabet.md) · [ColumnOrder.lean](../../lean/ColumnOrder.lean) · [GraphLift.lean](../../lean/GraphLift.lean)

For a moment grant the analytic construction in Chapters 8–9. The first deduction in [NF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L394-L418) reaches a precise intermediate answer

```math
 u(0)=\mathcal B(A/K)\exp([K:\mathbb Q]\delta(\bar A)).
```

An additive, Galois-invariant function on geometric isogeny classes is left. Relative comparisons can eliminate it when multiplicities match. For instance two copies of one geometric factor and one copy each of two conjugate factors give the same sum. That calculation is consistent with giving every member of the orbit weight seven. How does one force weight zero?

## 10.1 The correction is a length

In [S4's central germ](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L969-L1009) the logarithmic singularity is removed, leaving a harmonic function. The value left over after also subtracting $`\log\mathcal B`$ is a degree. The relative argument uses a calibration pair of elliptic curves with ranks differing by one. The [passage to geometric classes](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L1014-L1064) and restriction of scalars reduce the absolute problem to varieties over $`\mathbb Q`$. We unpack the degree argument of [S4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L1777-L1835).

Fix the arithmetic system of that paper. For a semiabelian entry $`G`$ with split torus, choose a rational basis of its Lie algebra of dimension $`d`$. On an admitted set of tensor factors (a *pool* $`P`$), put

```math
 J=J_P(G)=D_P(H_1G)/F_0 D_P(H_1G),\qquad c_v:J_v\longrightarrow W_v^d .
```

The quotient removes the filtration step corresponding to the kernel of passage to Lie coordinates. $`W`$ is the rank-one arithmetic reference object. A subscript $`v`$ denotes realization at a place. Rational sections below are sections of sheaves in the paper's category. In particular one must justify that a local preimage is a rational section. Rank alone cannot do this.

For $`G=A`$ abelian, $`\lambda_v`$ measures the translation between the origin of the Haar line of $`J_v`$ pushed through $`c_v`$ and the origin for $`d`$ reference copies. The degree is the sum of these translations. Compare two statements of S2.

| What is known | What can be summed |
|---|---|
| [Arithmetic exactness](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L3056-L3066) | The local translations sum to zero. |
| [A local quasi-isomorphism](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L3180-L3199) | The sum is the alternating counting length of cohomology of the arithmetic mapping cone. |

Suppose there is an arithmetic injection $`f:W^d\to J`$ realizing every $`c_v^{-1}`$. In cohomological degrees $`-1,0`$ the cone has differential $`f`$, hence only $`H^0=\operatorname{coker}f`$ survives. With S4's orientation $`d_v(f)=\lambda_v`$. Thus $`\delta=\ell(\operatorname{coker}f)`$. A rank-zero object can have positive counting length. The [descent theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14042-L14062) supplies an arithmetic **isomorphism**, natural on the prescribed diagram, with common denominator control in both directions. The correction then vanishes.

We now trace how the proof obtains that extra information. The approximation theorem, lattice entropy calculus and detection results below are inputs from the manuscripts. The elementary manipulations isolate why their particular strength suffices.

## 10.2 Produce several nearly inverse operators

Fix $`p`$, clear a denominator by $`D`$, set $`\nu_v=Dc_v`$ and $`\epsilon_n=\exp(-(\log n)^3)`$. The [simultaneous approximation theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14178-L14208) gives arbitrarily many disjoint auxiliary supports. A trial on one support provides a fixed number $`k`$ of pairs $`(B_j,f_j)`$ with $`B_j:W^d\to J`$ and $`f_j:W\to W`$.

- The image of $`\nu_pB_j-f_j I`$ modulo $`p^n`$ has **absolute** length at most $`\epsilon_n`$. This is the paper's length, which can take nonintegral values.
- At the real place the analogous error on a unit ball has radius at most $`e^{-n}`$ at cost at most $`\epsilon_n`$. The operators grow by at most $`\exp(P_0(\log n))`$ at that cost for a fixed polynomial $`P_0`$.
- For integral local multipliers $`L_j`$, one has $`\sum_j L_jf_j=p^K I`$ with $`K`$ independent of $`n`$ and of the support.

No single $`f_j`$ is required to be invertible. For a scalar illustration, 6 and 10 admit the combination $`2\cdot6-10=2`$. If both kill a quantity modulo $`2^{30}`$, it is divisible by $`2^{29}`$. This explains why a fixed common loss can suffice.

### Where the tensor factors matter

The construction of columns includes [corrections](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L17785-L17795) and a [bounded left combination](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L17893-L17945). At the [last matrix step](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L17978-L18028), choose columns $`(b_j,y_j)`$ on disjoint blocks, put $`Y=(y_1,\ldots,y_d)`$ and $`T=(b_1,\ldots,b_d)`$. Entries from **different columns** of $`Y`$ commute. For $`d=2`$ write

```math
 Y=\begin{pmatrix}a&b\\c&d'\end{pmatrix},\qquad
 Y^\#=\begin{pmatrix}d'&-b\\-c&a\end{pmatrix}.
```

Then $`YY^\#=(ad'-cb)I`$. Indeed the off-diagonal entries are $`-ab+ba`$ and $`cd'-d'c`$. Both vanish. The other diagonal is $`-cb+d'a`$, as required. In higher rank a cofactor uses only the other columns. Move the singled-out factor to its column position and pair terms with opposite signs for each repeated row. This gives

```math
       B=TY^\#,\quad f=\det_{\rm col}Y,\quad
       \nu_vB-fI=(\nu_vT-Y)Y^\#.
```

Every product uses each block once, so left combinations producing $`p^{K'}e_j`$ on each block expand into a left combination of the determinants producing $`p^{dK'}I`$. Only crossing other blocks is needed. This explains both the supported identity and the side on which the adjugate occurs.

**Counterexample.** Let $`a=E_{12}, c=E_{21}, b=0, d'=I`$ as operators on $`\mathbb Z^2`$. The lower left entry of $`Y^\#Y`$ is $`ac-ca`$, sending the first basis vector to itself. Reversing the product fails under the stated hypotheses. Putting the two noncommuting operators in the first row instead breaks the upper right cancellation in $`YY^\#`$. See `rightAdj`, `reverseFails` and `sharedRowFails` in the Lean file. Its operators preserve differences. It proves the rank-two identity for arbitrary index type and evaluates the obstruction on two coordinates.

## 10.3 Make a large family before taking a limit

Let $`\Lambda`$ denote the reference lattice. Take $`0<s<\min(1,\log p)/2`$ and $`j=\lfloor sn/\log p\rfloor`$. After some trials form $`H`$, the quotient of $`\Lambda^d/p^j\Lambda^d`$ by the sum of the old images. A new trial acts on the quotient because its operators and multipliers commute with the old ones. For $`t=\ell(H)`$,

```math
 t-dK\log p\le\ell(p^KH)\le\sum_i\ell(L_if_iH)\le\sum_i\ell(f_iH).
```

The first inequality uses the bound on $`H/p^K H`$. The middle one uses the supported identity. Consequently one new image removes at least $`(t-dK\log p)_+/k`$. If $`E_j`$ now denotes the excess after trial number $`j`$, then $`kE_{j+1}\le(k-1)E_j`$. The integer counterpart `decay` iterates this calculation. Starting at length $`O(n)`$, after $`\lceil2k\log(n+2)\rceil`$ trials the excess is $`O(n/(n+2)^2)`$.

In the [filling argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14677-L14750) independent inputs of radius at most $`p^j`$ cover the reduction by a lattice rounding theorem. Form

```math
              (x,y)=\left(\sum_i B_i u_i,\ \sum_i f_i u_i\right).
```

The second components alone carry entropy $`dsn-O(1)`$. The congruence and real bounds impose total cost $`O(\epsilon_n\log(n+2))`$. The surviving pairs have radii $`\exp(sn+o(n))`$, discrepancy at infinity $`O(\log(n+2)e^{sn-n})`$, and $`\nu_p x\equiv y\bmod p^n`$. Entropy here is S4's size functional on bounded sets. The comparison with counts of ordinary lattice points serves as intuition only.

## 10.4 Improve those same pairs

Suppose the congruence holds to $`m\ge n`$. Take a fresh trial at precision $`3m`$. Impose its errors on $`y`$ and the growth bounds on $`By,fx`$. For each member form $`z=fx-By`$. Disjointness permits the commutations in

```math
 \nu_p z=f(\nu_p x-y)+(fI-\nu_p B)y\equiv0\pmod{p^m}.
```

A fixed denominator $`p^a`$ for the inverse in lattice charts gives $`z\in p^{m-a}\Lambda_J`$. On division, the real radius is at most

```math
 2\exp\big(sn+o(n)+P_0(\log(3m))-(m-a)\log p\big)<1.
```

The estimate is uniform for $`m\ge n`$ large because $`s<\log p`$ and powers of $`\log m`$ are $`o(m)`$. Lattice separation forces $`z=0`$. Substitute this **exact** identity back into the congruence, now at $`3m`$. Every $`f`$ kills the error to this higher precision. Summing after multiplication by the $`L_f`$ gives

```math
 p^K(\nu_p x-y)\equiv0\pmod{p^{3m}}
 \quad\Longrightarrow\quad
 \nu_p x-y\equiv0\pmod{p^{2m}}
```

by torsion-freeness and $`K\le m`$. The results `rigid` and `upgrade` give the integer versions. At successive precisions $`n,2n,4n,\ldots`$ the costs sum to $`o(1)`$. The [nested intersection argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14752-L14787) relies on a separate entropy lemma. Picking unrelated pairs at each precision would give no such intersection.

## 10.5 Compare graphs by magnifying a discrepancy

On integral pairs exact at $`p`$, suppose $`\Delta=\nu_\infty x-y`$ is nonzero. Separation in S4 gives a bounded test set $`S`$ on which forcing $`\|\Delta\|\le\eta`$ costs $`c>0`$. Let $`b`$ bound the discrepancies on $`S`$ and the exact families just obtained. Choose an integer $`M`$ with $`b/(M-1)<\eta`$. Add $`MS,M^2S,\ldots,M^l S`$ successively, where $`l=\lfloor sn/\log M\rfloor`$.

Cancellation of the newest summand against earlier ones requires its unscaled discrepancy to be at most $`b\sum_{j<i}M^{j-i}<\eta`$. The shear inequality therefore adds at least $`c`$ entropy each time. The total is at least $`dsn-o(n)+lc`$. But projection to $`y`$ is injective on the exact graph, and $`M^l\le e^{sn}`$. The projected ball holds at most $`dsn+o(n)`$. Since $`lc/n\to sc/\log M>0`$, this is impossible. This proves [one inclusion of rational graphs after clearing denominators](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14789-L14839).

For the other inclusion one needs **every** rational $`y`$. The second components already have the full leading entropy. [Chapter 11](Alphabet.md) proves how the missing-direction estimate converts that fact into surjectivity.

## 10.6 What is still missing after equality of graphs?

Equal rational inverse graphs specify a candidate map. [S4's integral construction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L15157-L15201) uses denominator control and simultaneous congruences to make it arithmetic.

At almost every prime the charts are already integral in both directions. Clear the exceptional primes simultaneously by $`N`$. For a rational section $`z`$ integral in every chart, choose locally $`a>0`$ with $`az`$ in the lattice. For each $`q^j`$ exactly dividing $`a`$, the reduction of $`az`$ modulo $`q^j`$ vanishes in the chart. The identification of reductions makes it vanish in the lattice as well. The Chinese remainder theorem gives $`az\in a\Lambda`$. Torsion-freeness gives $`z\in\Lambda`$. Apply this to $`Nf_{\mathbb Q}(w)`$ for a reference lattice section $`w`$ and use the real coordinate map to get the required map of integral forms.

To invert it, evaluate against a dual presentation on a disjoint pool. The evaluations give $`u:J_{P'}^*\to W^d`$. The lattice and realization results make its kernel zero and bound the counting length of its cokernel. Hence membership in its rational image costs at most a constant for every radius. Chapter 11 excludes even a partially missing axis. Reflection of isomorphisms gives $`u^{-1}`$.

The [last duality argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L15252-L15312) checks commutation with the presenting idempotent before inserting inverse columns into evaluation. In a basis this recovers the map taking a vector to its pairings with the dual basis. Local identities are detected on the presentations. The lemma `dualInverse` records only the elementary last implication from a left inverse and surjectivity. The paper has to construct the dual tests and prove they are arithmetic.

**Oral exam.** Locate three independent uses of disjointness. Then replace the strict radius bound by a weak one and $`K`$ by $`2m`$. What breaks?

**Solution.** Disjointness permits the cofactor expansion, allows the new trial to act on the old quotient, and lets $`f`$ pass through $`\nu_p`$ when raising precision. At radius one the integer $`p^{m-a}`$ survives after division as 1. Even if exactness were obtained, loss $`2m`$ at precision $`3m`$ would merely return the old precision $`m`$.
