# 15. What finite descent leaves open

## 15.1 A question to settle before reading further

Suppose you can compute the $`n`$-Selmer group of an elliptic curve for every positive integer $`n`$. Each output is finite. Which single statement about these outputs would suffice to deduce that the Tate–Shafarevich group is finite? Would a bound on the dimension of every first descent suffice?

Here is a reason this question comes before the determinant calculation of Chapter 13. The leading coefficient has a factor given by the order of a group. Proving a formula separately for each visible finite layer could still miss classes at arbitrarily great depth. We will first derive the exact obstruction. In Chapters 16–18 we then reconstruct two opposing estimates from the finiteness manuscript. Chapter 19 specifies the arithmetic and geometric results one still has to supply for that argument.

Fix a number field $`F`$, an elliptic curve $`E/F`$ and an algebraic closure. We write $`H^1(F,E)`$ for continuous Galois cohomology on geometric points with the discrete topology. A torsor is a variety with an action of $`E`$ which becomes simply transitive after base change to the algebraic closure. A geometric origin $`t`$ gives the cocycle $`\sigma\mapsto \sigma t-t`$. Translation of the origin changes this cocycle by a coboundary. Use the classification of torsors by $`H^1`$ throughout. Put
```math
\mathcal S=\ker\left(H^1(F,E)\longrightarrow\prod_v H^1(F_v,E)\right).
```
The kernel consists of torsors admitting an origin over every completion. The period is the order of a class in this group. Each torsor has a point over some finite extension $`L`$ because a geometric point has finitely many algebraic coordinates. Its restriction vanishes. The restriction–corestriction identity kills the class by $`[L:F]`$. In particular $`\mathcal S`$ is torsion. This argument gives a degree for each torsor individually.

## 15.2 Finiteness at a fixed level

**Proposition.** For each $`n\ge1`$, there is an exact sequence
```math
0\longrightarrow E(F)/nE(F)\xrightarrow{\partial_n}
\mathrm{Sel}_n(E/F)\xrightarrow{\pi_n}\mathcal S[n]\longrightarrow0
```
of finite groups. The proof uses the finiteness theorems for number fields and the Kummer sequence. It requires no conjecture about special values.

**Exactness.** Multiplication by $`n`$ is surjective on geometric points. Lift $`P`$ to $`Q`$ with $`nQ=P`$. The cocycle $`\sigma Q-Q`$ has values in $`E[n]`$, and changing $`Q`$ changes only its cohomology representative. A trivial class allows one to adjust $`Q`$ by a torsion point to make it rational. The long exact sequence therefore identifies the cokernel of this injection in $`H^1(F,E[n])`$ with $`H^1(F,E)[n]`$. Impose the condition that every local restriction belong to the local image of $`\partial_n`$. This defines the middle term. Local exactness says precisely that the image in $`H^1(F,E)`$ vanishes locally. Thus every lift of a locally trivial class of order dividing $`n`$ satisfies the condition.

**Control of ramification.** Take $`S`$ to contain the archimedean places, bad reduction places and places dividing $`n`$. At $`v`$ outside $`S`$, properness extends a local point to the good integral model. The inverse image under multiplication by $`n`$ is finite étale over the valuation ring. Over the strict henselization it has a section. We may therefore choose the division point over the maximal unramified extension. The local class restricts to zero on inertia. The same finite étale argument applied to the zero section shows that inertia acts trivially on $`E[n]`$ there.

Choose a finite Galois extension $`L/F`$ trivializing $`E[n]`$ and enlarge $`S`$ by its ramification. Restriction to $`L`$ now gives a homomorphism into the finite group $`E[n]`$. Its kernel cuts out an extension of $`L`$ of degree at most $`n^2`$, unramified away from places above $`S`$. Only finitely many such fields occur. Indeed local fields have finitely many extensions of bounded degree up to isomorphism, so the local discriminant exponents at the exceptional finite places are bounded. Apply Hermite–Minkowski and count the finitely many embeddings of each field. For each field there are finitely many homomorphisms out of its finite Galois group. Inflation–restriction bounds the kernel of restriction by the finite group $`H^1(\mathrm{Gal}(L/F),E[n])`$. This proves the proposition.

**Where to check the imports.** The Galois and Kummer arguments are the weak Mordell–Weil and descent material in Silverman, The Arithmetic of Elliptic Curves, Chapter VIII. The separate input on extensions of local fields is the bounded-degree finiteness theorem for finite extensions of a finite extension of $`\mathbb Q_p`$. A bound on the set of ramified primes alone would leave a gap in the discriminant argument.

## 15.3 How much of a Selmer group survives?

Consider levels $`m`$ and $`mh`$. The map down on coefficients is multiplication by $`h`$ from $`E[mh]`$ to $`E[m]`$. On points it sends $`P`$ modulo $`mh`$ to $`P`$ modulo $`m`$ since $`hQ`$ is an $`m`$-division point of $`P`$. On the right of the exact sequence it acts by $`h`$. Hence
```math
\mathrm{im}(\mathrm{Sel}_{mh}\to\mathrm{Sel}_m)
=\pi_m^{-1}\big(h\mathcal S[mh]\big)
=\pi_m^{-1}\big((h\mathcal S)[m]\big).
```
For the nontrivial inclusion, suppose $`\pi_m(s)=h\beta`$ with $`mh\beta=0`$. Lift $`\beta`$ to a higher Selmer class $`t`$. Its image below differs from $`s`$ by a Kummer class of a point $`P`$. Subtract the higher Kummer class of that same point, with the sign chosen to remove the difference. This proves the first equality. For the second, $`m(h\beta)=0`$ is precisely the condition $`mh\beta=0`$.

**Calculation.** Suppose the $`\ell`$-primary part is finite, with cyclic exponents $`a_1,\ldots,a_d`$ so the orders are $`\ell^{a_i}`$. Take $`m=\ell^u`$, $`h=\ell^v`$. The base-$`\ell`$ logarithm of the size of the surviving image modulo points equals
```math
\sum_i\min\{u,\max(0,a_i-v)\}.
```
Multiplication by $`\ell^v`$ shortens each cyclic group by $`v`$ steps down to zero. Taking the subgroup killed by $`\ell^u`$ retains at most $`u`$ steps. With $`(a_i)=(3,3,1,1)`$ and $`u=2`$, the answers for $`v=0,1,2,3`$ are $`6,4,2,0`$. These are lengths. A length of two means $`\ell^2`$ surviving classes including zero.

**Two false proofs.** In $`\mathbb Q_\ell/\mathbb Z_\ell`$, each fixed torsion layer is finite, yet multiplication by any power of $`\ell`$ is surjective. A class can survive all lifts. In $`\bigoplus_{\ell}\mathbb Z/\ell\mathbb Z`$, every primary part dies in one step and there are still infinitely many classes. Doubling each example even makes each finite torsion layer have square order. These are tests of the group-theoretic inference. No realization as the group of a curve is claimed.

**Criterion.** Finiteness is equivalent to a uniform bound on periods. If every period is at most $`b`$, the least common multiple of $`1,\ldots,b`$ kills the group and the fixed-level proposition applies. Conversely a finite group has bounded exponent. Equivalently, the indices of the images of points in the Selmer groups are uniformly bounded. Indeed any finite set of classes lies in a single torsion layer by taking a common multiple. An infinite group would give sets of arbitrarily large finite size.

Even a fixed finite extension cannot remove an infinite group by restriction. Its kernel is killed by the degree and is finite by the proposition. Local triviality persists over the extension, so the image is still infinite. For elliptic curves the geometric simplicity and principal polarization needed in the manuscript are already available. This observation avoids the general reduction for higher-dimensional abelian varieties.

## 15.4 Engineering many large periods at once

Assume infinitude and pick $`\xi`$ of period $`M`$ arbitrarily large. A packing argument will choose two vertices after we have prepared our arithmetic data. Preparing only one large torsor would give no control over their difference. What family survives every possible choice?

Number coordinates from zero. At coordinate $`a`$ take a torsor for $`2^a\xi`$. An origin with displacement cocycle $`c_\sigma`$ can be chosen so that $`Mc_\sigma=0`$ identically. Initially $`Mc_\sigma=\sigma P-P`$ for a geometric point $`P`$. Choose $`Q`$ with $`MQ=P`$ and replace the origin by $`t-Q`$. Local origins exist independently at every place. For a signed word $`e`$ push the product torsor out along $`(P_a)\mapsto\sum_a e_aP_a`$. In cocycles this adds displacements with their signs and induces the local origins. Its class is $`c_e\xi`$ where
```math
e=i-j,\quad i,j\in\{0,1\}^m,\qquad c_e=\sum_{a=0}^{m-1}e_a2^a .
```
Every signed word occurs by taking its positive and negative parts. If $`i\ne j`$, division by the lowest power of two with nonzero digit leaves an odd integer. Also $`|c_e|\le2^m-1`$. Distinct signed words may have the same coefficient. The words $`(1,0)`$ and $`(-1,1)`$ both give one. Only separation from zero matters.

Write $`M=g_0M'`$ and $`c_e=g_0c'`$ with $`g_0=\gcd(M,|c_e|)`$. The condition $`M\mid n c_e`$ reduces to $`M'\mid n`$ by coprimality. Consequently
```math
\mathrm{ord}(c_e\xi)=M/g_0\ \ge M/|c_e|>M/2^m.
```
For $`M=60`$ and $`m=3`$, the coefficient six gives order ten. Claiming that the order must stay sixty would require an extra coprimality condition.

## 15.5 Balancing two incompatible requests

The geometry needs an enormous cube. The arithmetic requires that its longest difference consume little of the original log period. The [parameter choice and torsors](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L3414-L3451) use a prime with $`P=\log p\sim(\log M)^{1/102}`$ and $`m=\lfloor P^{100}\rfloor`$. The existence of a prime satisfying all the additional arithmetic requirements is a separate input. Then uniformly for all nonzero words
```math
\log\mathrm{ord}(c_e\xi)>\log M-m\log2=(1-o(1))P^{102}.
```
Every fixed power of $`P`$ is therefore beaten by every period. In particular this clears the source threshold $`C_{\rm per}D^{2g}l^g`$ when $`D,l`$ grow at most polynomially in $`P`$ and $`g`$ is fixed. No union bound over $`3^m-1`$ events was used.

**Exercise with solution.** If the required threshold is $`\exp(aP^{102})`$ and $`m=\lfloor bP^{102}\rfloor`$, when does this proof still work? Divide the logarithmic margin by $`P^{102}`$. It tends to $`1-b\log2-a`$. Positivity suffices. At equality the asymptotic equivalence alone no longer determines the sign. The original separation of exponents buys room for a choice of prime with a relative error tending to zero at an unspecified rate.

## 15.6 What to formalize first

[Periods.lean](../../lean/Periods.lean) proves uniqueness of equal-length binary expansions, the strict period estimate for an arbitrary killing predicate and a lifting lemma for the square in Section 15.3. The latter takes the ability to adjust within a fibre as a hypothesis. The point calculation above justifies it. Here `gap` is the absolute difference of two binary values, `LeastKill` supplies minimality, and `n` can be any positive killing multiplier for the difference. This proof avoids formalizing greatest common divisors or the geometry of torsors.

```lean
theorem retain {u v : List Bool} {M n : Nat} {kills : Nat → Prop}
    (hl : u.length = v.length) (hne : u ≠ v)
    (hM : LeastKill kills M) (hn : 0 < n)
    (hk : kills (gap u v * n)) : M < 2 ^ u.length * n := by
  obtain ⟨hp, hb⟩ := gap_bounds hl hne
  exact Nat.lt_of_le_of_lt (hM _ (Nat.mul_pos hp hn) hk)
    (Nat.mul_lt_mul_of_pos_right hb hn)
```
