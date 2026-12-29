# 26. A vertical flag from local changes of lattice

## 26.1 What is being constructed?

Chapter 17 averaged readings at different places of a number field. In a vector space one would write a weighted sum. The state space here has geodesics but addition can depend on parentheses. Even the operation supplied by the arithmetic, a vertical flag $`\lambda_C`$, need not be homogeneous. How can a construction in this space remember that two measurements use disjoint coordinates?

**Conditional tensorization theorem.** Fix one arithmetic setting with two distinct active primes $`p,q`$. Suppose the local index, degree, realization and reconstruction hypotheses specified in Chapters 26–28 hold for the class of models under consideration, and there exists an initial full model with the grid bounds of Section 29.1. Then one can select a full model supporting the following operations simultaneously.

A tuple $`C=(C_v)_{v\mid p}`$ of height-zero states has a height-zero mean $`\Phi(C)`$. It fixes diagonal tuples, averages traces and constant shifts, is order preserving, positively homogeneous and equivariant for reversible recodings. Its distance bound is
```math
d(\Phi(C),\Phi(D))\le\sum_{v\mid p}\alpha_v d(C_v,D_v),
\qquad \alpha_v=[K_v:\mathbb Q_p]/[K:\mathbb Q].
```
One tree of interpolations approximates the means on any finite list, using arbitrarily small scales and weight at least $`9/10`$ on scales satisfying the specified degree bounds. On disjoint blocks the generated cones have the isometric product and independence properties of Sections 25.1 and 30.5. The mean adds on disjoint chamber tuples. Finally balanced readings satisfy the conditional entropy bound of Section 32.1.

**Proof plan.** Construct the vertical flag in this chapter. Chapters 27–28 derive the allowable changes of model. Chapter 29 chooses a model in which these changes preserve specified observations. Chapter 30 proves the product and independence assertions, Chapter 31 constructs the mean, and Chapter 32 proves the entropy estimate. This is a reconstruction of the [tensorization theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L43484-L43627) starting from earlier arithmetic results of the same manuscript. It does not establish that a given elliptic curve supplies the initial model.

## 26.2 The data at one place

Use the complete normalized lattice and flag metric of Chapter 20. A cut behaves like a subspace with a real dimension $`|W|\in[0,1]`$. The arithmetic supplies a distinguished closed sublattice of good cuts, and within it the cuts stable under a prescribed family of auxiliary linear operators called spectators. Both contain the endpoints. A **state** is a square-integrable flag of the latter cuts. Gates are reversible maps of finitely many bits. They act on the lattice by rank and degree preserving automorphisms, preserving the state space. A full model has countably infinitely many addresses and the Gaussian family of Section 28.1.

On the original vertical object a cut has degree $`-h(W)`$, with $`h\ge0`$ lower semicontinuous and submodular, vanishing on the endpoints. Allow infinite height. Finite-height good cuts are dense among good cuts. Put
```math
h(X)=\int_{\mathbb R}h(X_t)\,dt,\qquad
\tau(X)=\mathbb E X .
```
We use the [state and height rules](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8438-L8472) and [vertical conventions](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9126-L9170). This description retains only the data we need from the folded square, the arithmetic system that relates the vertical object, its reductions and spaces of sections.

Height is lower semicontinuous by Fatou on a subsequence converging in discrepancy at almost every level, as in Section 20.5. A finite-height state admits simple approximations with converging heights. Clip outside a large interval. On each interval of a fixed fine partition choose one level of height at most the interval average and use it throughout that interval. Use the closed-cut convention at boundaries. The scores move by at most the mesh after clipping, and the height does not increase. Lower semicontinuity gives convergence of heights. On simple flags the layer inequality of Sections 16.6 and 20.3 gives convexity. Apply the approximations to both endpoints and pass to the limit. Height is positively homogeneous by change of variable. Zero integral forces every level to have height zero by left continuity and lower semicontinuity. These levels form a sublattice by submodularity and nonnegativity.

**Local input.** At each active place choose a reference lattice $`F`$. In a common bounded range of depths, called a window, we can compare, intersect and add lattices. The notation $`F+t`$ enlarges the lattice for positive $`t`$. A cut has a lift $`\widetilde W`$ and reductions on subwindows which respect inclusions and exact intervals. The rank of a reduced cut on a window of length $`b-a`$ is $`(b-a)|W|`$. We use the local displacement theorem and index formula cited in the [local lattice construction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9337-L9464). Here is their precise role.

For a simple flag $`Y`$ form
```math
R_F(Y)=\sum_{t\ {\rm a\ score}}\left(\widetilde{Y_t}\cap(F+t)\right).
```
In a window starting at $`a\le\min Y`$ the summands are reductions on $`[a,t]`$. The lowest score gives the corresponding full anchor. Each later score adds $`(t-t_{\rm prev})|Y_t|`$ to the index, since its part up to the preceding score was already present by nesting. Thus the index relative to $`F`$ is $`\tau(Y)`$. Order and translations are respected.

For local lattices $`M,N`$ assume the displacement law is determined by
```math
\int(x-u)_+\,d\rho_{MN}(x)=D(N,M+u),
\qquad d_{\rm loc}(M,N)^2=\int x^2\,d\rho_{MN}.
```
Here $`D(N,M)`$ is the length of $`N`$ outside its intersection with $`M`$. The completion is assumed CAT$`(0)`$. Joining $`R_F(Y)`$ with $`F+u`$ clips $`Y`$ from below at $`u`$, so the trace calculation identifies the displacement from $`F`$ with the law of $`Y`$. In particular $`d_{\rm loc}(F,R_F(Y))=\|Y\|`$.

The image of a meet lies in the meet of the images. Comparing indices gives
```math
D(R_F(Y),R_F(X))\le\mathbb E(Y-X)_+ .
```
Shift the second argument by $`u\ge0`$ and integrate. The integral gives half the positive second moment. Reverse the two arguments to account for the negative part, using $`D(N,M+u)-D(M+u,N)=I(N)-I(M)-u`$ for indices $`I`$, or equivalently reflection of the displacement law on reversal. This proves $`d_{\rm loc}(R_F(X),R_F(Y))\le d(X,Y)`$ and extends $`R_F`$ by continuity.

## 26.3 Extracting a linear test at large distance

The local index input identifies the index gain on an indicator $`1_W`$ with the following limit and integrates these gains over the signed layers of any test flag $`X`$,
```math
J(X,M)=\lim_{r\to\infty}
\frac{r^2\|X\|^2-d_{\rm loc}(R_F(rX),M)^2}{2r}.
```
For negative levels one subtracts the gain on the full cut. We take existence and this arithmetic identification as inputs. The following consequences explain the choice of numerator.

**Example in one apartment.** When the reference is zero and local modification simply sends a coordinate vector $`y`$ to $`y`$, the quotient is $`\langle X,y\rangle-\|y\|^2/(2r)`$. The limit recovers a dot product. In the general case contraction in the subtracted term gives the useful direction $`J(X,R_F(Y))\ge\langle X,Y\rangle`$. Also $`J(0,M)=J(X,F)=0`$.

Subtract the expressions at $`M,N`$ and then at $`X,Z`$. The squared norm terms cancel. Apply the four-point bound of Section 16.5 to the remaining four local squared distances. Before division the bound is $`2d_{\rm loc}(R_F(rX),R_F(rZ))d_{\rm loc}(M,N)`$. Hence
```math
|J(X,M)-J(X,N)-J(Z,M)+J(Z,N)|
\le d(X,Z)d_{\rm loc}(M,N).
```
Taking one argument at its origin gives continuity in the other with a locally bounded Lipschitz constant. Thus $`J`$ extends jointly to the completion.

For two height-zero inputs we need the stronger rule
```math
J(X,R_F(Y+Z))\ge J(X,R_F(Y))+\langle X,Z\rangle .
```
Here is where arithmetic enters. We use the [degree inequality for reductions](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L6568-L6583). The weighted excess intersection in reduction is bounded by the supermodular gain of the degree. For two height-zero cuts this gain is zero, since so are the heights of their meet and join. Therefore reduction preserves their sum. Iterate for any finite sum of such cuts.

For simple $`Y,Z`$, applying the two modifications successively includes each term from $`Y_s\wedge Z_t`$ at anchor $`F+s+t`$ by the lift and translation rules. The cuts of $`Y+Z`$ are joins of these intersections for $`s+t`$ at least the required level. They reduce exactly by the preceding paragraph. Thus $`R_{R_F(Y)}(Z)`$ contains $`R_F(Y+Z)`$ and both have index $`\tau(Y)+\tau(Z)`$. Strictness of length gives equality. Index changes on a fixed cut telescope, hence so do their layer integrals. Apply the lower bound for $`J`$ at the second reference. Approximation by the levels of each input proves the displayed rule. This is the [composition argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9464-L9495). Applying it to unrestricted positive-height flags would skip the vanishing of the reduction error.

## 26.4 Optimizing on cuts and on rays

For a tuple at one prime abbreviate the place average by $`\mathbb E_v`$. Define
```math
b_C(X)=-h(X)+\mathbb E_v J_v(X,R_v(C_v)),
\qquad B_C(X)=b_C(X)-\tfrac12\|X\|^2 .
```
For several primes add their local sums and subtract the height just once. For a simple tuple the arithmetic degree rule identifies $`b_C(1_W)`$ with the modified degree on $`W`$. Assume supermodularity of this degree on finite-height cuts, including for successive modifications, and the [delay theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8156-L8172) with its good, spectator-invariant optimizing cuts for state inputs. These are substantive inputs.

For fixed $`C`$, $`b_C`$ is upper semicontinuous and positively homogeneous. It is superadditive. For simple inputs and tests, apply the layer inequality to the negative modified degree on the lattice generated by the two test chains. Finite-height cuts are closed under meets and joins by submodularity. For general finite-height tests use the approximations from Section 26.2 and upper semicontinuity at their sum. Infinite height on the right is automatic. Finally use continuity of the indices in the tuple. This argument uses no linearity of $`J`$ across different chains.

First take simple nonpositive inputs. The flag of negative delays $`\lambda=\lambda_C`$ has as its level at $`t`$ the greatest maximizer over cuts $`W`$ of
```math
b_C(1_W)-t|W|.
```
For arbitrary simple inputs subtract constants large enough to make them nonpositive and restore their average after optimization. The index shift on each cut is that average times its rank, so this prescription is independent of the constants. The optimizing cuts have bounded height on the bounded range of scores by comparison with zero and the bounded index gains.

Integrate the level inequality against the levels of a test $`X`$, subtracting the value at the full cut for $`t\le0`$ on both sides. The rank contribution is $`-\|X\|^2/2`$, since
```math
\int_{\mathbb R}t({\bf1}_{t\le x}-{\bf1}_{t\le0})\,dt=x^2/2
```
for either sign of $`x`$. Thus $`\lambda`$ maximizes $`B_C`$. Differentiate on its ray at factor one to get $`b_C(\lambda)=\|\lambda\|^2`$. Next compare with $`\lambda+rX`$ for $`r>0`$. By superadditivity,
```math
r b_C(X)\le r\langle\lambda,X\rangle+\tfrac12 r^2\|X\|^2 .
```
Let $`r`$ decrease to zero. The two support identities and their quantitative consequence are
```math
\begin{aligned}
b_C(X)&\le\langle\lambda,X\rangle,\qquad b_C(\lambda)=\|\lambda\|^2,\\
B_C(X)&\le B_C(\lambda)-\tfrac12d(X,\lambda)^2 .
\end{aligned}
```
Consequently even an approximate maximizer within $`\epsilon`$ in value is within $`\sqrt{2\epsilon}`$ in distance.

## 26.5 The comparison that permits limits

Write $`\lambda=\lambda_C`$, $`\mu=\lambda_D`$. Test both support inequalities at the other optimizer. The height terms cancel in the following sum, so Section 26.3 gives
```math
\begin{aligned}
d(\lambda,\mu)^2
&\le b_C(\lambda)-b_D(\lambda)+b_D(\mu)-b_C(\mu)\\
&\le d(\lambda,\mu)\,\mathbb E_v d(C_v,D_v).
\end{aligned}
```
Cancel only for positive distance. This proves uniqueness and makes the flags Cauchy along any simple approximations to a general tuple. At a fixed test, support passes to the limit by continuity of $`J`$. At the moving optimizers, upper semicontinuity of $`b`$ gives $`b_C(\lambda)\ge\limsup b_{C_i}(\lambda_i)=\|\lambda\|^2`$. The fixed-test inequality now gives equality and finite height. The following excerpt from [Vertical.lean](../../lean/Vertical.lean) checks the scalar argument. The two cross degrees are `bxy` and `byx`.


```lean
theorem compare_flags (U V cross bxy byx d R : Rat)
    (pol : d^2 = U+V-2*cross)
    (first : bxy ≤ cross) (second : byx ≤ cross)
    (mixed : U - byx + V - bxy ≤ d*R)
    (bound : 0 ≤ R) : d ≤ R := by
  by_cases h : R < d
  · have pos : 0 < d := by grind
    have bad := Rat.mul_lt_mul_of_pos_left h pos
    rw [show d*d = d^2 by grind] at bad
    grind
  · grind
```

**Order.** The arithmetic inclusion rule says that when input lattices are enlarged, the degree gain on a larger cut is at least that on a smaller one. This follows by computing the difference on their quotient. Let $`f,g`$ be the old and new objectives at one threshold, $`A,B`$ their greatest maximizers. Then
```math
g(A\vee B)-g(B)\ge f(A\vee B)-f(B)
\ge f(A)-f(A\wedge B)\ge0.
```
Thus $`A\le B`$. Common meshes pass the order rule to limits. Gate equivariance follows by transporting the local data, and translations pass by continuity. Testing the two constant scores $`1,-1`$ in support gives $`\tau(\lambda_C)=\mathbb E_v\tau(C_v)`$.

## 26.6 The estimates needed for a second operation

Set $`R_C=\mathbb E_v\|C_v\|`$. The lower and mixed bounds for $`J`$ give
```math
\begin{aligned}
\langle\lambda_C,X\rangle&\ge -h(X)+\mathbb E_v\langle C_v,X\rangle,\\
\|\lambda_C\|^2+h(\lambda_C)&\le \|\lambda_C\|R_C .
\end{aligned}
```
In particular a diagonal tuple with common height-zero value $`X`$ gives $`X`$ by testing at $`X`$ and expanding the squared distance. Completing the square in the second bound gives $`h(\lambda_{sC}/s)\le sR_C^2/4`$ for $`s>0`$. For height-zero tuples $`C,D`$ the composition bound in Section 26.3 and equality at $`\lambda_C`$ give
```math
\langle\lambda_{C+D},\lambda_C\rangle
\ge\|\lambda_C\|^2+\mathbb E_v\langle D_v,\lambda_C\rangle .
```

**Equality on every level.** Suppose $`h(X)=0`$ and $`X`$ pairs to zero with $`\lambda_D`$ and each $`D_v`$. The nonnegative deficit $`\langle\lambda_D,X\rangle-b_D(X)`$ is zero by the lower bound. On a simple height-zero test it equals the integral of the nonnegative deficits of its level indicators. The subtraction on the full cut vanishes by trace. Approximate $`X`$ by simple height-zero flags from its levels. The deficits are continuous on height-zero flags. The cuts converge at continuity levels and Fatou gives zero deficit almost everywhere. Approach each remaining level from below and use left continuity. This proves the claim at every threshold, including atoms. We will need it for a fixed finite collection of levels chosen before changing the model.

**Worked example.** On two equally weighted coordinates use ordinary vector pairing, $`J(X,R(Y))=\langle X,Y\rangle`$ and $`h(X)=|X_1-X_2|/2`$. Write the averaged input as $`(m+a,m-a)`$ and a candidate as $`(u+v,u-v)`$. The objective is
```math
mu+av-|v|-(u^2+v^2)/2.
```
Its optimizer has $`u=m`$ and $`v=\operatorname{sgn}(a)(|a|-1)_+`$. At $`a=3/2`$ the difference coordinate is $`1/2`$. Doubling the input gives $`2`$ in that coordinate. This finite variational example illustrates why the vertical operation needs an additional argument for homogeneity. It is an example of the objective, with no claim to realize an arithmetic square.

**Source guide.** Compare the [support proof and its consequences](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9496-L9646) and [equality on levels](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L9667-L9687). The index limit, reduction and degree rules, existence and realization of the optimizing cuts and the initial arithmetic square remain inputs here.
