# 47. Locating the kernel inside the delay flag

## 47.1 First use of the area bound

At the last mesh point $`R`$ in Chapter 46 both normalized areas tend to $`mR-c`$ with error $`O_R(W^{-1})`$ uniform in the mesh. On each pair of cuts use
```math
\Delta(X,Y)=2|X+Y|-|X|-|Y|.
```
The common upper bound on the area of the sum gives
```math
\frac{1}{W}\int_0^R\Delta(G_x,G_x^0)\,dx\le2m\delta+O_R(W^{-1}).
```
Every term is nonnegative. Therefore the same right side controls the absolute difference of their two normalized areas over any initial interval. Apply the individual area formulas at a mesh point $`r`$ to get
```math
|b(r)-b_0(r+\mu)|\le2m\delta+O_R(W^{-1}).
```
For any fixed $`r\in[0,R]`$ choose a nearest mesh point, costing at most $`2m\delta`$ by the two Lipschitz bounds. Send $`W`$ to infinity through the permitted multiples and then $`\delta`$ to zero. Since $`R`$ can be arbitrarily large, we have proved
```math
b_0(w)=b(w-\mu)\qquad(w\ge0),
```
using zero on negative arguments. This is the missing kernel length. It does not yet identify the delay cut in which that kernel lies.

## 47.2 A block argument for a directed inclusion

Let $`L_s[w]=H_s[w]\cap B[w]`$ where $`H_s`$ is the greatest optimizer of Chapter 38. We claim
```math
B^0[r+\mu]\ \subseteq\ L_s[r+\mu]\qquad(0\le r<s).
```
Suppose adjoining the left side to the right increases length by $`e>0`$. This lost length persists when $`r`$ increases a little. The old quotient injects into the new one because intersection with the old prefix recovers both old cuts. Choose $`r`$ a rational multiple of $`\mu`$ still below $`s`$, and use $`e`$ for the new loss. Take $`R>s`$, fine meshes containing $`r`$, and $`W`$ a multiple of $`r+\mu`$ on each mesh.

In the two-prime coordinates of Chapter 46 place $`W/(r+\mu)`$ disjoint copies of the offending kernel on consecutive blocks. Their direct sum lies in $`G_x^0`$ for every mesh point $`r\le x\le s`$, by the increasing placement rule. Meanwhile $`G_x\subseteq L_s[W]`$ because $`B[x]=L_s[x]`$ at those widths and scalar action respects the cut and the history.

It is tempting to multiply the single-block loss by the number of blocks immediately. That would require independence modulo $`G_x`$. Independence in the ambient direct sum is weaker. In the plane the two coordinate axes each lose one dimension modulo the diagonal, but their combined image in the quotient has dimension only one. We now rule out precisely such a cancellation for the placed blocks.

## 47.3 Why cancellation across block boundaries is impossible

Suppose a sum of terms from the blocks belongs to $`G_x`$. Present it as a sum of generators supported on mesh intervals of width $`x`$. At a boundary $`y`$ between two of the large blocks let $`P_y`$ be the partial sum of block terms strictly to its left. Let $`Q_y`$ be the sum of those generators whose intervals start before $`y`$. Consider $`P_y-Q_y`$.

From this expression its support ends no later than $`y+x`$, since a generator starting before $`y`$ extends at most $`x`$ further. From the complementary expression, the sum of the remaining generators minus the remaining block terms, its support starts at or after $`y`$. Hence it is supported in $`[y,\min(y+x,W))`$. It is a history solution, since both original sums were. This support fits a mesh interval of width $`x`$, using the last interval ending at $`W`$ when necessary. The block rule makes it a member of $`G_x`$. Thus $`P_y`$ belongs to $`G_x`$. Subtracting successive partial sums proves the same for each block term. In an abelian category the presentation can be taken after pulling back along the epimorphism from the direct sum of generators. Membership in a subobject descends along that epimorphism since the composite to the quotient is zero.

Now membership in $`G_x`$ implies membership in $`L_s[W]`$. The latter has the block rule, so each such term was in its own copy of $`L_s[r+\mu]`$. The kernel of the map from the independent block sum to the quotient by $`G_x`$ is therefore contained in the sum of the individual intersections. Subtract lengths to get
```math
|(G_x^0+G_x)/G_x|\ge We/(r+\mu).
```
This holds on the entire mesh interval from $`r`$ to $`s`$. Its normalized area has lower limit at least $`(s-r)e/(r+\mu)>0`$, contradicting Section 47.1. This proves Section 47.2. Both the positive interval of parameters and the number of independent copies were necessary. A single bad point, or one copy on a tape of diverging width, would have disappeared.

## 47.4 From the inclusion to a uniform upper bound

Suppose $`s>0`$ is regular. Write $`k_s(w)`$ for the kernel length on $`L_s[w]`$. It is convex. At a prime outside the history, the kernel has the block rule because powers act invertibly on the test slot. The backward increment of step $`h`$ for $`w\ge h`$ is the dimension of its first $`h`$ digits by division. These images increase under prefixes, proving convexity as in Chapter 36. The profile is Lipschitz by the ambient increment bound.

By the inclusion, $`k_s(r+\mu)=b(r)`$ for $`0\le r<s`$. Thus $`k_s(s+\mu)=b(s)`$ by continuity. Its left derivative there is $`b'_-(s)=|H_s|`$ by regularity. Convexity bounds the kernel below by the line of this slope, while optimality gives the exact final line of $`L_s`$. For $`w\ge s+\mu`$,
```math
\begin{aligned}
 k_s(w)&\ge b(s)+(w-s-\mu)|H_s|,\\
 |L_s[w]|&=b(s)+(w-s)|H_s|.
\end{aligned}
```
Subtract. The image has length at most $`\mu |H_s|`$ at every such width and hence at all smaller widths by nesting. To remove the history, multiply $`H_s[w]`$ by the powers clearing all conditions. This puts the sections in $`L_s`$ at a larger width and preserves image length by invertibility on the slot. Taking the join shows $`|(H_s)_{S_*}|\le\mu|H_s|`$. Since the test slot was arbitrary and $`H_s`$ has finite height, $`H_s\in\mathcal G_0`$.

At a positive atom the left derivative would give the rank of the least optimizer. The missing jump would invalidate the cancellation of the two linear terms. Use the density theorem instead. At regular thresholds at or below zero the optimizing cut is zero. At every regular $`s>w`$ we have $`B[w]=L_s[w]`$, so evaluation lies in $`(H_s)_{S_*}`$. The kernel identity holds at every width by Section 47.1. We have therefore verified exactly the hypotheses of Section 39.1. The closure is a folded square, including image containment at atoms. See [translation and block localization](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L43005-L43094) and [the regular threshold argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L43095-L43136).

**Dependency check.** To construct this first square we used the converse digit comparison of Chapter 44, disjoint-band injectivity and the arithmetic station comparison of Chapter 46. Section 42 used none of these additional properties of the initial square. It instead inherited the exact constrained section identities on individual intervals. This distinction allows iteration after the initial arithmetic coordinates have disappeared.
