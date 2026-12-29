# 46. The area bound and the missing width

## 46.1 The question left by critical evaluation

Fix a good candidate history $`B`$ along cuts of $`\mathcal G_0`$ at active places in arity $`m`$. Let its vertical whole-degree loss be $`c`$. For a test slot $`S_*`$ of band $`(A_*,B_*)`$, thickness $`T`$ and length $`\mu=T\log(B_*/A_*)`$, set
```math
B^0[w]=B[w]\cap\ker\operatorname{ev}_{S_*},\qquad
 b(w)=|B[w]|,\qquad b_0(w)=|B^0[w]|.
```
Our goal is $`b_0(w+\mu)=b(w)`$. The kernel rule in Chapter 39 was an axiom for folded squares. We cannot use it to obtain this first folded square. We can use the proof of Section 39.4 with supplied cuts. Chapter 45 provides their rates and evaluation inclusions directly. Consequently each modified auxiliary slot has degree $`m\deg S[w]-c\nu`$ at width $`w`$ and receives the constrained sections integrally.

Both profiles are nondecreasing and $`m`$-Lipschitz by intersection with prefixes, and $`b_0`$ vanishes through $`\mu`$ by critical injectivity. The block rule holds for both at primes outside the history because prime powers act invertibly on the underlying test slot. For instance, when all digits through depth $`d`$ above one prime must vanish, the constrained sections are $`z_dV[w-d]`$ in arity one. The two profiles are $`(w-d)_+`$ and $`(w-d-\mu)_+`$.

In general multiply by a product of prime powers clearing all history depths, of total cost $`M`$. By invertibility on slots this gives surjectivity from $`B[w]`$ to a slot of length $`\gamma`$ by width $`M+\gamma`$. The final line of Chapter 38 now gives, for sufficiently large $`r`$,
```math
b(r)=mr-c=b_0(r+\mu).
```
An equality on a tail does not determine two convex functions on the preceding interval. Section 36.1 gave a counterexample. We need a comparison of subobjects, and we need it on every earlier interval.

## 46.2 A common mesh built from two primes

Choose $`R>M+1`$ an arbitrarily large multiple of $`\mu`$ on the final tail. Put $`\delta=\mu/j`$ with $`j`$ a positive integer and choose $`W>R+\mu`$ a multiple of $`\delta`$. On mesh endpoints use right sums $`\int_0^r z_s\,ds=\delta\sum_{i=1}^{r/\delta}z_{i\delta}`$. Choose powers $`u,v`$ of two different primes outside the history, each of cost $`\delta`$. At width $`k\delta`$ use the coordinate map
```math
\bigoplus_{i=0}^{k-1}V[\delta]\longrightarrow V[k\delta],\qquad
 (x_i)\longmapsto\sum_{i=0}^{k-1}u^iv^{k-1-i}x_i .
```
By induction the terms $`i>0`$ fill the shifted shorter tape. Modulo that summand the first term acts by $`v^{k-1}`$ on the $`u`$-digits, hence bijectively. This proves the underlying isomorphism. A consecutive interval of $`l`$ coordinates starting at $`i`$ is now a copy of $`V[l\delta]`$ placed by $`u^iv^{k-i-l}`$. Remove the two powers successively to apply the block rule.

On width $`W`$ let $`G_s`$ be the sum of all placements of $`B[s]`$ on mesh intervals of width $`s`$. Let $`G_s^0`$ use $`B^0[s+\mu]`$ at width $`s+\mu`$. Both start at zero and increase by extending each placement to an interval one step longer. In order of starting point, each new copy meets the preceding sum precisely in the shorter solution space on the overlap. One inclusion follows from the last coordinate vanishing. The other follows from the block rule on the preceding copy. Hence
```math
|G_s|=b(s)+\frac{W-s}{\delta}(b(s)-b(s-\delta)).
```
For the other family replace the width argument by $`s+\mu`$ and $`b`$ by $`b_0`$. Multiply by $`\delta/W`$ and sum. The leading increments telescope. The remainder in the first sum has absolute value at most $`2Rb(R)/W`$, since both the sum of the values times the mesh and the sum of the weighted increments are bounded by $`Rb(R)`$. Similarly use $`R+\mu`$ for the second. Uniformly for mesh endpoints $`r\le R`$,
```math
\frac1W\int_0^r |G_s|\,ds=b(r)+O_R(W^{-1}),\qquad
 \frac1W\int_0^r |G_s^0|\,ds=b_0(r+\mu)+O_R(W^{-1}).
```

## 46.3 A degree estimate for each new image

We prove the stronger upper bound
```math
W^{-1}\int_0^R|G_s+G_s^0|\,ds\le mR-c+m\delta .
```
Fix $`W,\delta`$ throughout this proof. Take $`L`$ disjoint auxiliary bands with $`\rho=t=\sqrt{W/L}`$ and $`\gamma=t\rho=W/L`$. For large $`L`$ they are allowed and $`\gamma<1`$. Place them below a common frequency cutoff $`o(\gamma)`$, to be decreased again below. Their total critical width is exactly $`W`$. Simultaneous evaluation is injective there by the arithmetic input of Section 43.1.

On one band $`(a,ae^\rho)`$ let $`z_s`$ be the image length of $`G_s+G_s^0`$. We have $`z_0=0`$ and $`z_R=m\gamma`$ by clearing the history. Multiply horizontal degrees by $`a`$. Since $`a\nu=t(1-e^{-\rho})\sim\gamma`$, Section 43.1 gives the whole upper bound
```math
a(m\deg S[W]-c\nu)\le (mW-c)\gamma+o(\gamma).
```
Indeed the extra relative term is $`O(t\log(2/\rho))=o(1)`$. Adjoin the shifted generators in increasing mesh time. For previous sum $`U`$ and added image $`Y`$, let $`l=|Y/(U\cap Y)|`$. Supermodularity bounds the degree increment below by the degree of this quotient. Our target for its scaled degree is $`(W-s)l-o(\gamma)`$.

Undo the shift, transporting the quotient with its lattices. On putting back one prime-power factor of cost $`\delta`$ above $`q`$, the power bound and restoration of the target lattice increase the scaled degree by at least
```math
(e^{-\rho}\delta-t\log q)l .
```
The shifts use only the two fixed primes, with a bounded number of factors for this fixed mesh. Also $`l\le m\gamma`$. Thus the gain is shift width times $`l`$ up to $`o(\gamma)`$. For $`B[s]`$ the unshifted quotient has nonnegative degree by integral surjection from a neutral source. The shift width is $`W-s`$, giving the target.

For $`B^0[s+\mu]`$ the shift width is only $`W-s-\mu`$. We still need $`\mu l`$. We must also allow a finite negative source degree, since a kernel mapping to a nonneutral slot need not be neutral.

## 46.4 Turning vanishing into the missing degree

Use every rational prime $`q`$ with $`A_*<qa<qae^\rho<B_*`$. For fixed $`a`$ this set is finite. Take the cutoff sufficiently small to exclude the ramified and history primes. Above each such $`q`$ translate the auxiliary lattice right by
```math
h_q=\frac{(T-t)\log q}{qa e^{2\rho}} .
```
We claim that auxiliary evaluation on this initial bar factors through test evaluation. Restrict the test to the band with both endpoints multiplied by $`q`$. On the same shell piece the auxiliary frequency is $`f=q^jz`$ and the test frequency is $`qf`$. The arithmetic station equations on this piece are
```math
(q-X^q)^k,\qquad (q-X)^{k_*},\qquad
 \operatorname{val}^{\flat}(X)=z\log(q)/(qf),
```
where the standard parts of $`k/n,k_*/n`$ are $`t,T`$ respectively. A shift by one can permute branches through Frobenius. We keep all components together, so complete splitting is unnecessary.

Since $`f\le ae^\rho`$, the normalized valuation of $`X^{k_*-k}`$ is at least $`ze^\rho h_q+o(1)`$. The strict factor $`e^\rho>1`$ makes this vanish under truncation at $`zh_q`$. In the expansion
```math
(q-X)^{k_*}=\big((q-X^q)+(X^q-X)\big)^{k_*}
```
each term either has at least $`k`$ factors of the first kind or has at least $`k_*-k`$ factors of $`X`$. Thus the test relation holds on the auxiliary bar. The quotient maps from a common sufficiently large digit rectangle give the asserted factorization by the local diagram input. The internal limit here keeps $`L`$ and $`q`$ fixed. Uniformity in growing primes at the internal scale has not been assumed.

The test kernel therefore evaluates to zero on each of these auxiliary bars. Its integral evaluation remains integral into the translated lattices. The unscaled degree of the quotient there is bounded below by the finite source degree by separation, since its kernel lies in the neutral tape. There are finitely many mesh source degrees, independent of $`a`$. After multiplication by $`a=o(\gamma)`$ this costs at most $`o(\gamma)`$. Restoring the lattices adds $`a l\sum_q h_q`$.

Write $`\vartheta(x)=\sum_{q\le x}\log q`$ over primes. From the prime number theorem $`\vartheta(x)=x+o(x)`$. Partial summation gives the boundary term $`\vartheta(y)/y-\vartheta(x)/x`$ plus $`\int_x^y\vartheta(u)u^{-2}\,du`$, hence $`\log(y/x)+o(1)`$ for fixed $`y/x>1`$ as $`x`$ grows. Endpoint atoms cost $`o(1)`$. Applying this for each fixed $`L`$ gives
```math
\begin{aligned}
 a\sum_q h_q
 &=(T-t)e^{-2\rho}\sum_{A_*/a<q<B_*e^{-\rho}/a}\frac{\log q}{q}\\
 &=(T-t)e^{-2\rho}\big(\log(B_*/A_*)-\rho+o_{a\to0}(1)\big).
\end{aligned}
```
Decrease the common cutoff for each $`L`$ so the last error is at most $`\rho`$ for every smaller $`a`$. The expression tends to $`\mu`$. This supplies $`\mu l+o(\gamma)`$, proving the same lower bound for both kinds of generators.

## 46.5 Summation with the endpoint retained

The number of adjunctions on a slot depends on $`W,\delta,R`$ and is fixed while $`L`$ grows. The preceding errors are uniform over the $`L`$ slots. Summing the lower bounds and comparing with the upper bound gives
```math
\begin{aligned}
 (mW-c)\gamma+o(\gamma)
 &\ge\sum_{s=\delta,2\delta,\ldots,R}(W-s)(z_s-z_{s-\delta})\\
 &=(W-R)m\gamma+\int_0^R z_s\,ds-\delta m\gamma.
\end{aligned}
```
The last term removes the last right endpoint from the interior sum. [Area.lean](../../lean/Area.lean) proves this identity by induction for arbitrary rational data.


```lean
theorem parts (W d : Rat) (z : Nat → Rat) (hz : z 0 = 0) (n : Nat) :
    weighted W d z n =
      (W-width d n)*z n + integral d z n - d*z n := by
  induction n with
  | zero => rw [weighted, integral, hz]; grind
  | succ n ih =>
    rw [weighted, integral, ih, width]
    grind
```

Sum over the auxiliary slots. At each time, the sum of image lengths is at least $`|G_s+G_s^0|`$ by simultaneous injectivity. Divide by $`W=L\gamma`$ and send $`L`$ to infinity. This proves Section 46.3's area bound. See [two-prime coordinates](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42695-L42833), [degree increments](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42834-L42916) and [station comparison and summation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42917-L43004). The two other limits, large $`W`$ and small $`\delta`$, still lie ahead.
