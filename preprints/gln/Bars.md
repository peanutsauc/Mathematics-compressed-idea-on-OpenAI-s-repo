# 4. Recovering a barcode and its smallest ambient space

[Guide](README.md) · [Previous — Shtukas](Shtukas.md) · [BarRanks.lean](../../lean/BarRanks.lean) · [Interactive laboratory](bands.html) · [Exact tests](checks.py) · [Next — Covers](Covers.md)

Two adjacent time intervals each carry a one-dimensional space. Can one coordinate realize the data? If the same line persists, yes. If the first dies just as another is born, the answer is no. No time carries two lines, yet the transition requires room for two.

This chapter proves a finite reconstruction and realization theorem starting from the release's [IsBars and IsBarcode](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Shtukas/Defs.lean#L197-L217). The statements and proofs below are our derivations. No priority is claimed. They concern the order-one band definition and are independent of the arithmetic existence theorem in [Chapter 3](Shtukas.md).

## 4.1 Extract the finite problem

Over a characteristic-zero field $`K`$ take the dual space $`E=(K^n)^*`$. A [jet filtration](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Shtukas/Defs.lean#L12-L51) has $`W_0=E`$, decreases, and eventually vanishes. At order one, $`W_2=0`$ and only $`W_1`$ varies. The zero filtration has $`W_1=0`$.

A [band function](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Shtukas/Defs.lean#L104-L112) is constant according to which of finitely many positive cuts are strictly below the argument. It vanishes outside the extreme cuts. Its [legs](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Shtukas/Defs.lean#L139-L148) are the cuts where the value differs from the one just to the right. Delete redundant cuts. For nonzero data write the legs as $`x_0<\cdots<x_m`$ and put
```math
V_i=W_1(T(\mu))\quad (x_{i-1}<\mu\le x_i),\quad
1\le i\le m,\qquad V_0=V_{m+1}=0.
```
All formulas use actual legs or an explicitly chosen refinement. For zero data take the empty multiset.

The definition asks for forms $`\alpha_l`$ on bars $`(b_l,a_l]`$ whose endpoints are legs. For **every** $`\mu\le\nu`$, the forms active throughout $`[\mu,\nu]`$ must be a basis of the intersection of $`W_1`$ over that interval. A bar active on cells $`i,\dots,j`$ has endpoints $`(x_{i-1},x_j]`$. The left endpoint is excluded. In cell indices we write the inclusive interval $`[i,j]`$.

A useful distinction from an ordinary sequence of vector spaces with linear transition maps is that all spaces already sit inside one $`E`$. A vector survives when it belongs to **every** space along the way. The intersection of the two endpoints alone need not suffice.

## 4.2 Reconstruction theorem

For $`1\le i\le j\le m`$ define
```math
U_{ij}=\bigcap_{k=i}^j V_k,\qquad r_{ij}=\dim U_{ij},
\qquad U_{0,j}=U_{i,m+1}=0 .
```
Use zero ranks at those boundaries.

**Theorem 1.** Every order-one band function admits a barcode in the stated sense. Its endpoint multiset is unique. The number of copies of $`[i,j]`$ equals
```math
b_{ij}=r_{ij}-r_{i-1,j}-r_{i,j+1}+r_{i-1,j+1}.
```

**Necessity.** In a bar basis, $`r_{ij}`$ counts all bars starting at most at $`i`$ and ending at least at $`j`$. Subtract the count for $`i-1`$ to keep exactly those starting at $`i`$. Subtract the same difference for $`j+1`$ to isolate those ending at $`j`$. This also proves uniqueness. [Lean's invert and recover](../../lean/BarRanks.lean) prove the counting argument for arbitrary lists with repetitions.

**Existence.** A difference of nonnegative integers can be negative. The geometry supplies the sign. Both $`U_{i-1,j}`$ and $`U_{i,j+1}`$ lie inside $`U_{ij}`$ and their intersection is exactly $`U_{i-1,j+1}`$. Take a complement
```math
U_{ij}=C_{ij}\oplus (U_{i-1,j}+U_{i,j+1}).
```
By the dimension formula $`\dim C_{ij}=b_{ij}\ge0`$. Choose any basis of each $`C_{ij}`$ and attach $`[i,j]`$ to each of its vectors.

Induct from long intervals to short ones. The displayed decomposition shows $`U_{ij}`$ is spanned by the chosen vectors with starts $`a\le i`$ and ends $`b\ge j`$. Indeed the two larger intervals have already been treated, and together they cover every strict enlargement. When combining the two sets, count the shared **indices** only once. Their total number telescopes to
```math
\sum_{a=1}^i\sum_{b=j}^m b_{ab}=r_{ij}.
```
A spanning family of the correct cardinality is a basis. If a real interval meets cells $`i`$ through $`j`$, its intersection is exactly $`U_{ij}`$, including when an endpoint is a cut. Intervals reaching a zero exterior cell have zero intersection. Every chosen endpoint is a leg by construction. This proves both the span and independence requirements. ∎

**Example.** Let $`V_1=\langle e_1,e_2\rangle`$, $`V_2=\langle e_2,e_3\rangle`$, $`V_3=\langle e_1,e_3\rangle`$. The upper triangle of ranks is
```math
\begin{pmatrix}
2&1&0\\ &2&1\\ &&2
\end{pmatrix}.
```
There is one copy each of $`[1,1],[1,2],[2,3],[3,3]`$. Although $`e_1`$ belongs to both endpoint spaces, it cannot yield $`[1,3]`$ because it disappears in cell 2. One can use the same vector for the two separated singleton bars. The definition demands independence of simultaneously surviving vectors.

## 4.3 How many coordinates are really necessary?

Now forget the original space and keep just a finite multiset of intervals, allowing repetitions. Let $`A_i`$ be the set of bar **indices** active in cell $`i`$, with $`A_0=A_{m+1}=\varnothing`$. For each cut compute
```math
w_i=|A_i\cup A_{i+1}|=r_{ii}+r_{i+1,i+1}-r_{i,i+1},\qquad
W=\max_{0\le i\le m}w_i.
```
Boundary terms involving an exterior cell are zero. Here $`r`$ can be calculated by counting the bars before constructing any vector spaces.

**Theorem 2.** The least ambient dimension supporting such a band function is $`W`$. This also gives an existence test for prescribed dimension $`n`$, namely $`n\ge W`$.

**Lower bound.** In any realization, the span of $`V_i`$ and $`V_{i+1}`$ has dimension $`w_i`$ by the dimension formula and the defining interval property. This uses adjacency. The same equation for nonconsecutive cells could overcount.

**Upper bound.** Keep $`W`$ coordinate forms. At the cut after cell $`i`$ keep every continuing bar on its current coordinate. Assign all newborn bars distinct coordinates unused by **any** bar active in cell $`i`$, including those just ending. There are enough since
```math
|A_{i+1}\setminus A_i|=w_i-|A_i|\le W-|A_i|.
```
A form freed at this cut can be used again at the next cut. Define each $`V_i`$ to be the coordinate span of the forms assigned to $`A_i`$.

To check a long interval, take a coordinate present in every cell along it. Across one cut that coordinate cannot have changed owners, by the exclusion rule. Induct along the cells to obtain a single owner spanning the entire interval. Coordinate subspaces intersect by intersecting their coordinate sets. This proves exactly the required basis assertion. A birth or death changes the coordinate set at its cut, so all endpoints are genuine legs. Empty cuts can be removed. ∎

**Corollary (numerical recognition).** A triangular table of nonnegative integers on a given grid occurs as the interval-intersection dimensions of an order-one band in dimension $`n`$ if and only if every $`b_{ij}`$ is nonnegative and $`W\le n`$. Redundant cuts are allowed. Necessity follows above. For sufficiency form $`b_{ij}`$ bars of each type, telescope to recover the original ranks, then run the construction. If a grid must consist of genuine legs, also require a birth or death at every cut.

This translates a question about simultaneous subspaces into a finite system of integer inequalities. [BarRanks.lean](../../lean/BarRanks.lean) proves the inversion identity, adjacent union count, capacity equivalence and the two-cell separation. The vector-space existence arguments are the written proofs above.

## 4.4 Which data survive local measurements?

For two successive filtrations $`A,B`$ the [source's relative position](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Shtukas/Defs.lean#L60-L67) takes mixed differences of $`d_{ij}=\dim(W_i(A)\cap W_j(B))`$ and records $`j-i`$ with those multiplicities. This second mixed difference uses **filtration indices**, whereas Theorem 1 used **cell endpoints**. At order one put $`u=\dim V_i`$, $`v=\dim V_{i+1}`$ and $`p=\dim(V_i\cap V_{i+1})`$.

| Value in the type | Multiplicity | Interpretation |
| --- | --- | --- |
| $`-1`$ | $`u-p`$ | Deaths |
| $`+1`$ | $`v-p`$ | Births |
| $`0`$ | $`n-u-v+2p`$ | Continuing and unused directions |

The sign follows from the source's $`j-i`$. At a genuine leg at least one nonzero entry occurs. The net degree $`v-u`$ can vanish in a complete exchange.

**Local types do not determine the bars.** Compare
```math
\mathcal A=\{[1,2],[2,3]\},\qquad
\mathcal B=\{[1,3],[2,2]\}.
```
Both have cell dimensions $`(1,2,1)`$ and successive intersections $`(1,1)`$. Both fit in dimension two. Consequently the types at every cut agree. Their long intersection ranks are 0 and 1. For $`\mathcal A`$ take lines $`Ke_1`$ and $`Ke_2`$ around the middle plane. For $`\mathcal B`$ take $`Ke_1`$ on both sides.

Even the entire barcode need not classify configurations up to one change of basis. The sequences of lines $`(Ke_1,Ke_2,Ke_1)`$ and $`(Ke_1,Ke_2,Ke_3)`$ inside dimension three have three singleton bars each. Equality of the outer two lines is invariant under every common change of basis.

## 4.5 From bands to a small dilation

In [ShtukaCondition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Shtukas/Defs.lean#L221-L230), the comparison is between $`T(\mu/t)`$ and $`T(\mu)`$, with $`t>1`$ in a dense multiplicative subgroup. Here is a direct consequence for finite bands. List the genuine legs increasingly as $`a_1,\ldots,a_q`$. Choose $`\epsilon>0`$ so that $`1+\epsilon`$ is smaller than every adjacent ratio $`a_{j+1}/a_j`$. With fewer than two legs any positive choice works.

For $`1<t<1+\epsilon`$, the intervals $`(a_j,ta_j]`$ are disjoint. Outside these windows no cut lies in $`[\mu/t,\mu)`$, so the filtration is unchanged. Inside one window the two values are precisely the value at $`a_j`$ and the value just to its right. In particular $`\mu=ta_j`$ still sees the old value at $`\mu/t`$. The previous table gives the type, which is nonzero at every genuine leg. Compact support and left constancy follow from the finite cuts. Thus an order-one band with its actual leg types satisfies those modification clauses for **every** dense subgroup. The small-dilation argument itself worked for every such real $`t`$.

**Exercise.** With the [source's rank and weight integrals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/Shtukas/Defs.lean#L139-L148), compute the contribution from a bar $`(b,a]`$ and decide whether those two numbers distinguish the two multisets above on a common grid.

**Solution.** The sum of positive jet dimensions is the number of live bars at order one. Integrate one indicator against $`d\mu/\mu`$ and $`d\mu`$ to obtain $`\log(a/b)`$ and $`a-b`$. Add over bars. Both examples give the same two totals because they have the same cell dimensions. In fact no integral of the pointwise dimension alone distinguishes them.

[Next — Frobenius cycles and covers](Covers.md)
