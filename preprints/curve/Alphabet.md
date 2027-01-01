# 11. How expensive is a missing rational direction?

[Contents](README.md) · [Previous · Lie coordinates](Descent.md) · [Next · Marked periods](Marked.md) · [CubeFibers.lean](../../lean/CubeFibers.lean) · [Interactive experiment](projection.html) · [Exact checks](projection-check.js)

The last chapter called the same theorem twice. First it had a nearly maximal family of exact pairs. Later it had a quotient of finite counting length. Why can either piece of information prove surjectivity? This chapter reconstructs the argument before descent, then explores a sharper counting theorem available after descent.

## 11.1 A single column

Use the notation of [S4's digit elimination theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14242-L14275). Write $`B_R`$ for the ball in the reference lattice of $`W`$, $`h(S:H)`$ for the cost of imposing membership in $`H`$ on $`S`$, and $`e(S)=h(S:0)`$. For a column $`v`$ in the local coefficient space of $`E`$, set

```math
       Y_v=\{x\in W_{\mathbb Q}: x\otimes v\in E_{\mathbb Q}\}.
```

For an ordinary finite set, the logarithm of the number of distinct images in a quotient is a useful model for this cost. In S4 one needs image and product rules for capacity on sheaves.

**The decisive input.** For digits $`x_j\in B_{k-1}`$ the following equivalence holds locally.

```math
          \sum_{j=0}^{N-1} k^j x_j\in Y_v
          \quad\Longleftrightarrow\quad
          x_j\in Y_v\quad\text{for every }j .
```

The reverse implication uses linearity. The forward implication is a theorem about operators. S4 invokes local recovery of each digit by rational linear combinations of operator images of the sum. Its [moving leg lemma](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14291-L14304) ensures that the required operators acting on the reference factor preserve the rational subobject. A local choice of labels can depend on the tuple. One cannot just take floors on the quotient. The distinction matters even in toy groups. In ordinary integers modulo 3, $`1+2\cdot1`$ vanishes while both binary digits survive.

## 11.2 Recover the growth law from a functional equation

Let $`F(k)=h(B_{k-1}:Y_v)`$. The sum map above has image $`B_{k^N-1}`$. The radius bound is the geometric series, and local representatives of a label give the converse by base-$`k`$ expansion. The preimage condition splits as a product by §11.1. The capacity rules give $`F(k^N)=NF(k)`$. This is precisely the part of [S4's proof](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14320-L14358) that requires the operators.

For $`l=\lfloor N\log_2 k\rfloor`$, monotonicity gives

```math
       l F(2)\le NF(k)\le (l+1)F(2).
```

Divide by $`N`$ and pass to the limit. Since $`0\le F(2)\le\log 2`$, we have proved

```math
 h(B_R:Y_v)=\gamma_v\log(1+\lfloor R\rfloor),\qquad
                    \gamma_v=F(2)/\log 2\in[0,1].
```

If the left side grows sublogarithmically even along an unbounded sequence, $`\gamma_v=0`$. Cost zero implies inclusion on each ball. The balls exhaust the lattice locally and its rationalization gives the whole reference sheaf. We have not yet proved that the resulting column defines an arithmetic arrow.

**Exercise.** Power scaling alone allows $`F(k)=v_2(k)`$, the exponent of two in $`k`$. Which hypothesis fails? Since $`F(2)>F(3)`$, the sandwich argument loses monotonicity.

## 11.3 Use the lemma twice

Take $`H=W_{\mathbb Q}^d\cap\kappa(E_{\mathbb Q})`$ for the local coordinates of the Lie object or its dual. Let $`Y_i`$ be the inverse image along axis $`i`$. Testing one axis and then requiring every coordinate separately give the [two bounds](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14375-L14418)

```math
 (\max_i\gamma_i)\log(1+\lfloor R\rfloor)
 \le h(B_R^d:H)
 \le (\textstyle\sum_i\gamma_i)\log(1+\lfloor R\rfloor).
```

Take $`d>0`$ since in dimension zero the conclusion is immediate. If all $`\gamma_i`$ vanish then $`H`$ contains each full axis and hence their sum. Otherwise it costs at least a positive constant times $`\log R`$ to stay in $`H`$.

1. **Large image.** Let $`U_t\subset H`$ have radius $`e^{t+o(t)}`$ and entropy at least $`dt-o(t)`$. In Chapter 10 use the second components with $`t=sn`$. The shear inequality, using $`-U_t\subset H`$, gives
   $`h(B_{\exp(t)}^d:H)+e(U_t)\le e(B_{\exp(t)}^d+U_t)\le dt+o(t)`$.
   The cost is $`o(t)`$, eliminating every missing axis.
2. **Small quotient.** If the quotient has finite counting entropy, the image rule bounds the cost on every ball by that same constant. This is the application to the dual map in §10.6.

The first argument tolerates an error growing like $`\sqrt t`$. A deficit of $`0.01t`$ would leave room for a small positive $`\gamma_i`$. The second argument requires no construction of large families.

## 11.4 A sharper formula after descent

Now **assume** an arithmetic isomorphism $`a:E\to W^d`$. For an $`m\times d`$ matrix $`M`$ over $`\mathbb Q_v`$, put $`U=\mathbb Q^m\cap M\mathbb Q^d`$ and $`H=W_{\mathbb Q}^m\cap Ma_v(E_{\mathbb Q})`$. The [exact cost theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L15400-L15466) identifies $`H=W_{\mathbb Q}\otimes U`$. The point is to justify scalar extension inside the realization. Locally a finite set of sections, after clearing denominators, spans an ordinary real space. Its lattice intersection is discrete by separation, and remains saturated under division by prime powers. The resulting injectivity permits tensoring the intersection over a field. With $`\pi:\mathbb Q^m\to\mathbb Q^m/U`$, the image rule reduces the cost to

```math
 h(B_R^m:H)=\log N(n),\qquad
 N(n)=\#\pi(\{0,\ldots,n\}^m),\qquad n=\lfloor R\rfloor.
```

The right hand side now counts ordinary letters. This theorem cannot be substituted for §11.3 in a proof constructing $`a`$.

**Why a polynomial eventually appears.** Let $`S=\pi(\{0,1\}^m)`$. The alphabet at level $`n`$ consists of sums of $`n`$ elements of $`S`$. For every sum keep the lexicographically first multiplicity vector among those of degree $`n`$. The discarded vectors across all degrees form an upward closed subset of $`\mathbb N^S`$, since adding the same vector preserves both equality of sums and the lexicographic comparison. It has finitely many minimal elements by Dickson's lemma. Intersections of their upper orthants are orthants with coordinatewise maximum as vertex. For a vertex of degree $`j`$ the count at degree $`n\ge j`$ is $`\binom{n-j+|S|-1}{|S|-1}`$. Inclusion-exclusion proves eventual polynomiality.

For $`Z=\pi_{\mathbb R}([0,1]^m)`$, normalize measure by the quotient lattice. The upper bound counts its lattice points in $`nZ`$. A lattice point with a real lift in $`[c,n-c]^m`$ has an integral lift in the full cube. Adjust any integral lift by an element of $`U\cap\mathbb Z^m`$, choosing $`c`$ larger than that lattice's covering radius in the kernel. The two bounding polytopes differ only by a boundary layer of fixed thickness. In dimension $`b=\operatorname{codim}U>0`$ their counts have the same leading term $`\operatorname{vol}(Z)n^b`$ and errors $`O(n^{b-1})`$ by covering with fundamental cells. For $`b=0`$ there is one letter. This yields [the logarithmic expansion](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L15468-L15506)

```math
         \log N(n)=b\log R+\log\operatorname{vol}(Z)+O(1/R).
```

## 11.5 A finite refinement for a one-dimensional kernel

The following derivation extends the [two-coordinate example](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L15517-L15523) as an exercise in this course. We can count every fiber size at **every** radius for a line kernel, without an eventual threshold.

**Proposition.** Let $`U=\mathbb Q v`$ for a nonzero primitive integer vector $`v`$, and use a box of letters $`0\le x_i<w_i`$ of positive integer widths. Define $`s_i=|v_i|`$, $`(t)_+=\max(t,0)`$ and

```math
       A_j=\prod_i(w_i-j s_i)_+\qquad (j\ge0).
```

Then the number of projected letters is $`A_0-A_1`$. The number with at least $`k`$ preimages is $`A_{k-1}-A_k`$. The number with exactly $`k\ge1`$ preimages is

```math
                          A_{k-1}-2A_k+A_{k+1}.
```

**Proof.** If $`y-x=t v`$ is integral, choose integers $`a_i`$ with $`\sum a_i v_i=1`$. Then $`t=\sum a_i(y_i-x_i)`$ is integral. By convexity the integer parameters in a fiber form an interval. Reflect coordinates with negative step about their box midpoints. Each fiber becomes one chain with nonnegative step vector $`s`$ and a unique point whose predecessor lies outside.

Count length-$`j`$ moves, including their starting point, by requiring both endpoints to lie in the box. There are $`A_j`$ choices. A chain of length $`L`$ in points contributes $`(L-j)_+`$. Taking one difference counts chains with $`L\ge k`$. Taking a second isolates $`L=k`$. This proves all three formulas. In particular the second differences are nonnegative, and their weighted sum with weights $`k`$ is $`A_0`$. ∎

`CubeFibers.lean` computes starting points recursively by scanning the first coordinate and then the suffix. It proves the product subtraction for arbitrary lists of widths and steps, uniqueness against a positive shift, and the collision threshold. The theorems `tailCount` and `histogram` prove both difference identities for any finite list of chain lengths. The proof above supplies primitivity and the geometric identification of the chains.

**Inverse problem.** Hold all widths except $`w_i`$ above the corresponding steps. A collision occurs precisely at $`w_i>s_i`$. The first collision at width $`u`$ recovers $`|v_i|=u-1`$, including zero. If one can vary only a common width $`w`$, then for large $`w`$ the difference between $`w^m`$ and the observed count is the monic polynomial $`\prod_i(w-s_i)`$. Knowing its values at $`m`$ distinct widths beyond all steps suffices by interpolation after subtracting $`w^m`$. This recovers the multiset of absolute steps. Permutations and independent reflections leave the common-width data unchanged. In particular $`(2,3)`$ and $`(2,-3)`$ generate different lines with the same counts.

**A pitfall.** Replacing $`v=(1,1)`$ by $`2v`$ preserves the rational line but breaks the proof of integral parameters. The box of width two has three fibers modulo that line. The doubled step would incorrectly predict four.

**Research application.** Replace the box by a simplex and retain two independent relation directions. [Seven below the maximum](../seven/README.md) uses the overlap of their starting sets to prove a gap for four-element sumsets.

## 11.6 Two coefficients and the holes they leave

Project by $`(x,y)\mapsto ax+by`$ with coprime positive integers $`a,b`$. The kernel step is $`(b,-a)`$. For the square $`0\le x,y\le n`$ one gets

```math
 N(n)=(n+1)^2-(n+1-b)_+(n+1-a)_+ .
```

For $`n\ge\max(a,b)-1`$ this equals $`(a+b)(n+1)-ab`$. There are $`(a+b)n+1`$ integers in the bounding interval, so the number of missing integers stabilizes at $`(a-1)(b-1)`$. The leading volume alone cannot give this constant.

Take $`a=2,b=3,n=4`$. There are 25 inputs, $`A_1=2\cdot3=6`$, $`A_2=0`$, hence 13 singleton fibers and 6 doubletons. The missing integers are 1 and 19 by positivity, reflection and the count. For $`n=1`$ the output is $`\{0,2,3,5\}`$, so the actual cost is $`\log 4`$. Using the length of the projected segment as the count would give $`\log 5`$.

**Try it.** Open [projection.html](projection.html) locally. Keep $`(2,3)`$ and move $`n`$ from 2 to 3 to 6. Predict the first doubleton and the first tripleton. At $`n=6`$, $`A_0=49,A_1=20,A_2=3,A_3=0`$, so there are 12 singletons, 14 doubletons and 3 tripletons. Click a value in the output to find all its representatives. Then change to $`(4,6)`$. The primitive step is unchanged, and the attainable outputs are doubled. The normalized target lattice is now $`2\mathbb Z`$. This is why §11.4 specifies a lattice before defining volume.
