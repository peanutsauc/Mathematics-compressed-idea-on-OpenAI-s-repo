# 16. Geometry without a joint probability law

## 16.1 A plane that rules out a shortcut

Let $`V`$ be a vector space of dimension $`d>0`$ over a field. Give a subspace $`A`$ length $`\lambda(A)=\dim A/d`$. Meet is intersection, join is sum. The dimension formula says that length is a valuation,
```math
\lambda(A)+\lambda(B)=\lambda(A\wedge B)+\lambda(A\vee B).
```
The modular identity $`A\vee(B\wedge C)=(A\vee B)\wedge C`$ for $`A\le C`$ follows by subtracting the $`A`$ component from a vector on the right. Distributivity may fail. In a plane take three distinct lines $`L,M,N`$. Then $`L\wedge(M\vee N)=L`$ while $`(L\wedge M)\vee(L\wedge N)=0`$.

A flag $`X`$ assigns decreasing subspaces $`X_t`$ to real levels with finitely many changes, full far to the left and zero far to the right. Use the left-continuous convention. Choose a basis adapted to the chain. Each vector has score the largest level at which it occurs. The cut $`X_t`$ is the span of the vectors scoring at least $`t`$. Sampling a basis index uniformly gives a score with tail $`\lambda(X_t)`$.

On the plane define $`D_L`$ by scores $`+1`$ on the line and $`-1`$ on a complement. The complement is immaterial because the only proper nonzero cut is $`L`$. For two distinct lines the lines themselves form a common basis. The two scores are opposite with probability one. In a hypothetical joint realization of three such scores, the first would equal the third and be its negative almost surely. Equivalently the proposed Gram matrix has diagonal one and off-diagonal minus one. Its quadratic form on $`(1,1,1)`$ is $`-3`$.

Thus even the most elementary flags prohibit a global inner-product model. Our aim is to recover just enough of the Cauchy–Schwarz inequality to transport a small distance to a small change in a measurement.

## 16.2 A pair always splits

**Lemma.** Any two flags have a common adapted basis. The pair law on scores $`x,y`$ in any such basis is determined by
```math
\Pr(x\ge s,\ y\ge t)=\lambda(X_s\wedge Y_t).
```
**Proof.** List the distinct subspaces as increasing chains $`A_0=0,\ldots,A_r=V`$ and $`B_0=0,\ldots,B_s=V`$. In $`C_{ij}=A_i\cap B_j`$ choose a complement to $`C_{i-1,j}+C_{i,j-1}`$. Choose bases of all these complements for positive indices. By induction on $`i+j`$, vectors from the southwest rectangle of indices at most $`(i,j)`$ span $`C_{ij}`$. Their count telescopes to $`\dim C_{ij}`$ since the number chosen at each square is
```math
\dim C_{ij}-\dim C_{i-1,j}-\dim C_{i,j-1}+\dim C_{i-1,j-1}.
```
They are therefore independent. Apply this at $`(r,s)`$ and along the two edges. The formula for tails follows by counting and recovers every atom by differencing.

Call flags classical together when the entire list admits common coordinates, with cuts represented as events preserving meets, joins and length. A common adapted basis supplies this in finite dimensions. On such a list we take coordinate sums, minima and maxima. For a pair the sum is intrinsic. Its cut at $`u`$ is the sum of all intersections $`X_s\cap Y_t`$ with $`s+t\ge u`$, as inspection on a common basis shows. The joins and meets of flags have levelwise joins and meets of cuts.

Define
```math
\begin{aligned}
\mathrm{tr}\,X&=\mathbb E x,&
\langle X,Y\rangle&=\mathbb E(xy),&
\|X\|^2&=\mathbb E x^2,\\
d(X,Y)^2&=\mathbb E(x-y)^2,&
d_1(X,Y)&=\mathbb E|x-y|.&
\end{aligned}
```
All expectations in a single expression use the indicated pair. The trace is a valuation by the maximum and minimum identity. The distance separates flags since zero distance makes the coordinate scores identical on a common basis. The triangle inequality still needs proof.

## 16.3 How to flatten the geometry without losing a chosen distance

Fix a complete chain $`0=C_0<C_1<\cdots<C_d=V`$. Mark position $`i`$ for $`A`$ when
```math
\dim(A\cap C_i)-\dim(A\cap C_{i-1})=1.
```
Write $`I(A)`$ for the marked positions. These are precisely the nonzero images of $`A\cap C_i`$ in the one-dimensional quotient $`C_i/C_{i-1}`$. Thus inclusion of subspaces gives inclusion of marks, $`|I(A)|=\dim A`$ and
```math
I(A\cap B)\subseteq I(A)\cap I(B).
```
Apply this operation at every cut. The nested sets give a score vector $`r_C(X)`$ with unchanged marginal distribution. On the plane two different lines other than $`C_1`$ both mark position two. An intersection may acquire extra mass under this operation.

**Contraction.** The marks increase all paired upper tails and hence weakly increase the pairing. To see the implication, add a common constant to make both scores nonnegative, integrate the joint tail over the positive quadrant and remove the constant using the unchanged means. By polarization,
```math
d_{\rm eucl}(r_C(X),r_C(Y))\le d(X,Y)
```
where the Euclidean norm is divided by $`\sqrt d`$. Choose a common basis for $`X,Y`$ and let $`C`$ run through its prefixes. For spans of subsets the marks are just their index sets. This choice gives equality on this pair. For any third flag $`Z`$ apply the ordinary triangle inequality to the three vectors and contraction to the two remaining sides. This proves the triangle inequality for $`d`$. By using a common basis for a whole classical list the same reasoning yields exact distances on that list.

**A second use.** If the chain refines all cuts of $`Z`$, then $`\langle Z,X\rangle`$ is unchanged by marking for every $`X`$. Indeed the number of marks of $`A`$ in the first $`i`$ positions is $`\dim(A\cap C_i)`$. This distinguishes preserving a prescribed pair from preserving every pairing against one fixed flag.

## 16.4 The minimum hidden in a pairing

Choose shared axes for $`X,Y`$. Let $`W(u)`$ have scores $`u_1,\ldots,u_d`$. A test subspace $`A`$ of dimension $`q`$ may be oblique to these axes. Let $`1_A`$ have score one on $`A`$ and zero elsewhere. We claim
```math
d\langle 1_A,W(u)\rangle=
\min_{J}\sum_{i\in J}u_i ,
```
where $`J`$ ranges over $`q`$ coordinates whose projection restricts to an isomorphism on $`A`$. Equivalently the corresponding maximal minor of a basis matrix for $`A`$ is nonzero. Here the multiplier $`d`$ denotes dimension.

**Proof.** For level $`t`$ let $`I`$ consist of indices with $`u_i<t`$. The rank of these coordinate functionals on $`A`$ is $`q-\dim(A\cap W(u)_t)`$ by rank–nullity. Any admissible $`J`$ contains at most this many indices of $`I`$. Scan coordinates from smallest score to largest, keeping a functional precisely when independent of those already kept. The kept functionals span every scanned prefix by induction, so each of the bounds is attained at once. Consequently the retained high scores have counts $`\dim(A\cap W(u)_t)`$ at every level. These are the scores paired with one in the pair law. Integrating the counts above a common lower bound proves minimality, also for negative scores.

For example, on $`A=\{x_1+x_2+x_3=0\}`$ all pairs of coordinates work. At scores $`(4,1,-2)`$ the minimum is $`-1`$, giving pairing $`-1/3`$. The highest axis alone misses $`A`$, while the highest two axes meet it in a line. This explains the loss of the score four.

A minimum of linear functions is concave. Decompose a test flag $`Z`$ into its lowest constant and positive jumps times indicators of nested subspaces. This decomposition is valid in pairing with any fixed argument by the pair law. It follows that $`u\mapsto\langle Z,W(u)\rangle`$ is concave and positively homogeneous. In particular, for a classical sum one has
```math
\langle Z,X+Y\rangle\ge \langle Z,X\rangle+\langle Z,Y\rangle .
```
On three distinct lines take $`X=D_L`$, $`Y=D_M`$, $`Z=D_N`$. The left side is zero, the right side is $`-2`$. Subtracting two concave expressions as if the difference were concave would be dangerous. For instance $`-\langle D_N,\cdot\rangle`$ is one at both endpoints and zero at their midpoint.

## 16.5 Curvature and the four-point estimate

Interpolate $`X,Y`$ in a common basis, writing $`W_t`$ for the flag with score vector $`(1-t)x+ty`$ for $`0\le t\le1`$. In this section the subscript on $`W`$ is time. The path has constant speed $`d(X,Y)`$. Expand the squared norm exactly in the common basis and use concavity against $`Z`$. Polarization gives
```math
d(Z,W_t)^2\le (1-t)d(Z,X)^2+td(Z,Y)^2-t(1-t)d(X,Y)^2.
```
If another path has the same constant speed and length, substitute its point at time $`t`$ for $`Z`$. The right side vanishes. The geodesic is unique. This inequality is the squared-distance form of nonpositive curvature for a geodesic space, often called the CAT(0) inequality.

**Distance between two moving flags.** For two segments from $`X`$ ending at $`Y,Z`$, apply the inequality to the first segment with test point at fraction $`t`$ on the second. Apply it again to bound the distance squared from $`Y`$ to that test point. The terms in $`d(X,Y)^2`$ and $`d(X,Z)^2`$ cancel, leaving $`t^2d(Y,Z)^2`$. For segments $`X`$ to $`Y`$ and $`X'`$ to $`Y'`$, insert the segment $`X`$ to $`Y'`$ and use the triangle inequality, reversing the second comparison. The distance at time $`t`$ is at most $`(1-t)d(X,X')+td(Y,Y')`$. This is Busemann convexity.

Write $`\langle X-X',T-T'\rangle`$ for the alternating sum of four pairings, with plus signs at $`(X,T)`$ and $`(X',T')`$. The notation instructs us to take differences of real numbers. No subtraction of flags is needed.

**Theorem.** With $`a=d(X,X')`$, $`b=d(T,T')`$,
```math
|\langle X-X',T-T'\rangle|\le ab .
```
**Proof.** The alternating sum doubled is
```math
d(X,T')^2+d(X',T)^2-d(X,T)^2-d(X',T')^2.
```
Take the midpoint of the first diagonal $`XT'`$. Bound the square of the second diagonal by twice the sum of the squares of the distances of its ends to this midpoint. Apply the curvature inequality to each of those squares. Moving the first diagonal to the left shows that the sum of both squared diagonals is at most the sum of the four squared sides. Exchange $`T,T'`$ to obtain the reverse estimate. This gives the weaker bound $`(a^2+b^2)/2`$ for the absolute pairing difference.

Now subdivide the two segments of lengths $`a,b`$ into $`m,n`$ equal parts. Add the alternating sums on the $`mn`$ small rectangles. Interior edges cancel twice by ordinary telescoping. The resulting bound is
```math
\frac12\left(\frac{n}{m}a^2+\frac{m}{n}b^2\right).
```
For $`ab>0`$ take $`n/m`$ arbitrarily close to $`b/a`$. If either distance vanishes the original difference is zero. This proves the theorem. The product is essential when one distance is very small and the other one is large.

## 16.6 Extending a cost from cuts to flags

A submodular cost satisfies $`c(A\wedge B)+c(A\vee B)\le c(A)+c(B)`$. Suppose $`c\ge0`$, $`c(0)=c(V)=0`$ and define its layer integral $`\mathcal C(X)=\int_{\mathbb R}c(X_t)\,dt`$. We will need convexity even when the cost depends on a pair of cuts.

**Proof on one coordinate apartment.** Restrict the cost to coordinate subsets. For any ordering $`\pi`$, let $`S_i`$ denote its first $`i`$ elements and put $`w_{\pi(i)}=c(S_i)-c(S_{i-1})`$. The weights sum to zero. For every subset $`A`$, $`\sum_{j\in A}w_j\le c(A)`$. Indeed, adding an element to a smaller set costs at least as much as adding it to a larger set by submodularity. Apply this to the selected elements of $`A`$ in order, comparing $`A\cap S_{i-1}`$ to $`S_{i-1}`$. The left increments for $`A`$ telescope.

Integrate the subset inequality over cuts, starting from any level below the lowest score. Zero total weight removes that starting level. We get $`w\cdot x\le\mathcal C(X)`$, with equality for an ordering by decreasing score. Hence the layer integral is the maximum of these linear functions, so it is convex on each segment. The argument applies to a product of two subspace lattices by ordering the disjoint union of the two bases. If costs are infinite, this finite-valued greedy argument alone does not justify subtracting two infinite costs.

**Passing to the manuscript.** The application uses a complete rank lattice with real lengths, meets and joins satisfying the modular and valuation identities, a faithful normalized length and square-integrable flags. Its scores can be Gaussian. We import the continuous [flag geometry](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L3969-L4024) and [layer theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L4269-L4340), including lower semicontinuous extended costs. A useful detail of the limiting proof is to clip at height $`M`$ and round scores to a mesh of step $`\delta`$ with a uniform offset. The expected rounded cost is the clipped cost by integration over offsets. Choose a favorable offset for each endpoint. The distances go to zero by the second-moment bound and the mesh bound, interpolants converge by Busemann convexity, and lower semicontinuity passes the inequality to the limit. One still needs the finite-step argument in that lattice and continuity of cuts there. Finite-dimensional vector spaces alone do not supply the continuous model.

## 16.7 Why the packing constant has a two

Here is a family to try before reading the packing theorem. Over an infinite field take $`N+1`$ distinct lines indexed from zero. Fix $`0<x<1`$. Put $`R=(1-x)D_0`$, $`F_i=xD_i`$ for $`1\le i\le N`$. The pair laws give
```math
d(R,F_i)=1,\qquad d(F_i,F_j)=2x\quad(i\ne j).
```
Take independent copies in separate tensor factors. A common basis on each factor for a chosen pair gives a product basis, so sums of those scores on separate factors behave as independent sums. For finitely supported weights $`w_j\ge0`$, write $`B=\sum w_j^2`$, put stars on the weighted sums and set $`J=\bigvee_i F_i^*`$. We claim
```math
\log\mathbb E e^{J-R^*}\le B/2+x\log N .
```
In the pair law apply Hölder with exponents $`1/x`$ and $`1/(1-x)`$. The tail of $`J/x`$ is bounded by the sum of the $`N`$ endpoint tails by subadditivity of dimension under sums. Integrate against $`e^t\,dt`$ to get $`\mathbb E e^{J/x}\le N\prod_j\cosh w_j`$. The other expectation $`\mathbb E e^{-R^*/(1-x)}`$ equals $`\prod_j\cosh w_j`$. Since $`\log\cosh w\le w^2/2`$ by integration of $`\tanh w\le w`$ for $`w\ge0`$, the claim follows.

Thus a bound of the form $`C H/\log N`$ from a moment budget $`B/2+H`$ encounters distance $`2x`$ at $`H=x\log N`$. All these computations already work on every finite collection of factors. The example explains why an optimistic improvement based on simultaneously drawing all endpoint scores would give the wrong geometry. Compare the [four-point proof](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L4112-L4146) and [packing hypotheses](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L4601-L4645) before continuing.

## 16.8 Can the plane really supply infinitely many copies?

The packing theorem asks for a single space carrying arbitrarily many independent registers. A separate vector space for each experiment leaves a compatibility question. Embed subspaces of $`V^{\otimes n}`$ in the next stage by $`A\mapsto A\otimes V`$. The map preserves intersections and sums, as seen on a basis adapted to a pair, and preserves normalized length because both dimensions multiply by $`\dim V`$. Therefore it preserves $`\Delta`$. Form the increasing union with these identifications and complete it in the cut distance.

To see that the operations extend, fix $`C`$ and first compare $`A\le B`$. The length increase from $`A\wedge C`$ to $`B\wedge C`$ is bounded by $`\lambda(B)-\lambda(A)`$ by valuation, since the complementary increase for the join is nonnegative. The same holds for join. Split an arbitrary comparison through the meet to get contraction for each operation in either variable separately. Also $`|\lambda(A)-\lambda(B)|\le\Delta(A,B)`$. Thus both operations and length extend continuously. The valuation and lattice identities persist. For modularity one can write the identity with upper argument $`A\vee C`$ before taking limits. For comparable elements distance equals the length difference, so length remains faithful.

Any fixed finite block still forms a closed sublattice. Its distinct elements have distance at least the reciprocal of the ambient dimension of that block. Two flags in that sublattice therefore admit the adapted basis of Section 16.2. For each fresh factor choose a basis for the at most two flags required there. The product of these bases represents the whole chosen list, and uniform sampling of one basis index per factor proves the independence in Section 17.4. We have justified using this example with arbitrarily many registers without ever assigning scores jointly to three different lines in one factor.

**Diagnostic.** A sequence of flags from one fixed plane cannot approximate a standard Gaussian in score law. Every such flag has at most two scores, each of mass at least one half. Growing tensor powers allow finer masses. The passage to the completion answers the compatibility question for this example. It does not construct the arithmetic mean map in Chapter 17. See the [plane construction](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L4650-L4704).
