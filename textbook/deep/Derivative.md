# 12. A derivative, a generator and every prime

## 12.1 Turning an approximation into an identity

Let $`A=E_5`$ be $`y^2=x^3-25x`$ and $`P_0=(-4,6)`$. For a nontorsion rational point use the height
```math
H(P)=\lim_{k\to\infty}4^{-k}h(x(2^kP)),\qquad
 h(u/v)=\ln\max(|u|,v)
```
with coprime integers $`u,v`$ and $`v>0`$. This is twice the canonical height for the divisor $`[0]`$. The quadratic height theorem gives $`H(mP+T)=m^2H(P)`$ for torsion $`T`$. We use the regulator convention of Chapter 5.

**Theorem 12.1.** The point $`P_0`$ generates $`A(\mathbb Q)`$ modulo torsion. The analytic and algebraic ranks are one, $`\mathrm{Sha}(A/\mathbb Q)`$ is trivial, and
```math
L'(A,1)=\tfrac12\Omega_5 H(P_0).
```

Chapter 11 gave the algebraic rank, two-primary vanishing, minimal model, period, torsion and Tamagawa numbers. We still need three different kinds of information. First, show that the derivative is positive. Second, evaluate its normalization without assuming the index of $`P_0`$. Third, compare with the odd-primary groups. These tasks use different theorems.

**The strategic question.** Suppose you know only that $`2L'(A,1)/(\Omega_5\operatorname{Reg}_5)`$ is a nonzero integer square. How accurate a calculation do you need? An upper bound strictly below four will do. The regulator in the denominator means that an arbitrary nontorsion point gives a bound in the wrong direction. Our first task is therefore to bound every nontorsion point from below.

## 12.2 The cost of cancelling a common factor

For $`x(P)=u/v`$, duplication gives the following pair of projective coordinates for $`x(2P)`$ as follows.
```math
X=(u^2+25v^2)^2,\qquad Y=4uv(u^2-25v^2).
```
In fact the tangent slope is $`(3x^2-25)/(2y)`$. Subtracting $`2x`$ from its square leaves numerator $`(x^2+25)^2`$ over $`4x(x^2-25)`$. A nontorsion point avoids every exceptional denominator.

**Lemma 12.2.** For coprime $`u,v`$, the common divisor of $`X,Y`$ divides $`2500`$.

**Proof.** A prime other than two or five dividing $`X`$ cannot divide $`u`$ or $`v`$. If it divides $`Y`$ as well it divides both $`u^2+25v^2`$ and $`u^2-25v^2`$, hence $`50v^2`$, a contradiction.

At two, an even numerator forces both entries odd. Each square is one modulo eight, so $`u^2+25v^2`$ has valuation one and $`X`$ has valuation two. At five a common prime requires $`u=5z`$ and $`5\nmid v`$. Then
```math
X=5^4(z^2+v^2)^2,\qquad
 Y=4\cdot5^3zv(z^2-v^2).
```
If $`z^2+v^2`$ is a unit at five the numerator has valuation four. Otherwise $`z`$ and $`z^2-v^2`$ are units at five, making the denominator valuation three. Thus the gcd divides $`2^2 5^4`$.

Put $`M=\max(|u|,v)`$. Before cancellation $`M^4\le X\le676M^4`$ and $`|Y|\le104M^4`$. After cancellation we have
```math
-\ln2500\le h(x(2P))-4h(x(P))\le\ln676 .
```
Apply this at $`2^kP`$, multiply by $`4^{-k-1}`$ and sum. The middle telescopes and the weights sum to $`1/3`$. In particular the height limit exists and
```math
h(x(P))-\tfrac13\ln2500\le H(P)\le h(x(P))+\tfrac13\ln676 .
```
The large error is harmless if we apply the estimate to a point whose denominator must already be large.

## 12.3 Why doubling forces a large denominator

**Lemma 12.3.** Every nontorsion $`P`$ satisfies $`H(P)>15/16`$.

**Proof.** For each root $`e=0,5,-5`$ move it to zero. In the translated coordinate $`t=x-e`$ the equation is $`y^2=t^3+ct^2+bt`$ with $`c=3e`$ and $`b=3e^2-25`$. The tangent formula now gives
```math
x(2P)-e=\left(\frac{t^2-b}{2y}\right)^2.
```
To check the cancellation, subtract $`4(t^3+ct^2+bt)(c+2t)`$ from $`(3t^2+2ct+b)^2`$. The result is $`(t^2-b)^2`$. All three resulting squares are nonzero.

Write $`x(2P)=a^2/b_0^2`$ in lowest terms with $`b_0>0`$. Both $`a^2\pm5b_0^2`$ are squares of integers because they are integers which are rational squares. In particular $`a^2>5b_0^2`$.

If three does not divide $`b_0`$, the two residues modulo three are $`a^2\pm1`$ in some order. At least one is two. Hence $`3\mid b_0`$. If $`b_0`$ is odd, checking $`a^2=0,1,4`$ modulo eight shows that one of $`a^2\pm5`$ is a nonsquare. If $`b_0`$ is twice an odd integer then $`a`$ is odd and both residues are five. We conclude $`12\mid b_0`$.

Consequently $`a^2>720`$. Use the lower estimate at $`2P`$ and divide by four to get
```math
H(P)>\tfrac14\ln(720/2500^{1/3})>15/16.
```
For a rational check of the last inequality, $`2500<14^3`$ and $`e^{15/4}=e^4/e^{1/4}<(11/4)^4/(5/4)<720/14`$. Here and below $`8/3<e<11/4`$ follows by summing the exponential series through degree three and bounding the tail starting at $`1/24`$ by a geometric series of ratio $`1/5`$.

**A useful check.** Doubling $`P_0`$ gives $`x(2P_0)=1681/144`$. Its square root is $`41/12`$, and the two shifted numerators are $`31^2`$ and $`49^2`$. The small denominator predicted to be impossible really is absent, and the lower bound on the denominator is attained.

## 12.4 Certifying the generator

Let $`G`$ generate the rank-one group modulo torsion. Write $`P_0=mG+T`$. Since $`P_0`$ is nontorsion, $`|m|\ge1`$. The upper estimate at $`P_0`$ gives
```math
H(P_0)\le\ln4+\tfrac13\ln676<15/4 .
```
Indeed $`4^3\cdot676<(8/3)^{11}(5/4)<e^{45/4}`$. If $`|m|\ge2`$, the lower estimate at $`G`$ would give $`H(P_0)=m^2H(G)>15/4`$. This contradiction proves $`|m|=1`$. Thus the regulator really is $`H(P_0)`$.

**Why a different proof would fail.** Exhibiting one point of infinite order and computing the rank says only $`m\ne0`$. A calculation modulo two could at best exclude even $`m`$ if it showed the relevant nondivisibility modulo torsion. An index of three would still multiply the regulator by nine. Here the height argument rules out every index larger than one at the same time.


## 12.5 Deriving an interval for the derivative

**Inputs from modular forms.** Twisting the newform of Section 11.7 by the primitive quadratic character $`\chi_5`$ of conductor five gives the form for $`A`$. The conductor and sign formulas for a primitive quadratic twist coprime to the original level give
```math
N=32\cdot5^2=800,\qquad
 \epsilon_A=\epsilon_1\chi_5(-32)=-1.
```
Indeed $`\epsilon_1=1`$ follows from the nonzero value in Section 11.8 and $`-32`$ reduces to the nonsquare three at five. The coefficients $`a_n`$ of the twisted form $`f_A`$ vanish unless $`n\equiv1\bmod4`$ and $`5\nmid n`$, by the eta product and twisting. The first coefficient is one. The next possible index is nine.

Put $`c=2\pi/\sqrt{800}`$, so $`1/5<c<1/4`$. Let $`g(t)=f_A(it/\sqrt{800})`$. The Fricke relation is $`g(1/t)=-t^2g(t)`$. Split the Mellin transform at one and substitute $`t\mapsto1/t`$ on the lower half to obtain
```math
c^{-s}\Gamma(s)L(A,s)
 =\int_1^\infty g(t)(t^{s-1}-t^{1-s})\,dt.
```
Exponential decay makes this integral locally uniformly convergent with its derivatives. It vanishes at one. Differentiating there kills the derivative of the prefactor on the left and gives $`2\int_1^\infty g(t)\ln t\,dt`$ on the right.

Write $`J(x)=\int_x^\infty e^{-u}\,du/u`$. Integration by parts gives
```math
\int_1^\infty e^{-cnt}\ln t\,dt=\frac{J(cn)}{cn},
 \qquad L'(A,1)=2\sum_{n\ge1}\frac{a_n}{n}J(cn).
```
One can justify the termwise operations by $`|a_n|\le d(n)\sqrt n\le2n`$, from the good-prime Hasse bound and Euler recurrence, multiplicativity and the vanishing at the bad primes. Here $`d(n)`$ counts positive divisors by pairing the small and large ones. In particular the integrals of the absolute majorants converge.

## 12.6 A bound using only the first term

**Lemma 12.4.** We have $`0<L'(A,1)<4`$.

**Proof.** The bound $`J(x)\le e^{-x}/x`$ gives
```math
\left|L'(A,1)-2J(c)\right|
 \le 4\sum_{j\ge0}J(c(9+4j))
 <\frac{20}{9}\frac{e^{-9/5}}{1-e^{-4/5}}<\frac{20}{27}.
```
For the last step $`e^{9/5}>6`$ and $`e^{4/5}>2`$ follow by keeping terms through degrees six and two respectively.

For the lower bound, integrate only between $`c`$ and one to get
```math
2J(c)\ge 2e^{-1}\ln(1/c)>\tfrac23\ln4>8/9 .
```
Here $`\ln2>2/3`$ follows by averaging $`1/t`$ on $`[1,2]`$ and using strict convexity. Thus even the worst sign of the tail cannot make the derivative vanish.

For the upper bound, on $`[0,1]`$ convexity gives $`e^{-u}\le1-u/2`$ by comparison with the chord. On $`[1,\infty)`$ replace $`1/u`$ by one. We get
```math
J(c)\le\ln(1/c)-(1-c)/2+e^{-1}<\ln5<13/8.
```
Indeed $`(1-c)/2>3/8>e^{-1}`$, and the degree-five partial exponential sum at $`13/8`$ exceeds five. Now $`13/4+20/27=431/108<4`$. This proves the claim. In particular the order is one, independently of any bound for the rank of a Selmer group.

**Why the sparsity mattered.** The tail estimate treated every surviving coefficient as though it had the largest allowed magnitude. Using the same majorant at every index starting at two would lose the bound needed here. The small structural observation about the support of the eta product replaced a long numerical calculation.

## 12.7 Why one is the only possible square

We now use a deep input from a different branch of the subject. In Tian, Yuan and Zhang's Theorem 1.4, for squarefree $`n\equiv5,6,7\bmod8`$ the normalized quantity $`\mathcal L(n)`$ of their page 722 is an integer, up to sign. We use only integrality. Their normalization for analytic rank one squares this quantity to
```math
\frac{L'(E_n,1)}{2^{2k(n)-2-a(n)}\Omega_n R_n},
```
where $`k(n)`$ counts odd prime factors, $`a(n)`$ is one for odd $`n`$ and zero for even $`n`$, and $`R_n`$ is twice the canonical height for $`[0]`$ of a generator. Thus $`k(5)=a(5)=1`$, $`R_5=H(P_0)`$ and
```math
D=\frac{2L'(A,1)}{\Omega_5 H(P_0)}=\mathcal L(5)^2.
```
The arithmetic theorem makes this a square. Equating it to an order of a group would still be a further assertion.

For a useful lower bound on the period substitute $`x=t^{-2}`$ in the integral of Section 11.7 to obtain
```math
\Omega_5=\frac4{\sqrt5}\int_0^1\frac{dt}{\sqrt{1-t^4}}.
```
On $`[0,3/4]`$ the integrand is at least one. On $`[3/4,1)`$ use $`1-t^4\le4(1-t)`$ to gain at least another $`1/2`$ in the integral. Hence $`\Omega_5>\sqrt5>11/5`$.

Combining the strict bounds yields
```math
0<D<\frac8{(11/5)(15/16)}=\frac{128}{33}<4.
```
The only positive integer square below four is one. We have derived the exact real equality $`L'(A,1)=\Omega_5 H(P_0)/2`$.

**What is gained by the sharper bounds?** The source uses an oddness argument from genus theory and a bound below nine. Here the analytic upper bound and the period estimate give a bound below four. This avoids using the parity part of the theorem. The integrality part remains essential to this proof.

## 12.8 Closing the arithmetic argument

We state the remaining inputs so that the primes where each is applied can be checked. The complex multiplication automorphism from Section 11.9 works on $`A`$ as well. Analytic rank one was just proved.

**Finiteness and good odd primes.** The analytic rank-one theorem of Gross–Zagier and Kolyvagin gives finiteness of $`\mathrm{Sha}(A/\mathbb Q)`$. One may also use part (i) of the CM theorem cited below at five. Kobayashi's Theorem 1.1 for CM elliptic curves of analytic rank one gives the leading coefficient formula up to sign and factors at two and the bad primes. Thus for each good odd prime $`p`$,
```math
v_p(D)=v_p(\#\mathrm{Sha}(A/\mathbb Q)).
```
In writing this equality we have used $`\prod c_p/\#A(\mathbb Q)_{\rm tors}^2=8/16`$ and the period and height normalization above. A convention changing the period or pairing by a power of two does not affect these odd valuations. This step includes the good supersingular prime three.

**The bad odd prime.** At five the above theorem does not suffice. Over $`\mathbb Q_5(\sqrt5)`$ send $`(x,y)`$ to $`(x/5,y/(5\sqrt5))`$. The equation becomes $`Y^2=X^3-X`$. Its discriminant is a unit, so this gives good reduction over the extension. The fiber over $`\mathbb F_5`$ has eight points. The right side takes the values $`0,0,1,4,0`$ in the order $`0,1,2,3,4`$, giving seven affine points. The trace is $`5+1-8=-2`$, prime to five, so the reduction is ordinary.

Li, Tian, Yan and Zhu, Theorem 1.1(ii), applies to a rational CM curve of analytic rank one at an odd prime of potentially good ordinary reduction. All three conditions at five have just been checked. It gives the same equality of valuations there. The extra requirement in that theorem concerning good ordinary reduction at two is for the two-part and is not invoked.

**At two.** Section 11.5 proved vanishing directly. Since $`D=1`$, the finite group has zero valuation of its order at every prime, and so is trivial. This completes Theorem 12.1. The calculation of the square alone could not have shown this. We needed independent arithmetic information about the entire group.

## 12.9 A reconstruction test

**Problem A.** An argument reaches $`0<D<8`$ and knows that $`D`$ is a square. What additional evidence would finish it?

**Solution.** The possibilities are one and four. Oddness would remove four. Alternatively one can improve the interval as in Sections 12.5–12.7. Triviality of the two-primary subgroup by itself cannot exclude four unless a comparison between that subgroup and $`D`$ is already available.

**Problem B.** Retain only the analytic identity and the good odd prime theorem. How many independent obstacles remain?

**Solution.** Even with finiteness, the order could still be $`2^a5^b`$. A square-order theorem could restrict the parities, but would not force either exponent to zero. The two-isogeny calculation and the potentially ordinary comparison answer different questions.

**Problem C.** Could the arithmetic argument in Section 12.8 prove the same result for an arbitrary rank-one curve by changing coefficients in the Fourier calculation?

**Solution.** No. One would need a new source of the integrality in Section 12.7 and of each prime-wise comparison. The CM automorphism and explicit good model over the ramified extension were both used. A Fourier bound by itself gives none of these. Chapter 13 explains the use of this curve as a fixed reference instead.

## 12.10 Lean and the arithmetic of bounds

The file [Anchors.lean](../../lean/Anchors.lean) checks the polynomial identities in the two chapters. For example, the shift works with arbitrary integer coefficients. It does not depend on a table of roots.

```lean
theorem shiftedDuplication (t c b : Int) :
    (3*t^2+2*c*t+b)^2 - 4*(t^3+c*t^2+b*t)*(c+2*t) =
    (t^2-b)^2 := by
  grind
```

For the quartic obstruction take the representatives of $`u,w`$ modulo five. The first reduction forces both residues to vanish. Only after dividing the equation by twenty-five may one take the second pair of residues. The theorem `noTwo` combines these two finite checks. For the denominator test `threeTest` and `eightTest` use the positive representatives of $`-5`$ modulo three and eight. The passage from a rational point to these tests is explained in the mathematics above.

**A formal interval calculation.** Replace the real quantities by rational variables satisfying the same inequalities. The proof only needs multiplication of a proved inequality by a nonnegative quantity, rational arithmetic and an integer square. The formal calculation records those dependencies.

```lean
theorem calibratedSquare (L period height : Rat) (k : Nat)
    (lower : 0 < L) (upper : L < 4)
    (per : 11/5 < period) (ht : 15/16 < height)
    (eq : 2*L = (k:Rat)^2 * (period*height)) : k = 1 := by
  have posH : 0 ≤ height := by grind
  have p : 11 ≤ 5*period := by grind
  have ph := Rat.mul_le_mul_of_nonneg_right p posH
  have vol : 2 < period * height := by grind
  apply squareWindow k
  · have nz : k ≠ 0 := by
      intro zero
      subst k
      have z : ((0:Nat):Rat) = 0 := rfl
      rw [z] at eq
      grind
    exact Nat.pow_pos (by omega)
  · apply Classical.byContradiction
    intro h
    have sq : (4:Rat) ≤ (k:Rat)^2 := by
      rw [← Rat.natCast_pow]
      exact Rat.natCast_le_natCast.mpr (show 4 ≤ k^2 by omega)
    have big := Rat.mul_le_mul_of_nonneg_right sq
      (show 0 ≤ period*height by grind)
    grind
```

The chapter proves the real inequalities. The Lean statement checks their rational version and does not define an elliptic $`L`$-function. The integrality hypothesis is visible in the integer variable $`k`$ and the equation `eq`. Deleting it allows every positive ratio in the interval.

**Sources.** Compare [the rank-one reference and the calculation at five in paper V](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L12955-L13087). For the integer square use [Tian, Yuan and Zhang, pp. 722–724](https://web.math.princeton.edu/~shouwu/publications/cn.pdf). For the odd primes use [Kobayashi, Theorem 1.1, p. 63](https://www.kurims.kyoto-u.ac.jp/~kenkyubu/bessatsu/open/B32/pdf/B32_006.pdf) and [Li, Tian, Yan and Zhu, Theorem 1.1](https://xwzhu.xyz/pub/cmbsd.pdf). The twist sign, Fricke transformation, good-prime coefficient bounds and canonical height theorem are standard inputs. The interval proof above avoids assuming the complete formula for this curve. It still relies on the stated integrality, finiteness and prime-wise theorems.
