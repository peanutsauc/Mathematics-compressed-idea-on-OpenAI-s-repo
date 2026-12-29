# 28. Keeping the Gaussian coordinates after a split

## 28.1 Gaussian coordinates and gates

Fix countably many addresses, each carrying a fair bit. Their product probability describes finite readings. A gate permutes the words on finitely many addresses and leaves all others unchanged. These gates also act on the state cone. The score law of a flag lives in the rank geometry. The law of a string of bits lives on words. The next definition connects the two spaces without identifying them.

**Gaussian family.** A full model has height-zero states $`M(a)`$ for each finitely supported real vector on the addresses, with $`M(0)=0`$ and
```math
d(M(a),M(b))^2=(\log 2)\sum_j(a_j-b_j)^2 .
```
Each score has centered Gaussian law of variance $`\|M(a)\|^2`$. Address permutations permute coordinates. Gates outside the support fix the state. Gates on a finite set $`I`$ fix $`M({\bf1}_I)`$ and $`M(-{\bf1}_I)`$. Every gate leaving the bits on $`I`$ unchanged fixes $`M({\bf1}_I)`$ as well. The final rule has a specified sign. The set of these states is the specified apartment. A **chamber on $`A`$** is the image of $`M(a)`$ by a gate on $`A`$, with $`a`$ supported on $`A`$.

Isometry and uniqueness of midpoints show that $`M`$ preserves sums, interpolation and nonnegative dilations. In particular $`M(a),M(-a)`$ are opposite and the pairing on this apartment is the usual inner product times $`\log 2`$. For a balanced reading, recode the words so its equally likely outputs occupy $`k`$ bits. Pulling back $`M({\bf1}_I)`$ on those bits gives its flag $`F[X]`$. Relabeling the output and changing the other coordinates have no effect by the two gate rules. The squared norm is $`k\log 2`$. This supplies the reading construction used in Chapter 17.

## 28.2 When a common law is justified

**Lemma.** A finite list in one apartment is classical together, even after adjoining one or two flags compatible with every opposite pair in that apartment. The apartment entries have joint Gaussian law with covariances equal to their pairings.

**Proof.** At a threshold of an apartment flag, take the complementary strict cut of its opposite. By Section 25.2 every compatible flag splits at this decomposition. Other apartment flags are compatible by the Euclidean pairing, including their opposites. Strict cuts follow by monotone limits.

For complementary cuts $`P,Q`$ the cuts that split form a product lattice. The map $`(U,V)\mapsto U\vee V`$ from $`[0,P]\times[0,Q]`$ has inverse on the image given by intersecting with $`P,Q`$, by modularity. It preserves joins and adds lengths. The image of a meet lies below the meet of the images, and the lengths agree by valuation, proving equality. Decompose along one pair at a time. In the resulting two factors all remaining decompositions are complementary and split one another, since the product description preserves these identities. At the end only the projected chains of the extra flags remain. There are at most two, so Section 20.2 gives distributivity. Finite expressions suffice, proving the classical assertion.

In the joint law use each opposite score to represent the negative of its partner. Every real linear combination of the apartment scores now comes from adding nonnegative multiples of the flags and their opposites. It has the Gaussian law of the corresponding vector. This characterizes a joint Gaussian vector. In particular disjoint coordinate blocks are independent. We can therefore use the usual variance of the average of independent indicators below. The extra flags need no Gaussian assumption. This proves the lemma.

## 28.3 Why grading preserves the specified apartment

The comparison $`G`$ of Chapter 27 contracts distances and preserves total laws. The output so far consists of one or two folded squares. A new Gaussian family must be exhibited in each of them. Start with a surviving vector $`a`$ and complementary cuts $`P,Q`$ of its opposite pair.

For a slice the splitting of the boundary $`U_c`$ follows by compatibility. For a twist each $`D_v`$ is orthogonal to both signs of the Gaussian, hence its levels split, including the levels used to approximate $`D_v`$. Orthogonality of a rounded score is unnecessary. What remains is to see why the optimizing boundaries also split.

**Arithmetic input for the boundaries.** Use the [integral splitting and separation rules](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10711-L10749) of the arithmetic square. A direct sum map on the underlying objects which is integral and preserves degree has integral inverse. Integral projectors preserving reductions of the move cuts persist through the local changes. In a direct sum, degree of a subobject is bounded above by the sum of degrees of its kernel and image for projection onto either factor. Degree adds on direct sums. These are facts about the bundle structure used here.

Apply the first rule to $`P\oplus Q\to1`$. All three cuts have height zero, including the strict level by closure. The resulting projectors respect the successive modifications by splitting of the sampled levels. At each threshold the optimizer objective on the direct sum has supremum the sum of the factor suprema, by separation in one direction and direct sums in the other. Project the greatest optimizer onto either factor. Both images attain their factor suprema, since projection preserves the rank identity with its kernel and separation bounds the objective. Their direct sum contains the optimizer and is optimal. Greatestness gives equality. Thus every chosen boundary splits.

On each bin the graded images of $`P,Q`$ remain complementary, since both boundaries split. At a countable dense set of thresholds this forces the two scores to be negatives almost surely in the output pair law. For a third surviving Gaussian state the pairings with these two images are at least the original pairings by contraction and norm preservation. Their sum is at most zero by superadditivity and opposition. The original sum is zero, so equality holds separately. This proves isometry on the specified apartment, in the weighted product when there are two groups. Section 27.4 gives height zero. Equivariance carries all the required gate relations. A twist now has its Gaussian family.

## 28.4 Conditioning could still change both factors

A fair bit has the same law as a half-and-half mixture of the two constant bits. Thus the total law alone cannot identify either component. Take a continuity threshold of $`U`$ giving a slice event $`E`$ of probability $`\theta>0`$. Fix a surviving Gaussian vector and a threshold with upper-tail probability $`b`$. Make $`r`$ copies of this vector on disjoint surviving coordinates, including the original. Section 28.2 gives a common law with $`U`$ and independence among the Gaussian copies before conditioning.

Write $`A_r`$ for the average of their upper-tail indicators. By invariance of $`U`$ under the permutations identifying the copies, each conditional probability given $`E`$ is the same value $`b_E`$. The first copy is unchanged as $`r`$ grows. Conditional Jensen gives
```math
\theta(b_E-b)^2\le
\mathbb E[{\bf1}_E(A_r-b)^2]\le
\mathbb E(A_r-b)^2=b(1-b)/r .
```
Thus $`b_E=b`$. The same proof works with the other event. For example, with $`\theta=1/4`$ and $`b=1/2`$ the first hundred copies bound the bias by $`1/10`$. To deduce zero we used infinitely many available coordinates, not independence conditional on $`E`$.

The norm of every image in each component now has its prescribed value. The embedding into the product preserves midpoints. In a weighted product the midpoint is the tuple of midpoints, so for the two images $`X,Y`$ and midpoint $`Z`$ in either component,
```math
d(X,Y)^2=2\|X\|^2+2\|Y\|^2-4\|Z\|^2 .
```
All three norms have already been recovered. Both components are models. The calculation established conditional independence for the specified Gaussian coordinates before we attempted the same assertion for general states.

## 28.5 The functional left by a twist

Let $`L=\lambda_D`$. In the graded system the images of $`L_i`$ are constant on each bin. Both choices of sign have limits in the output. Indeed the score laws converge with uniformly integrable squares since $`L_i\to L`$ in flag distance. A level selects whole bins whose aggregate height is at most the maximum width by Section 27.1. At continuity thresholds the limiting cuts are therefore realized with height zero. Left continuity supplies the rest. The positive choice is $`GL`$ by contraction.

Call the other limit $`V`$. Every output cut splits across the complementary levels of this pair, first on realized cuts because a whole bin is selected or omitted, then by discrepancy density. Thus the pair laws with any output state $`Z`$ differ by reflection of the first coordinate. Consequently $`\ell(Z)=\langle GL,Z\rangle`$ has negative $`\langle V,Z\rangle`$. Both are concave along geodesics, so $`\ell`$ is affine. The four-point estimate gives Lipschitz constant at most $`\|L\|`$. Exactness of pairing with the bin scores gives $`\ell(GX)=\langle L,X\rangle`$ by taking limits. In a slice put $`\ell=0`$.

Let $`Y=\lambda'_{GC}`$ for the tuple allowed in Section 27.5. In a twist, test support in its lower-bound form from Section 26.6 with $`GL`$ and $`V`$. They have zero height and $`\ell(GC_v)=0`$. Both $`\ell(Y)`$ and its negative are nonnegative, hence $`\ell(Y)=0`$.

## 28.6 The two inequalities carried to the next chapter

Output support and Section 27.5 imply
```math
\langle Y,GX\rangle\ge b_{C+D}(X)-\langle L,X\rangle .
```
At $`X=\lambda_C`$ use composition in the order $`C`$ then $`D`$ at the same prime or the lower bound on each extra local index at a different prime. Equality of support at $`\lambda_C`$ gives
```math
\begin{aligned}
r_C&=\langle Y,G\lambda_C\rangle-\|\lambda_C\|^2\\
&\ge\mathbb E_{v\ {\rm over\ the\ twisting\ prime}}
\langle D_v,\lambda_C\rangle-\langle L,\lambda_C\rangle .
\end{aligned}
```
For a slice the right side is zero. For a twist at $`p`$ add $`GL`$ to $`Y`$. Superadditivity cancels the last pairing in the bound with general $`X`$. At $`X=\lambda_{C+D}`$ obtain $`\langle Y+GL,GX\rangle\ge\|X\|^2`$. By Cauchy–Schwarz and norm preservation, $`\|X\|\le\|Y+GL\|`$, also valid for $`X=0`$. The cross term vanishes by $`\ell(Y)=0`$, so
```math
\|\lambda_{C+D}\|^2\le\|Y\|^2+\|L\|^2 .
```
Finally if $`D_v=tX`$ at $`q`$ with $`h(X)<\infty`$, Section 26.6 gives $`\|L\|\le t\|X\|`$ and $`\langle L,X\rangle\ge t\|X\|^2-h(X)`$. Hence $`d(L/t,X)^2\le 2h(X)/t`$. We will use both very small and very large $`t`$ for different purposes.

**Check the dependency.** The argument above uses reconstruction, the arithmetic splitting rules and geometry. It makes no extremal choice of model. Its conclusion concerns a weighted mixture in a slice except where we proved the individual Gaussian laws. Chapter 29 will force preservation component by component for a much larger class.

**Sources.** Compare [the Gaussian axioms and overlap](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L4392-L4538), [survival of the apartment](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10711-L10811) and [the two comparison inequalities](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L10670-L10710). [Vertical.lean](../../lean/Vertical.lean) checks the following rigidity step over the rationals.


```lean
theorem opposite_rigidity (a b x y : Rat) (flat : a+b = 0)
    (left : a ≤ x) (right : b ≤ y) (opp : x+y ≤ 0) :
    x = a ∧ y = b := by grind
```
