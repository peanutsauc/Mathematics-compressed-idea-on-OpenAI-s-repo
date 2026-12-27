# 4. Three ranks from one cubic field

## 4.1 The arithmetic question

We prove the concrete rank calculation used in paper V. The curves are
```math
\begin{aligned}
 E&:\ y^2+y=x^3+x^2-2x,\\
 F_0&:\ y^2=x^3-2x^2-8x-2,\\
 F_1&:\ y^2=x^3-4x^2-32x-16 .
\end{aligned}
```
The last two equations describe quadratic twists by $`-2`$ and $`-1`$. The second twist has been rescaled to keep the cubic integral. The subscript denotes the rank that we will prove.

**Theorem 4.1.** The rational ranks of $`(E,F_0,F_1)`$ are $`(2,0,1)`$. The two-primary part of the Tate–Shafarevich group of each is zero. This conclusion concerns the prime two only.

**Background used.** We use the chord-and-tangent group law, the long exact sequence in Galois cohomology, Kummer theory for the multiplicative group and Shapiro's lemma. In number fields we use factorization of ideals, the Minkowski class bound and Dirichlet's unit theorem. We also use Mordell–Weil finite generation and the local formal group theorem. These are classical prerequisites. No analytic rank assertion or BSD formula is used to calculate these three ranks.

**Strategy.** Place the three Selmer groups in the same space of square classes. The norm condition and the ring of integers leave at most four candidates. Two explicit rational points account for all four on $`E`$. Real signs remove two candidates on both twists. A point on $`F_1`$ realizes the remaining nontrivial candidate. A different local point at two fills the available local image for $`F_0`$, excluding that candidate. Only upper bounds on the Selmer groups require checking local restrictions. A global point has already passed every test.

## 4.2 Locating the common field

Put $`Y=y+1/2`$ on $`E`$. Then $`Y^2=f(x)`$ with $`f(x)=x^3+x^2-2x+1/4`$. For $`d=-2,-4`$ the cubics $`d^3 f(x/d)`$ are precisely the two displayed twist cubics. Over a field containing $`\sqrt d`$, send $`(x,Y)`$ to $`(dx,d\sqrt d\,Y)`$. The choices $`-4`$ and $`-1`$ are in the same rational square class.

Write $`\theta`$ for a root of
```math
P(t)=8f(t/2)=t^3+2t^2-8t+2,\qquad K=\mathbb Q(\theta).
```
The cubic is Eisenstein at two. Thus it is irreducible both over $`\mathbb Q`$ and over $`\mathbb Q_2`$. The corresponding roots $`\beta`$ for the three completed-square equations are $`\theta/2,-\theta,-2\theta`$. In particular none of the curves has a rational nonzero point of order two. Rescaling the coordinate by a nonzero rational does not change the Galois permutation of the three roots.

**Ring of integers.** The discriminant of a monic cubic $`t^3+at^2+bt+c`$ is
```math
a^2b^2-4b^3-4a^3c-27c^2+18abc .
```
Here it is $`1556=4\cdot389`$. The square of the index of $`\mathbb Z[\theta]`$ in $`\mathcal O_K`$ divides this discriminant. Only two can divide the index. At two normalize the extended valuation by $`v(\theta)=1`$. Total ramification gives $`v(2)=3`$. For $`a,b,c\in\mathbb Q_2`$, the terms $`a,b\theta,c\theta^2`$ when nonzero have valuations in distinct residue classes modulo three. Hence the lowest term cannot cancel. The sum is integral exactly when all three coefficients lie in $`\mathbb Z_2`$. Thus the index is also prime to two and $`\mathcal O_K=\mathbb Z[\theta]`$.

**Real places.** At the endpoints $`-5,-4,0,1,2`$ the values of $`P`$ are $`-33,2,2,-3,2`$. Its roots lie in $`(-5,-4),(0,1),(1,2)`$ in that order. We keep this ordering of embeddings fixed even for the negative twists.

## 4.3 Why the class group disappears

The Minkowski bound for a totally real cubic field of discriminant $`D`$ gives an integral ideal in each ideal class with norm at most
```math
\frac{3!}{3^3}\sqrt D=\frac29\sqrt{1556}<9 .
```
It is enough to show every prime ideal of norm below nine is principal. The underlying rational prime must be $`2,3,5`$ or $`7`$.

At two total ramification gives one prime of norm two. Since $`N(\theta)=-2`$, it is $`(\theta)`$. Modulo three one has $`P(t)=(t-1)(t^2+1)`$. The quadratic is irreducible and gives norm nine. The linear factor gives the prime $`(\theta-1)`$ since $`N(\theta-1)=-P(1)=3`$. At five and seven a prime of norm less than nine must have residue degree one. The lists of values of $`P`$ on the residues starting at zero are
```math
\begin{aligned}
p=5&:\quad 2,2,2,3,1,\\
p=7&:\quad 2,4,2,2,3,4,4 .
\end{aligned}
```
Neither has a zero. The use of reduction of $`P`$ is justified by the full ring computation. Thus every factor of a small representative is principal. The class group is trivial.

**Why a class group matters here.** Even valuations of $`\alpha\in K^\times`$ imply $`(\alpha)=\mathfrak a^2`$ for a fractional ideal $`\mathfrak a`$. This says that the class of $`\mathfrak a`$ is killed by two. It would be circular to take a generator without checking that class. In this field we may write $`\mathfrak a=(b)`$, so $`\alpha/b^2`$ is a unit. Triviality of the two-torsion in the class group would already have sufficed.

## 4.4 The exact sequence behind the rank count

For an elliptic curve $`C`$ over a number field $`k`$, multiplication by two is surjective over the algebraic closure. Its kernel is $`C[2]`$. The connecting map sends $`P`$ to the cocycle $`\sigma\mapsto\sigma Q-Q`$ for any $`2Q=P`$. A different half changes the cocycle by a coboundary. Exactness gives
```math
0\longrightarrow C(k)/2C(k)\longrightarrow H^1(k,C[2])
\longrightarrow H^1(k,C)[2]\longrightarrow0 .
```
Use the same sequence over each completion. Define $`\mathrm{Sel}_2(C/k)`$ as the classes in the middle whose restrictions lie in the local point images. Define $`\mathrm{Sha}(C/k)`$ as the kernel of the map from $`H^1(k,C)`$ to the product of the corresponding local groups.

**Lemma 4.2.** There is a short exact sequence
```math
0\longrightarrow C(k)/2C(k)\longrightarrow\mathrm{Sel}_2(C/k)
\longrightarrow\mathrm{Sha}(C/k)[2]\longrightarrow0 .
```
Indeed the middle classes map to locally trivial classes by the local exact sequences. Conversely any locally trivial two-torsion class lifts by global surjectivity. Its restrictions lie in the local point images by exactness. The kernel is unchanged from the global row.

For our three curves the finite torsion subgroup has no two-torsion. Doubling on this finite group is bijective, so the dimension over $`\mathbb F_2`$ of $`C(\mathbb Q)/2C(\mathbb Q)`$ is the rank. An upper bound of dimension $`m`$ on the Selmer group and $`m`$ independent rational Kummer classes force equality and the vanishing of $`\mathrm{Sha}[2]`$. Every nonzero element of order $`2^a`$ has a nonzero multiple of order two. This proves the asserted two-primary conclusion once the dimensions have been found. No finiteness assertion about the entire group is needed.

## 4.5 From halves to square classes

Write the completed equation $`Y^2=\prod_{i=1}^3(x-\beta_i)`$. Its three nonzero two-torsion points $`T_i=(\beta_i,0)`$ sum to the identity. Sending $`T_i`$ to the sign triple with a plus at $`i`$ and minuses elsewhere identifies $`C[2]`$ with the kernel of the product on the three sign coordinates. The Galois group permutes the coordinates. The product map splits by the diagonal, since $`\epsilon^3=\epsilon`$ for a sign.

Taking first cohomology of this split product, applying Shapiro's lemma to the permutation module and Kummer theory to the signs gives
```math
H^1(\mathbb Q,C[2])\simeq
\ker\left(K^\times/K^{\times2}\xrightarrow{N}
\mathbb Q^\times/\mathbb Q^{\times2}\right).
```
The product of the conjugate coordinates induces precisely the norm. The same construction over a local field uses the product algebra $`K\otimes\mathbb Q_v`$ and the product of its field norms.

**Lemma 4.3.** The class of a point $`P=(x,Y)`$ with $`Y\ne0`$ is $`[x-\beta]`$. We prove this identification because it is the step that makes signs and valuations usable.

Choose $`r_i^2=x-\beta_i`$ with $`r_1r_2r_3=-Y`$. Let $`s_1=\sum r_i`$ and $`s_2=\sum_{i<j}r_i r_j`$. On the line $`Y'=-Y-s_1t`$ at abscissa $`x+t`$, the curve equation minus the square of the line becomes
```math
\prod_i(t+r_i^2)-(-Y-s_1t)^2=t(t-s_2)^2 .
```
The linear coefficient is $`\sum_{i<j}r_i^2r_j^2-2Ys_1=s_2^2`$. The quadratic coefficient is $`\sum r_i^2-s_1^2=-2s_2`$. Thus the tangent point $`Q=(x+s_2,-Y-s_1s_2)`$ doubles to $`P`$ by the chord-and-tangent law, including the triple-intersection case.

## 4.6 Checking that the torsors agree

It remains to match translation of halves with the sign action. We have
```math
x(Q)-\beta_i=r_i^2+s_2=(r_i+r_j)(r_i+r_k).
```
Changing the signs of $`r_j,r_k`$ changes the right side to $`(r_i-r_j)(r_i-r_k)`$. The product of these expressions equals $`(\beta_i-\beta_j)(\beta_i-\beta_k)`$.

For translation by $`T_i`$, intersect the curve with the line through $`Q`$ and $`T_i`$. In the variable $`u=X-\beta_i`$ its equation is $`Y'=mu`$. Removing the root $`u=0`$ leaves
```math
(u+\beta_i-\beta_j)(u+\beta_i-\beta_k)-m^2u=0 .
```
The product of the remaining roots is exactly the preceding constant. Reflection does not change an abscissa. The sign-changed half and $`Q+T_i`$ therefore have the same abscissa. Both double to $`P`$ and cannot be each other's negatives, since $`P\ne-P`$. None of the factors $`r_i\pm r_j`$ vanishes because the roots are distinct.

We have an equivariant identification of the four choices of radicals of fixed product with the four halves. Forgetting the product constraint embeds the cocycle as the three square-root characters of $`x-\beta_i`$. This proves Lemma 4.3. The norm condition is visible directly, since $`\prod_i(x-\beta_i)=Y^2`$.

**Local representatives.** Over each completion the subgroup of doubles is open. This follows from the local inverse function theorem at the identity in characteristic zero. Each coset contains infinitely many points. We may therefore avoid infinity and the finitely many points with $`Y=0`$ when applying the formula locally. This precaution is necessary even though there is no global rational two-torsion.

## 4.7 Why every finite valuation is even

Let $`[\alpha]`$ satisfy the Selmer conditions. For a rational prime $`p`$ choose a local point representative as in Lemma 4.3. Multiplication by a local square preserves each valuation modulo two. We check the parity of $`x-\beta`$ in every component of $`K\otimes\mathbb Q_p`$.

**At two.** There is one prime and its residue degree is one. Since
```math
v_p(N\alpha)=\sum_{\mathfrak p\mid p} f_{\mathfrak p}\,v_{\mathfrak p}(\alpha),
```
the square norm forces its valuation to be even. The coefficient in this formula is the residue degree, not the ramification index. This distinction avoids having to analyze the half-integral $`\beta`$ at two.

**At odd primes with integral $`x`$.** In all three equations the generator $`\beta`$ differs from $`\theta`$ by multiplication by a $`p`$-adic unit. Thus $`\mathcal O_K\otimes\mathbb Z_p=\mathbb Z_p[\beta]`$. If a prime divides $`x-\beta`$, reduction sends $`\beta`$ to the specified residue of $`x`$ in $`\mathbb F_p`$. There is at most one such prime because evaluation at that residue has a unique kernel. Its residue field is $`\mathbb F_p`$. This works even at the ramified prime $`389`$ where a repeated factor may occur. All other valuations are zero and the norm forces the remaining one to be even.

**At odd primes with nonintegral $`x`$.** The cubic is monic with integral coefficients. The leading term has strictly lowest valuation. Thus $`2v_p(Y)=3v_p(x)`$, making $`v_p(x)`$ even. The valuation of $`x-\beta`$ above $`p`$ equals the ramification index times this even number because $`\beta`$ is integral.

Section 4.3 now supplies a unit representative. Being a rational square and a unit, its norm is $`+1`$. By Dirichlet's theorem the full unit group is $`\{\pm1\}\times\mathbb Z^2`$. Its square quotient has order eight. Norm sign is onto because $`N(-1)=-1`$. Its kernel has order four. A unit square in $`K`$ has a unit square root by valuations. Hence these four classes give a common global upper bound for all three Selmer groups.

## 4.8 Two independent classes on the original curve

Take $`P=(0,0)`$ and $`Q=(1,0)`$ on the uncompleted model of $`E`$. Their completed ordinates are $`1/2`$. The signs of $`-\theta/2`$ are $`(+,-,-)`$ in our fixed embedding order. Those of $`1-\theta/2`$ are $`(+,+,+)`$. A square of a nonzero field element is positive under every real embedding. This separates $`P`$ from both the trivial class and the class of $`Q`$.

The sign test cannot separate $`Q`$ from the identity. For that, multiply its representative by the square $`\theta^2`$ and use $`P(\theta)=0`$, with $`P(t)`$ now denoting the cubic polynomial of Section 4.2. The resulting representative is
```math
u=(1-\theta/2)\theta^2=1+2\theta^2-4\theta .
```
Its norm is $`f(1)N(\theta)^2=(1/4)4=1`$ and it is integral. At two, $`v(2\theta^2)=5`$ whereas $`v(4\theta)=7`$. Thus $`v(u-1)=5`$.

**Lemma 4.4.** A unit square in this local field cannot differ from one by an element of valuation five.

**Proof.** The residue field has two elements, so a square root must be $`1+t`$ with $`v(t)\ge1`$, or exactly one. For finite $`m=v(t)`$ the difference is $`2t+t^2`$. If $`m<3`$ the two valuations are $`3+m`$ and $`2m`$ and the second is strictly smaller. The resulting values are two and four. If $`m\ge3`$ both terms have valuation at least six. Cancellation can only increase the valuation. The case $`t=0`$ gives difference zero.

Hence $`u`$ is a nonsquare. The two rational classes span four distinct elements, attaining the upper bound. Lemma 4.2 proves rank two and vanishing at two for $`E`$. It also follows that $`P,Q`$ span a subgroup of odd index modulo torsion. To conclude that their index is one would require information at odd primes.

## 4.9 Why the twists separate

All four candidate classes are now known. Two have signs $`(+,-,-)`$ and two have signs $`(+,+,+)`$. For either negative twist the values of $`x-\beta_i`$ increase in the fixed order of the embeddings. Their signs cannot go from positive to negative. Only $`1`$ and $`[u]`$ remain.

**The rank-one twist.** The point $`(13,33)`$ lies on $`F_1`$ since $`13^3-4\cdot13^2-32\cdot13-16=1089`$. Its Kummer representative is $`13+2\theta`$. Direct reduction modulo the cubic gives
```math
13+2\theta=(1-\theta/2)(2\theta^2+7\theta-6)^2 .
```
The representative is in the class of $`u`$. This rational point attains the one-dimensional upper bound on $`F_1`$.

**The rank-zero twist.** The curve $`F_0`$ has a local point $`(5,\sqrt{33})`$ at two. The cubic at five is $`125-50-40-2=33`$. To justify the square root, start with any odd solution modulo eight and suppose an odd $`a`$ solves the congruence modulo $`2^n`$, $`n\ge3`$. Changing $`a`$ to $`a+2^{n-1}`$ changes its square by $`2^na`$ modulo $`2^{n+1}`$. Choose the correction that solves the next congruence. The successive changes tend to zero in $`\mathbb Q_2`$ and give a Cauchy sequence with square limit $`33`$.

This point has representative $`5+\theta`$, which reduces to $`1+\theta`$ modulo $`\theta^2`$. Every unit square reduces to $`1`$ there by the computation in Lemma 4.4. The same is true of $`u`$. Therefore $`[5+\theta]`$ is nontrivial and is different from $`[u]`$ locally. The existence of one different class excludes $`[u]`$ only if the local image has size two. We prove that next.

## 4.10 Local index and conclusion

**Lemma 4.5.** For an elliptic curve $`C/\mathbb Q_2`$,
```math
[C(\mathbb Q_2):2C(\mathbb Q_2)]=2\,\# C[2](\mathbb Q_2).
```

**Proof.** Write $`G=C(\mathbb Q_2)`$. The local formal group theorem gives an open subgroup $`U`$ isomorphic to the additive group $`\mathbb Z_2`$. Compactness of $`G`$ makes $`H=G/U`$ finite. Apply multiplication by two to the short exact sequence and take kernels and cokernels. Since $`U[2]=0`$, the snake sequence reads
```math
0\to G[2]\to H[2]\to U/2U\to G/2G\to H/2H\to0.
```
For a finite group the kernel and cokernel of the doubling endomorphism have equal size by counting its image. Alternating the orders in the exact sequence therefore gives $`\#(G/2G)=\#G[2]\cdot\#(U/2U)`$. The last factor is two.

Since the cubic defining the roots of $`F_0`$ is irreducible over $`\mathbb Q_2`$, the local two-torsion consists of the identity alone. The local image has order two. It is exhausted by the identity and $`[5+\theta]`$. In particular $`[u]`$ cannot belong to it. Here the previous proof that $`u`$ is nonsquare locally is essential. A globally nontrivial class can become the identity locally.

The upper and lower bounds now meet on all three curves. By Lemma 4.2 their ranks are $`2,0,1`$ and each two-primary Tate–Shafarevich group vanishes. This completes Theorem 4.1.

## 4.11 What changes when the class group survives?

For a totally real cubic field $`K`$, write $`V`$ for the square classes of positive norm with even valuation at every finite prime. Positive norm allows a pair of negative real embeddings. Let $`U^+`$ denote the units of positive norm, and $`U`$ all units. The sign convention matters for the first term below.

**Proposition 4.6.** There is a short exact sequence of vector spaces over $`\mathbb F_2`$
```math
0\longrightarrow U^+/U^2\longrightarrow V
 \longrightarrow {\rm Cl}(K)[2]\longrightarrow 0.
```

**Proof.** Write $`(a)=\mathfrak a^2`$ using evenness of all valuations and uniqueness of fractional ideal factorization. Send the class of $`a`$ to $`[\mathfrak a]`$. Multiplying $`a`$ by a square multiplies $`\mathfrak a`$ by a principal ideal. The image is killed by two. If $`\mathfrak a=(b)`$, then $`a/b^2`$ is a unit of positive norm. Two such representatives agree in $`V`$ precisely when their quotient is the square of a unit, since an element whose square is a unit has all finite valuations zero. This proves exactness at the first two terms.

Conversely, take any class killed by two. For a representative $`\mathfrak a`$ choose a generator $`a`$ of $`\mathfrak a^2`$. Replacing $`a`$ by $`-a`$ reverses the sign of the norm because the degree is odd. The choice with positive norm gives a preimage.

Dirichlet's theorem gives $`\dim U/U^2=3`$. The norm sign is onto, witnessed by $`-1`$, hence $`\dim V=2+\dim {\rm Cl}(K)[2]`$. In a descent with the same square-class injection and parity argument this bounds the Selmer dimension before further local tests. Odd class number suffices to recover the bound two. If a bad prime permits odd valuations, even this enlarged bound needs a new argument. That is why Section 4.7 had to treat the bad primes explicitly.

**Stop and audit.** We have computed algebraic ranks. To cancel analytic orders of vanishing, one still needs the rank comparison theorem. The result about two-primary torsion neither proves finiteness at odd primes nor supplies the order of the whole group. Keeping these distinctions is necessary for the coefficient calculation.
