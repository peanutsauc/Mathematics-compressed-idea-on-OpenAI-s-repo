# 2. From independent tensor factors to a square-root error

[Guide](README.md) · [Previous — The crossing tensor](Crossing.md) · [Next — Three uses of shtuka](Shtukas.md)

**Question.** In this construction, where does the exponent $`1/2`$ actually appear? One can point to a line in an estimate, check its algebra, then ask which geometric results made that estimate available. Start at §2.5 if the analytic question is your main interest.

## 2.1 A world in which independence is explicit

In the [tensor axioms](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/TensorSubobjectAxioms.lean#L8-L31) a site is a real number used as a label. Permutations of sites act on subobjects. The statement $`X`$ is `On` $`S`$ means there exists a **countable** $`T\subseteq S`$ such that every permutation fixing $`T`$ pointwise fixes $`X`$. Each subobject has some such support. The definition does not require a least support.

For $`X`$ on $`S`$ and $`Y`$ on its complement, rank is multiplicative. For bundles with divisor data $`D,E`$ the [world laws](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/TensorSubobjectAxioms.lean#L92-L105) also give
```math
r(X\otimes Y)=r(X)r(Y),\qquad
d_{D\boxplus E}(X\otimes Y)=r(Y)d_D(X)+r(X)d_E(Y),
\quad (D\boxplus E)_{ij}=D_i+E_j .
```
Divide by positive product rank to add mean slopes. This says nothing yet about the **largest** slope inside a quotient.

To see why the support hypotheses matter, consider a probability space with two fair bits. The event that bit one is zero has mass $`1/2`$. Intersect it with the corresponding event for bit two and the result has mass $`1/4`$. Intersect it with itself and the answer is $`1/2`$. This is a model for the independence calculation only. [Swaps](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/FactorExchange.lean#L6-L9) have a different quantifier. Given a protected countable set fixed pointwise, a permutation, one subobject and a tolerance, an additive equivalence with a permitted graph off the protected set approximates that permutation on that object. One may not exchange this for a single implementation valid simultaneously for every object and tolerance.

**Degree.** A divisor is in a real vector lattice of functions. Its degree $`\partial`$ is a positive linear functional. For a bundle $`X`$, put $`d_D(X)=\operatorname{vol}_D(X)-\operatorname{ht}(X)`$. Adding a common divisor $`V`$ to all coordinates adds $`r(X)\partial V`$. For an integral matrix $`f`$ the [exactness inequality](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/TensorSubobjectAxioms.lean#L33-L64) is
```math
d_D(X)\le d_D(X\cap\ker f)+d_E(fX).
```
Here integrality means that output $`k`$ vanishes on every integer input zero at all permitted indices $`i`$ with $`D_i\le E_k`$. The inequality has a direction, so replacing it by additivity would lose information.

**The corner test.** Write $`X'\le X`$, $`Y'\le Y`$ with the same separation of supports. Set
```math
B=(X'\otimes Y)\vee(X\otimes Y').
```
The degree of the join is the sum of the two degrees less the degree of $`X'\otimes Y'`$. Expand with the product formula to get
```math
d(X\otimes Y)-d(B)
=(r_Y-r_{Y'})(d_X-d_{X'})+(r_X-r_{X'})(d_Y-d_{Y'}).
```
Suppose every intermediate bundle from $`X'`$ to $`X`$ has degree increment bounded by $`a`$ times its rank increment, and likewise with $`b`$ for the second interval. The `slopes_tens` field controls **every** intermediate bundle between $`B`$ and $`X\otimes Y`$ with bound $`a+b`$. The expansion just made checked only the upper endpoint. For example, weights $`4,-2`$ have mean 1 but a one-element subset has mean 4. This explains why [the slope predicate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/TensorSubobjectAxioms.lean#L75-L82) quantifies over intermediate objects.

A separate [packing axiom](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/TensorSubobjectAxioms.lean#L86-L98) supplies a height-zero graph from a finite power of a suitable subobject onto the top one-coordinate object, functional and injective. It lets the arity change without an extra height term. Compare the independent-factor bookkeeping in [the tensor geometry notes](../atg/height.md) and [vertical flags](../../textbook/deep/Vertical.md). The comparison concerns operations. It supplies no equivalence of the two theories.

## 2.2 What a code measures

A [flow](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Flow/Defs.lean#L7-L22) is a group $`Z`$ with a proper bi-invariant metric, a 1-Lipschitz additive position $`t:Z\to\mathbb R`$ with compact kernel, and a central isometric homomorphic section of $`t`$. Write $`E(z)=e^{t(z)}`$. The source predicate [Lie](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Flow/Defs.lean#L93-L95) requires a neighborhood of 1 containing no nontrivial subgroup. Commutativity is a separate hypothesis.

The section $`s`$ gives a useful decomposition. Every $`z`$ is uniquely $`k\,s(t(z))`$ with $`k=z\,s(-t(z))`$ in the compact kernel. Centrality makes this a group product. Thus the real coordinate measures growth while a compact component can record distinctions invisible to growth.

A [prime system](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/Code.lean#L9-L23) has classes $`\pi_p`$ of positive position $`t_p`$ tending to infinity off finite sets. It requires, for each continuous compactly supported $`f`$,
```math
\sum_p \frac{t_p}{E(\pi_p)} f(\pi_p z^{-1})\ \longrightarrow\ \int_Z f
\qquad(t(z)\to\infty).
```
Independence is an extra condition. If $`\pi_p^m=\pi_q^n`$ for natural exponents with $`m>0`$, then $`p=q`$. Each prime also gets a nonnegative divisor $`D_p`$ of degree one, disjoint in the lattice from every other prime divisor.

To measure a congruence, [take a graph](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/TensorSubobjectAxioms.lean#L80-L82). Put
```math
\ell_V(f,X)=-\operatorname{vol}_{(0,-V)}(\operatorname{graph}(f|_X)),\qquad
\delta_V(X,Y)=\frac{2\ell_V(+ ,X\times Y)}{\partial V}-r(X)-r(Y).
```
We use positive divisor degree. This is `distAt`. The ordinary distance that defines uniform continuity is a separate input. The graph construction is why a volume axiom can be relevant to a prime congruence.

## 2.3 Four quantifiers that determine the construction

A [Code](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/Code.lean#L25-L39) is a nonconstant uniformly continuous family $`A:Z\to L.\mathrm{Sub}(\mathrm{Unit})`$ of bundles with height $`\le C E(z)`$ and the following congruence. Write $`V(h,z,p)=hE(z)t_pD_p`$ and let $`\forall^*p`$ mean outside a finite set.
```math
\forall\epsilon>0\ \exists h>0\ \forall^*p\ \forall z,\qquad
\delta_{V(h,z,p)}(A(z\pi_p),A(z))\le\epsilon .
```
Two additional properties are essential.

* **Lipschitz.** There is a single $`C`$ such that for every $`h>0`$, for cofinitely many $`p`$, for **all** $`z`$ and **all** integers $`j\ge1`$, the distance at that same $`V(h,z,p)`$ between $`A(z\pi_p^j)`$ and $`A(z)`$ is at most $`Ch`$.
* **Faithful.** If $`t(u)=0`$ and $`A(zu)=A(z)`$ for every $`z`$, then $`u=1`$.

The first bound implies the basic congruence by taking $`h=\epsilon/(1+|C|)`$ and $`j=1`$. Iterating a one-step bound would change the depth by a factor $`E(\pi_p)`$ on the next step. Even a toy model with a fixed metric fails to give a uniform iterate estimate. On a cycle of $`2n`$ sites, translate a block of $`n`$ ones by one position. Its normalized Hamming displacement is $`1/n`$. Translation by $`n`$ has displacement one. This example tests the quantifiers and has no escaping primes.

The second property is stronger than nonconstancy. A family depending only on position can vary with $`t`$ while ignoring every compact translation. It fails faithfulness if the kernel is nontrivial.

## 2.4 What produces the code, and what consumes it?

1. [Large matrices](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/ChargedBits/LargeMatrices.lean#L80-L97) use admissible sequences of matrices of size $`n!`$. Their actions are insensitive to eventual equality. Their graphs live on one site and acquire degree zero under the stated size bound and divisor twist.
2. [Theta.exists_code](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/Main.lean#L14-L23) takes matrices, charges, a nonzero level and an indexing of degree-one places. It constructs bubbles, uses separation by marks, chooses scaling factors and takes a model ultralimit. The output includes a possibly **different world**, a quotient map $`q`$ from idèle classes and a code. It records $`\ker q\subseteq U(K,N)`$.
3. For a character $`\chi`$, choose a level with $`U(K,N)\subseteq\ker\chi`$. Then $`\chi'(q(u))=\chi(u)`$ is well-defined since equal images have quotient in $`\ker q`$. [enough_codes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/Main.lean#L33-L49) supplies the continuous factorization and prime independence. The level can depend on $`\chi`$.
4. The [code-to-curve instance](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/CodesAndCurves/Main.lean#L42-L55) uses windows, a limit, inheritance of distance estimates, a Riemann–Roch input and sections. [The next instance](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Main.lean#L7-L15) requests both `CodesGiveCurves` and `CurvesHaveGraphs`. The [assembly file](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Assembly/RiemannHypothesis.lean#L12-L18) supplies the initial models from the seed and supplies graph data by typeclass inference. These are substantial dependencies hidden by a short call to `Theta.weilBound`.

One can inspect the graph requirements directly in [the expanded Theorem B](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Assembly/CurveTheorems.lean#L76-L92). The selected reading path below follows the orbit inequality used by the instance. It does not assume that Theorem B is itself a direct premise of that instance.

## 2.5 Two sources of the exponent one half

For a nonnegative continuous bump $`\psi`$ of compact support write $`\mu=\int\psi>0`$ and
```math
f(u)=\int E(\sigma)\psi(\sigma)\psi(\sigma u)\,d\sigma .
```
The [target](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Defs/Code.lean#L41-L49) asks for such a bump inside **each** neighborhood of the identity, balanced by $`\int E\psi=\mu`$, with
```math
\sum_p t_p f(\pi_p z^{-1})\le \mu^2 X+C\sqrt X,\qquad X=E(z)
```
eventually. This is a one-sided estimate for selected tests.

**First mechanism — balance two costs.** [The geometric calculation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Bezout.lean#L65-L80) uses two separated translates with relative amplitude $`h`$ and a common normalization $`1/((1+h)\mu)`$. In [crossings_of_bezout](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Integrals.lean#L103-L125) the upper side of the resulting estimate is
```math
B(h)=(1+h)\mu^2+D+hX((1+h)\mu^2+Dh).
```
The correlation on the lower side has a factor $`h`$. Divide through, keeping the lower-side loss for the moment.
```math
B(h)/h=\mu^2 X+2\mu^2+(\mu^2+D)(h^{-1}+hX).
```
At $`h=X^{-1/2}`$ the parenthesis is $`2\sqrt X`$. This is its minimum since $`h^{-1}+hX-2\sqrt X=(h^{-1/2}-\sqrt{hX})^2`$. For $`X\ge1`$ the constant can be absorbed into a square-root error. This algebra explains the choice of scale given the geometric estimate.

There is a catch. The [crossing bound](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/WeilInequality.lean#L15-L27) subtracts $`C/\sqrt X`$ **inside** each contributing summand before multiplying by the period length. An unbounded number of errors cannot just be dropped. For relevant periods $`\tau_\gamma`$ an auxiliary compact-window estimate gives $`\sum_\gamma t(\tau_\gamma)\le D'X`$. Restoring the losses costs at most $`CD'\sqrt X`$. See [the explicit multiplication](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/WeilInequality.lean#L137-L146).

**Second mechanism — count proper powers.** [Periodic points](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/Theorems.lean#L10-L23) initially yield $`\pi_p=\tau_\gamma^k`$, with $`t(\tau_\gamma)>1`$, for cofinitely many primes. If two prime classes are powers of one period, take cross powers. Independence forces the primes to agree. Thus choosing one period per prime is injective.

If $`t_p\le L`$ and $`k\ge2`$, then $`t(\tau_\gamma)\le L/2`$. The [orbit count and sparsity argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/WeilInequality.lean#L159-L195) bounds the number of such periods by a constant times $`e^{L/2}/L`$ for large $`L`$. In a window about $`t(z)`$, multiply by the largest possible prime weight $`O(L)`$ and a bound for $`f`$. This is again $`O(\sqrt X)`$. The [final split](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Orbits/WeilInequality.lean#L196-L207) adds the orbit bound for the first powers and the sparse contribution for the rest. The two appearances of $`1/2`$ have different proofs.

## 2.6 How a one-sided estimate can constrain a complex zero

**Normalization.** Change variables $`v=\sigma u`$. Multiplicativity of $`E`$ and Haar invariance give
```math
\int E(u)f(u)\,du
=\int\psi(\sigma)\,d\sigma\int E(v)\psi(v)\,dv=\mu^2.
```
The balance condition is used in the last equality. If both factors of the integrand are nonzero, $`u`$ belongs to a quotient of two points in the support of $`\psi`$. Shrink that support so that $`|\chi'(u)-1|`$ and $`|t(u)|`$ are small there. The [pullback proof](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Theta/WeilInequality.lean#L9-L50) also checks normalization of measure on the quotient. Compare the resulting [Hecke test](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Hecke/Defs.lean#L12-L15).

**Positivity.** On idèle classes, write $`P_f`$ for the weighted prime sum. [Enlarge the error constant](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Hecke/WeilInequality.lean#L11-L43) to make
```math
H(z)=E(z)\int E f+C E(z)^{1/2}-P_f(z)\ge0
```
everywhere. The proof uses small support and the finite set of primes of bounded norm. This transforms an upper bound into a nonnegative function to which a convergence theorem can apply.

**Analytic input.** [The transform computation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Hecke/WeilInequality.lean#L96-L122) identifies the residues of the Laplace transform of $`\chi H`$ on the nonnegative half. In the open strip $`1/2<\Re s<1`$ the main polar term disappears, leaving the negative product of a Mellin multiplier and the prime-series residue. For the trivial character, the argument needs absence of real residues in the strip to establish convergence of the positive slack. For a unitary twist absolute convergence then follows from $`|\chi|=1`$. Analyticity at $`s`$ forces that product to vanish.

Why is the multiplier nonzero? For the given $`s`$, continuity ensures $`\Re(e^{s t(u)}\chi(u)^{-1})>0`$ near $`(\chi(u),t(u))=(1,0)`$. Choose the nonzero nonnegative test there. Its Mellin integral has strictly positive real part. This is exactly the [choice made after fixing the candidate pole](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Hecke/WeilInequality.lean#L126-L135). A fixed arbitrary test could have a zero in its transform.

**The real input for the rational field.** For $`\Re s>1`$ integrate on the intervals $`(\log(2n+1),\log(2n+2)]`$ to get
```math
s\sum_{n\ge0}\int_{\log(2n+1)}^{\log(2n+2)} e^{-sx}\,dx
=(1-2^{1-s})\zeta(s).
```
The integral continues to $`\Re s>0`$ and is positive for positive real $`s`$. On $`0<s<1`$ the factor $`1-2^{1-s}`$ is negative. This rules out real zeros there. [The source](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Hecke/Zeta.lean#L53-L84) works with the pole-cleared function. The [residue criterion](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Hecke/Poles.lean#L89-L91), [trivial character specialization](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Hecke/Main.lean#L14-L18) and [functional equation step](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Hecke/Zeta.lean#L33-L50) then explain the last line of [Main.riemann](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/RiemannHypothesisAndCodes.lean#L7-L17).

**Scope.** This reconstructs the organization of the submitted proof and derives selected estimates. The geometric Bézout input, construction of the world, analytic continuation and the positive-transform convergence theorem are among the major inputs left to the cited development. The occurrence of `Main.riemann` at the end of [the bundled result](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L132-L137) covers its classical zeta conjunct. The same bundle contains further claims about automorphic pairs with different dependencies.

**Exercise.** Replace the term $`hX`$ in the divided error by $`h^2X`$. Balance the terms, then explain why the sparse-prime estimate would still matter.

**Solution.** The balancing scale is $`X^{-1/3}`$, giving order $`X^{1/3}`$. Minimizing exactly changes the scale by $`2^{-1/3}`$. The proper-power argument still gives only a square-root estimate. Improving one of the two bounds alone cannot improve the resulting upper bound.

[Next — Three uses of shtuka](Shtukas.md)
