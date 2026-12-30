# 66. Real orders, completed coefficients and inertia

## 66.1 What changes when we round the order?

Section 43.4 starts with a real band, $`k=\lfloor nt\rfloor`$, and $`J\ge2k`$ with $`J/k`$ limited. Enclose the band as in Chapter 59 and round thickness upward to the mesh, with new integral order $`k'`$. A positive interior threshold is rounded up on the same mesh, zero stays zero and full becomes $`k'`$. These choices preserve order and use at most the original standard finite number of blocks. Write $`e=\max_j|l'_j-l_j|`$ and $`u=|k'-k|`$. Then $`e,u=o(k)`$ and $`k'\le J`$. The factor two in the original lower bound on $`J`$ supplies room. Starting with $`J=k`$ might leave the new first block too short.

A difference $`l'_h-l'_j`$ gains at most $`2e`$ over its old value and $`j+k'-l'_j`$ gains at most $`u+e`$. Thus the [rounded allowances](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42097-L42117) are simultaneously valid with
```math
\alpha'=\min\left(1,\frac{\alpha k+2e+u}{k'}\right).
```
If the second expression exceeds one, a full order of slack suffices because both thresholds lie in $`[0,k']`$ and $`j<J`$. Hence $`\alpha'=\alpha+o(1)`$. The direct error $`o(1)`$ is taken with $`K`$ fixed, so its product with $`R_K`$ remains infinitesimal. A family of fields whose discriminants grew with the internal order would need a separate uniform argument.

Move to real lengths on the wrapper. The true and rounded restrictions correspond by surjectivity, containment and equality of lengths. Kernels and the first-block image are transported by exactness. The finite intersection imposing the additional outputs is taken in a bounded window. The difference between the two critical widths is infinitesimal. Subdegree and quotient degree are both monotone in width, so their increments are nonnegative and each is bounded by the change of the affine whole degree. Thus this last width adjustment costs zero in standard part.

Apply the two-modification inequality of Section 59.5 to the whole canonical wrapper and the constrained image cut. Its direction puts the real deficit below the standard part already bounded in Chapter 65. This gives Section 43.4 with the original slack $`\alpha`$. No optimization of the rounded thresholds is needed for this deduction.

## 66.2 A finite precision statement on a bar

A matrix available over the completed local integers need not come with an integral global expression. How many digits suffice? Fix a standard prime $`p`$, a separated bar of bounded duration $`H`$, and a lift $`u`$ of the place. In the notation of Chapter 61 put $`P=\log p`$. The [local coefficient lemma](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L42118-L42172) states that any internal integer $`h`$ with $`h/n`$ limited and
```math
\operatorname{st}\left(h/n-t-Hb/P\right)>0
```
suffices for the action to depend only on the entries modulo $`p^h`$. The power here uses the rational prime even at a ramified completion. If a uniformizer has normalized discrete valuation one and $`p`$ has valuation $`e_v`$, the precision is $`he_v`$ uniformizer steps.

**Proof.** On a shell piece put $`y=p-\Theta_{Pp^{-s}}`$. In every order-$`k`$ branch, $`y^k=0`$ because the product of the branch ideals generates $`(y)`$. Expand $`p^h=(y+\Theta_{Pp^{-s}})^h`$. A summand of $`y`$-degree at least $`k`$ is zero. Every remaining term has a Teichmüller factor of valuation at least $`(h-k)Pp^{-s}`$. The strict margin and $`p^s z<b`$ give
```math
(h-k)Pp^{-s}> n H b\,p^{-s}\ge n H z
```
with room for shell rounding and the difference between $`k/n`$ and $`t`$. Hence the factor dies modulo $`\delta_H`$. Every term vanishes, so $`p^h`$ annihilates the whole separated bar. The same precision works for any number of entries since multiplication by zero kills each difference exactly.

For example, take $`p=2`$, $`b=2\log 2`$, $`H=3/4`$ and $`t=1/2`$. The threshold for $`h/n`$ is two. Choosing $`\lceil 9n/4\rceil`$ leaves a positive margin. Choosing $`2n+1`$ has positive internal excess over two, but its standard excess is zero. The stated criterion supplies no conclusion for that choice. This is a test of sufficiency and does not prove failure of the action at the endpoint.

## 66.3 Independence of lifts

On branch $`\sigma`$ the second factor acts through the completion at $`u\sigma`$ by the local decomposition of the common ring. A residue modulo $`p^h`$ there can be lifted into $`\mathcal O_K`$ by the Chinese remainder theorem on the factors of $`p^h\mathcal O_K`$. Choose representatives of the resulting class modulo $`p^h`$ in a fixed integral basis with coefficients between zero and $`p^h-1`$. Their logarithmic size divided by $`n`$ is bounded by $`(h/n)\log p+O_K(1/n)`$. The permitted row sizes add only the allowed row-count cost. Thus these lifts are available for the integral matrix construction.

Two such lifts give the same map by Section 66.2. On a longer bar choose higher precision and compare on the shorter bar. Both actions there agree with any lift of the original residue at the old precision. This proves compatibility, including composition after moving to one common sufficiently high precision.

## 66.4 Why the common lattice sees inertia

A diagonal action on separated components need not preserve the image of the common bar. Even in a toy pair of lines, the diagonal subspace of a product is taken outside itself by multiplying just one factor by two. The additional hypothesis is constancy on the prescribed inertia blocks. In the arithmetic decomposition the vertical place and the embedding of its maximal unramified subfield specify components **before** quotienting by the branch ideals. A single matrix on such a component acts on the common module. It induces the desired maps on every branch belonging to that component, and therefore preserves the image of the common bar inside full separation.

Apply this first on rational windows containing the conductor gap and then on bounded windows by translation and endpoint comparison. Integral lifts preserve the filtration and the interval lattices are induced by intersection and projection, so the action descends. This is a sufficient preservation criterion. A characterization of every matrix preserving the canonical lattice would be stronger.

Together Chapters 50–66 supply the simultaneous, transport, real parameter and local estimates used in Chapter 43, conditional on the geometric and arithmetic inputs stated along the way. The orientations of the two comparisons differ. At a filtration step we discard nonnegative costs. At relaxation we retain an upper bound for a difference of two degrees. Confusing them would use a lift or an equality that has never been proved.
