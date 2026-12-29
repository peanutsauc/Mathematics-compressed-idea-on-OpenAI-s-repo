# 39. When the vertical and horizontal constructions agree

## 39.1 Four tests and a density theorem

A basic square supplies two ways to make local measurements. A folded square requires them to agree on a specified family of good cuts. Here are the four requirements of [axioms B](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8297-L8337).

**Closure.** In each arity take a closed sublattice containing both endpoints. Require closure under positive primitive formulas with vertical operators, and under greatest optimizers of histories along good cuts at active places.

**Realization.** Each good $`R`$ is sent to a slot cut $`R_S`$ preserving the lattice and these formulas. Lengths are multiplied by $`\mu`$. Realization splits into branches, each multiplying lengths by $`\mu/n_K`$ and respecting the corresponding operator formulas.

**Power index.** With full separation, at each horizontal place above $`q`$ the cost-$`d`$ power of $`q`$ on each realized branch has index loss $`d(\nu/\mu)`$ times the length of that branch cut.

**Evaluation.** For every good history $`B`$, the kernel on $`B[w]`$ has length $`|B[w-\mu]|`$ and the image lies in $`(H_w)_S`$. From Chapter 38 its image length is $`\int\min(\mu,(w-\tau)_+)`$. A delay exactly at $`w`$ contributes nothing to this image, yet it contributes $`\mu`$ per unit mass to the target cut.

**Density theorem.** It suffices to establish the first three assertions on a family closed under the formulas, including both endpoints, with optimizer closure only at regular thresholds. On histories there require the kernel rule at every width, and image containment in $`(H_s)_S`$ for regular $`s>w`$. Here regular means no atom at that threshold for the relevant history.

**Proof.** Realization multiplies discrepancy by its length factor, hence extends uniquely. The finite formulas are continuous. Scalar invariance fixes each realized cut under a nonzero power by injectivity and length. Its index is computed by intersection with two fixed lattices in a bounded bar and is continuous in the cut. Approximate the finitely many move cuts simultaneously, keeping all depths fixed. Section 38.5 gives convergence of sections, so intersecting with the fixed evaluation kernel passes the length identity. Each of the countably many histories, including the limit, has at most countably many atoms. At a common regular $`s`$ the optimizing cuts converge by Section 38.5. We obtain the cut and the image inclusion at such $`s>w`$. Send $`s`$ down to $`w`$. Right continuity gives the desired closed threshold even at an atom. The same limit constructs every remaining optimizer. This proves the [density criterion](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8338-L8390).

## 39.2 A measurement independent of the lattice

Call a slot cut stable here if it is invariant under the vertical scalars. On a stable cut or interval a power $`z`$ acts invertibly on the full local module by specialization of the power isomorphism. Use the relative index $`[M:N]`$, positive for a shrinkage from $`M`$ to $`N`$. Additivity gives
```math
[M:zM]-[N:zN]=[M:N]-[zM:zN]=0 .
```
Thus $`[M:z^jM]=j[M:zM]`$. Apply the depth bounds of Chapter 34 directly to $`z^j`$ of cost $`jd`$, and divide by $`j`$. The additive error is paid once and disappears at infinity. For a common band this gives
```math
d|X|/b\le [M:zM]\le d|X|/a .
```
Index is zero at cost zero, so two powers of equal cost give the same index by dividing one by the other. Additivity in cost and the bounds give a linear function $`d\,r_u(X)`$. The power isomorphism now says degree at width $`w`$ is affine in $`w`$, of slope $`\sum_{u\mid q}\omega_u r_u(X)`$ on stable subbundles. A fixed change of lattice leaves that slope intact. The same calculation with the exact sequence of a kernel and image adds their rates. For realized cuts the more precise power index test sets the slope equal to $`\nu |R|`$.

At the critical width all slot quotient degrees are nonnegative by integral evaluation from the neutral tape and separation. At another width $`w`$, transport by the power of two of signed cost $`w-\mu`$, using its inverse for negative cost. The transported lattice is contained in the translate of the canonical lattice by $`\min_{x\in[a,b]}(w-\mu)/x-t\log(2)/a`$. Indeed for positive cost use the upper inclusion for $`zF`$ and for negative cost invert the lower one. The inclusion descends to any quotient $`Y`$. Returning to the canonical lattice gives
```math
\deg Y\ge |Y|\left(\min_{x\in[a,b]}(w-\mu)/x-t\log(2)/a\right).
```
This proof works starting at any width of nonnegative quotient degrees. See [power indices and transport](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8515-L8665).

## 39.3 Recovering a good cut by forcing its digits

Assume now the folded axioms. Make moves of depth $`D`$ along $`R`$ at every place over one active prime. Let $`X`$ optimize at $`D/2`$. Choose an admissible finite-height $`P`$ within discrepancy $`\epsilon`$ of $`R`$. The degree changes for the two histories differ by at most $`D\epsilon`$ uniformly over test cuts. For the history along $`P`$, its own degree stays $`-h(P)`$, while $`X+P`$ loses $`D|X/(X\cap P)|`$ because the quotient by $`P`$ undergoes pure translation. Supermodularity and the nonpositive degree of $`X\cap P`$ imply
```math
d^P(X)\le h(P)-D\,D(X,P).
```
Here the first $`D`$ is depth and $`D(X,P)`$ is directed leakage. Compare the optimizer with $`P`$ at $`D/2`$ in the original history, paying both errors. This yields
```math
(D/2)\Delta(X,P)\le 2h(P)+2D\epsilon,\qquad
 \Delta(X,R)\le4h(P)/D+5\epsilon .
```
Let depth tend to infinity before sending $`\epsilon`$ to zero. This proves approximation by good finite-height optimizers even when $`P`$ itself was outside the good family.

For good finite-height $`R`$, its sections pass every one of these tests. Hence they evaluate into $`R_S`$ by the image axiom and the limit just proved. Append the same tests at an unused active prime to an arbitrary history $`B`$. The sections decrease to $`R_B[w]`$ by recovery from digits. Taking limits of the kernel identity gives the image length
```math
|R_B[w]|-|R_B[w-\mu]|.
```
It tends to $`\mu|R|`$, and reaches it once both widths are on the final line. Taking joins of images and commuting evaluation with restriction proves surjectivity onto the thinner realization. Finite-height approximation extends surjectivity to all good cuts.

There is a further finiteness issue. Transport the evaluation images at $`k\mu`$ to width zero by coherent inverse powers of two. They are increasing by scalar action, with lengths $`\ell_k=f_R(k\mu)-f_R((k-1)\mu)`$ tending to $`\mu r`$ for $`r=|R|`$. Put $`\ell_0=0`$. The quotient of consecutive transported images costs at most $`(k\mu+t\log2)(\ell_k-\ell_{k-1})/a`$ in negative degree by transport. Telescoping gives $`\sum_{k\ge1}(\mu r-\ell_k)=h(R)`$. Summing the tails gives $`\sum_{k\ge1}k(\ell_k-\ell_{k-1})=\mu r+h(R)`$. Upper semicontinuity at the join and the width slope now give
```math
\deg_w R_S\ge w\nu r-\frac{\mu}{a}\big(h(R)+(\mu+t\log2)r\big).
```
Thus the realized cut really is a subbundle. See [recovery and finite degree](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8811-L8943).

## 39.4 Why evaluation remains integral after a move

At an active place $`v\mid q`$ of a move along $`R`$ of depth $`d`$, use exactly the branches with $`u\sigma`$ inducing $`v`$. On such a branch put $`N=(M\cap (R_S)_u)+zM`$ for a power $`z`$ of cost $`d`$. All intersections and sums commute with translation and transport by powers, hence preserve the two depth bounds. The quotient $`M/N`$ is the power loss on the quotient by $`R_S`$. Summing rates on the affected branches in arity $`m`$ gives horizontal loss $`\nu d\alpha_v(m-|R|)`$, exactly $`\nu`$ times the vertical loss.

To prove integrality by induction, reduce at $`u`$ on a bar long enough that $`M_h\subseteq zM`$. Before the move, reduced evaluation modulo $`zM`$ kills the reduced kernel of the joint vertical depth-$`d`$ digits by constrained division. Those digits are onto at large width, and reduction of neutral objects is exact. Thus a unique map from their reduction factors evaluation there. Prefix compatibility gives the same factor at every smaller width. It commutes with scalars by increasing width if necessary.

A Chinese remainder projector for $`v`$ acts as identity on $`M/zM`$ on the affected branches. The factor therefore uses only the $`v`$-digits. The prescribed digit cut is exhausted by sections of $`R`$ for the preceding history. Their reduced evaluations land in the induced cut and vanish modulo $`N`$. Exactness on neutrals and the bar length rule pass this to the join. Thus every section passing the new condition evaluates into the new lattice. This is the local argument in [modification with supplied cuts](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8666-L8802) and [slot modification](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8943-L8988). It is needed before taking a quotient of the modified slot.

## 39.5 Checking the index in a two-generator lattice

Here is a finite local calculation illustrating the move in Section 39.4. Take a discrete valuation ring $`\mathcal O`$ with uniformizer $`\pi`$ and fraction field $`F`$. Let $`M=\mathcal O^2`$, $`X=F(1,\pi)`$ and use $`z=\pi^3`$. Measure colength by the number of residue-field factors. Since $`(1,\pi),(0,1)`$ is a basis of $`M`$,
```math
N=(M\cap X)+\pi^3M
   =\mathcal O(1,\pi)+\mathcal O(0,\pi^3).
```
The quotient map $`(a,b)\mapsto b-\pi a\bmod\pi^3`$ is onto with kernel $`N`$. Thus the move costs three, even though multiplication on the entire lattice costs six. A lift of a vector satisfying the quotient condition need only agree with a point of $`X`$ through the prescribed depth.

Compare $`Y=F(1,0)`$. A point $`(a,0)`$ lies in $`N`$ precisely when $`\pi a`$ is divisible by $`\pi^3`$. Thus the lattice induced on $`Y`$ has lost two units. Replacing the induced lattice by a pure shift of depth three would overcharge by one. This is a small example of why the estimate on a probe in Chapter 41 is an inequality.

**Check on a bar.** In $`M/\pi^3 M`$ the reductions of the two lines have intersection of length one. Indeed the equality $`(a,\pi a)=(b,0)`$ forces $`a=b\in\pi^2\mathcal O/\pi^3\mathcal O`$. The actual lines intersect in zero. The extra unit on the bar is precisely the one saved in the preceding calculation. This is a local example only. It supplies no global bundle or arithmetic estimates.
