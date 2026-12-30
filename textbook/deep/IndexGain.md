# 60. One lattice for many interpolation conditions

## 60.1 What must be uniform?

Fix a Galois field $`K/\mathbb Q`$ of degree $`n_K`$ with group $`\Sigma`$. At a rational prime $`p`$ put
```math
R_p=\frac{\operatorname{ord}_p(\operatorname{disc}K)\log p}{n_K},
 \qquad R_K=\sum_pR_p .
```
For this part write $`\rho=\log(b/a)`$, $`\mu=t\rho`$ and $`\nu=t(1/a-1/b)`$. Use a mesh slot $`S`$ with $`a,t,\rho`$ of positive finite standard part, order $`k=nt`$ and width initially $`\mu`$. Here $`S`$ denotes a slot. Write $`W=e_9`$ for the scale previously denoted by $`S`$. Lengths of local bars and degrees use $`W`$. Generic lengths use $`T=e_{17}`$. Keep track of which units are in force, especially before and after division by $`f`$.

The canonical lattice $`\mathcal L`$ and the lattice $`\mathcal B`$ obtained by full separation obey the conductor comparison
```math
\mathcal B_{d_p}\subseteq\mathcal L\subseteq\mathcal B,
 \qquad d_p=2tR_p/a
```
at each place above $`p`$. Here a subscript indicates a translated lattice in the tower. This is an arithmetic input. The [absolute degree bound](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41555-L41631) from Chapters 54–56 uses an absolute station constant $`C_0`$. It gives
```math
0\le\deg_{\mathcal L}S[\mu]\le C t\nu\log(2/\rho)
```
with $`C`$ independent of $`K`$. Both labels have width slope $`\nu`$ since the lattice index is width independent. A permitted coordinate sublist occupies its fraction of the bound and slope by splitting and permutation. In later sums a bound on each block without the fraction would multiply the estimate by the number of blocks.

## 60.2 The interpolation problem

The coordinates are $`\{0,\ldots,J-1\}\times\Lambda`$, where $`J\ge k`$ and $`J/k`$ is bounded. Matrices act on the first index and leave the second alone. Choose a unit $`\theta`$ with every conjugate of absolute value at most $`e`$. For a standard integer $`r\ge0`$ set
```math
\mathbf G_\sigma(i,j)=(\sigma^{-1}\theta)^i\binom ij,\qquad
 0\le i<(r+1)J,\quad 0\le j<J .
```
Write $`G_0,\ldots,G_r`$ for successive blocks of $`J`$ rows. The first is a lower triangular matrix with unit diagonal entries in the sense of invertible scalars. Its inverse first divides by the row factors and then applies inverse Pascal. The row norm is at most $`(2e)^i`$ by the binomial theorem, so the normalized log cost of $`G_0`$ is at most $`2J/n`$. The inverse has finite cost for this fixed field by integrality and the finite bounds on the inverse conjugates. We will charge only the forward cost. Charging a separate width increase for every extra output would introduce an unwanted dependence on $`r`$.

For nondecreasing internal integers $`0\le l_j\le k`$ form the suffix cut $`M(l)`$ by killing restriction to order $`l_j`$ in coordinate $`j`$. Group constant thresholds into blocks. Initially there are standard finitely many blocks and all positive thicknesses $`l_j/n`$ belong to the mesh. The local argument temporarily permits a $`W`$-moderate number of values and all intermediate integer orders. Restriction is onto and the slot length is linear in thickness, so
```math
|M(l)|=\frac{\mu}{J}\sum_{j<J}(1-l_j/k).
```
At zero threshold take the whole coordinate, at full threshold take zero. For $`k=4,J=5,l=(0,0,1,2,3)`$ the retained orders are $`4,4,3,2,1`$, giving fraction $`14/20`$. These thresholds will also illustrate the row calculation.

## 60.3 The graph and its index

Use the first output as coordinate and write
```math
\Pi=G_0M,\qquad E_i=G_iG_0^{-1},\qquad
 \mathcal L'=\bigcap_{i=0}^r E_i^{-1}(\mathcal L)\quad\text{in }\mathcal B .
```
At unramified places keep $`\mathcal L`$. The inverse-image notation does not require invertibility of $`E_i`$. Since $`E_0=1`$ and the maps preserve $`\mathcal B_{d_p}`$, we have $`\mathcal B_{d_p}\subseteq\mathcal L'\subseteq\mathcal L`$. For $`r=1`$ the output is the graph $`(y,E_1y)`$. Being canonical in both coordinates is equivalent to $`y\in\mathcal L'`$. For arbitrary $`r`$ it is still a graph over a single input.

For a cut $`U`$ in a sum of copies let $`g(U)`$ be the length of the image of its **separated reduction** modulo the direct sum of canonical lattices, on a window longer than $`d_p`$. The entire gap lies in the window. This measures the index gained on enlarging the canonical lattice to full separation. For $`U\subseteq V`$ the induced quotient gain obeys
```math
0\le g(V)-g(U)\le d_p|V/U|
```
by the two lattice inclusions. In particular an interval of zero local length contributes nothing. Define
```math
\Phi(M)=g(\mathbf G M)-g(M).
```
Specialization in full separation gives the graph and its inverse projection. Thus the first gain is exactly that for $`\Pi`$ on enlarging $`\mathcal L'`$ to $`\mathcal B`$. The second is the gain on the input. Keeping the difference permits cancellation of common conditions.

## 60.4 Two inequalities suggested by the rows

Suppose $`0\le\alpha\le1`$ and
```math
l_h-l_j\le h-j+\alpha k\quad(j\le h<J),\qquad
 j+k-l_j\le J+\alpha k\quad(r>0).
```
Call the first the ramp condition and the second the edge condition. Imagine an integral row operation that makes each step below the diagonal contribute one further order. The ramp says that any surviving term will nearly reach the required order in its own output row. The edge says that it will nearly vanish in every extra block. This reverse engineering predicts the linear dependence on $`\alpha`$.

The [simultaneous index theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41632-L41752) calls for a bound on the loss of degree of the first output with every condition imposed. We first aim for $`\Phi(M(l))\le d_p\mu\alpha`$ at standard part in normalized interval units. Three problems intervene. We must find the row operation, compare a quantity on the interval when that operation need not preserve the interval, and prevent normalization from replacing $`\alpha`$ by $`\alpha/f`$. They are addressed separately in Chapters 61–64.
