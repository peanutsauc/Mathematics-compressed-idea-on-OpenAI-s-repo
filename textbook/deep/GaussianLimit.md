# 48. Gaussian flags and a balanced refinement

## 48.1 What a model adds

The folded square of Chapter 47 already has the degree bounds of Chapter 43. A [model](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L8464-L8474) additionally requires a [Gaussian family](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L4392-L4437) of height-zero states on this same register. For a real finitely supported vector $`\theta`$ of address coefficients we must have
```math
M(0)=0,\qquad
 d(M(\theta),M(\eta))=\sqrt{\log2}\,\|\theta-\eta\|_2,
 \qquad \mathrm{law}(M(\theta))=\mathcal N(0,(\log2)\|\theta\|_2^2).
```
The score law is measured with total length one. Address permutations must transport the coefficients, and a gate away from the support must fix the flag. On a finite address set all its own gates must fix both signed indicator totals. The positive total must also be fixed by gates that leave the indicated bits unchanged. We use the complete height-zero flag cone with its joint score distance, unique geodesics and continuous score-law map from the flag theory used in Chapters 16 and 28.

The arithmetic input here is a [ray certificate](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L29449-L29490) in the simultaneous construction. It supplies arrays of flags, a mesh, Gaussian approximation in quadratic Wasserstein distance, Euclidean distance estimates and tests for permutations. We derive a real family and the conditional entropy inequality from those data. Establishing that such arrays can be chosen in the arithmetic construction is an earlier problem.

## 48.2 From a letter to an actual register cut

A letter is an allowed upper cut of a certificate flag, including the endpoints. Write $`\ell`$ for its normalized component length with the certificate weights. Assign $`U_\omega`$ to label $`\omega`$ and repeat it over every spectator index. Pack the lanes before taking standard parts. For each fixed finite diagram the [transport lemma](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L41165-L41221) supplies neutral tape cuts of length $`wu`$ and compatible slot cuts of length $`\mu u`$, where $`u=\operatorname{st}\mathbb E_\omega\ell(U_\omega)`$. At critical width evaluation identifies the two by injectivity and length.

The repeated letter makes the slot cut invariant under every spectator matrix. For scalar stability between allowed widths choose an auxiliary slot critical at the positive target width. The source evaluates into its assigned cut. Intertwining with the scalar and injectivity at the target force membership on the target tape. Width zero is immediate. These tape cuts thus form a module. Its rank is $`u`$ and its lengths already equal the upper bound $`wu`$ for its saturation. Consequently it is saturated, of height zero, and its register cut $`\widehat U`$ belongs to $`\mathcal G_0`$ by equality on the slots.

A gate $`\gamma`$ reindexes a second assignment by $`\gamma^{-1}`$ on labels. On width $`a`$ a standard power of two, the finite transport identity computes the intersection divided by $`a`$ as the following average. Send $`a`$ to infinity and use compatibility of saturation with meets and cost-zero invertible gates. We obtain
```math
|\widehat U\cap\gamma\widehat{U'}|=
 \operatorname{st}\mathbb E_\omega
 \ell(U_\omega\cap U'_{\gamma^{-1}\omega}).
```
This formula for pairs is essential. Knowing all single score distributions would leave the distance between two different presentations undetermined. See [intersections of transported cuts](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L43137-L43224).

## 48.3 A limit in the actual cone

Write $`B=\lceil Q_0(1.17)\rceil`$ for the number of independent base packets in a working packet and $`f=Q_0(4)`$. Round the finitely many coefficients on the certificate mesh and repeat in the same positions in all $`B`$ base packets. Give all remaining positions coefficient zero. The unrounded squared norm is $`B\|\theta\|_2^2`$. Divide the certificate scores by $`\sqrt B`$. The certificate errors are at most $`f^{-8}/\sqrt B`$ after rescaling. Rounding changes the rescaled vector norm by at most mesh times square root of the support size. Both errors are infinitesimal. The same comparison works for indicators on $`O(B)`$ positions, using their rescaled norms.

To produce a genuine state, for standard $`j>0`$ clip at $`\pm 2^j`$ and round down with step $`2^{-j}`$. The intersection formula makes the finite upper cuts nested, because an intersection for nested letters has the smaller length. For two such rounded flags, even on different meshes, it gives all joint upper tails. Subtract adjacent rows and columns, adding back the common corner, to recover every cell of the table. Thus the mean squared distance computed from the table is the standard part of the certificate value for the clipped scores.

Let $`Z`$ have the target Gaussian law. Distance to a fixed interval is 1-Lipschitz, so a quadratic Wasserstein coupling bounds the root mean square rounding and clipping error in standard part by
```math
2^{-j}+\big(\mathbb E (|Z|-2^j)_+^2\big)^{1/2}.
```
This tends to zero by square integrability. Comparing two resolutions with the same original scores proves that these flags are Cauchy. Completeness gives $`M(\theta)`$. Continuity of laws and of distance proves the identities of Section 48.1. The zero input gives the zero flag. This also explains the danger of discarding rare labels before controlling large scores.

Position permutations give equivariance. A positive indicator uses the certificate test for permutations preserving the partition by its indicated bits, allowing permutation of the parts. The negative indicator uses the complementary partition. A fixed finite gate repeated across packets has a description shorter than $`f`$, using its table and the packet dimensions. These tests give both signed invariances on a set, and invariance of the positive total when its bits are left unchanged. A gate on disjoint addresses fixes both signs of each supported coordinate axis. By uniqueness it fixes the segments between fixed flags and positive radial dilations. Every finitely supported coefficient vector is built from such axes by midpoints and positive dilations. This proves the remaining support rule. See [repeated readings](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L43225-L43302).

## 48.4 How to refine two balanced readings

A balanced reading of finitely many independent fair bits is uniform on its image. A bijective recoding makes it a block of coordinate bits. Its positive flag $`F[Y]`$ pulls back the positive indicator total of those coordinates. The partition invariance just proved makes the flag independent of recoding. Let $`H`$ be Shannon entropy with natural logarithms, and write $`H(Y\mid Z)=H(Y,Z)-H(Z)`$. We claim
```math
d(F[Y],F[Z])\le\sqrt{H(Y\mid Z)}+\sqrt{H(Z\mid Y)}.
```
For $`Z=Y+UV`$ modulo two with independent fair bits $`Y,U,V`$, the joint counts out of eight are $`3,1,1,3`$. Both readings are balanced, but the joint reading is not. Treating the joint table as four equal cells would give the wrong conditional entropy.

Repeat the pair independently in all $`B`$ base packets. Fix a standard $`\epsilon>0`$ and put
```math
k=\left\lceil B(H(Y,Z)+\epsilon)/\log2\right\rceil.
```
The working packet has at least $`k`$ bits. Both repeated marginal entropies are at most $`k\log2`$. In each joint atom of mass $`p`$ keep mass $`2^{-k}\lfloor 2^kp\rfloor`$. Each retained cell has an integer number of inputs. Since the repeated marginals are uniform on powers of two, every row and column deficit is a multiple of $`2^{-k}`$.

Make a list of column labels repeated according to the column deficits in cell units. Cut the list into consecutive rows with the prescribed row deficits. Total lengths agree. Assign the discarded inputs in each row to the resulting cells, permuting the second values among discarded inputs only. The second marginal is unchanged because the list contains the original multiset of missing column labels. The first marginal never moved. [GaussianLimit.lean](../../lean/GaussianLimit.lean) proves the row lengths and the flattening identity for arbitrary lists, including zero rows.


```lean
theorem cells (counts : List Nat) (labels : List α)
    (h : counts.sum = labels.length) :
    ∃ table : List (List α), table.map List.length = counts ∧
      table.flatten = labels :=
  ⟨rows counts labels, row_sizes _ _ h, keep_columns _ _ h⟩
```

For example, row deficits $`(2,0,3)`$ and discarded labels $`(1,2,2,0,1)`$ yield $`(1,2)`$, the empty row, and $`(2,0,1)`$. The point is existence of a balanced refinement after a small change. The algorithm makes no claim of minimal change.

## 48.5 Why the change disappears

The information of the repeated outcome is a sum of $`B`$ independent copies of $`-\log p_{YZ}`$ on its positive support. The variable is bounded because the original table is finite. Its mean is $`H(Y,Z)`$. For the centered variable $`X`$, Taylor expansion gives $`\log\mathbb E e^{tX}\le Ct^2`$ for small positive $`t`$. Choose $`t`$ with $`Ct^2<t\epsilon/2`$. Exponential Markov bounds the mass above $`B(H(Y,Z)+\epsilon/2)`$ by $`\exp(-c_\epsilon B)`$ for some $`c_\epsilon>0`$. The remaining outcomes have probability at least $`\exp(-B(H(Y,Z)+\epsilon/2))`$, so there are at most its reciprocal many. Each loses less than $`2^{-k}`$. Thus the discarded fraction is bounded by
```math
e^{-c_\epsilon B}+e^{-B\epsilon/2}.
```

Apply the resulting permutation in every one of the $`L=\lceil d_0^{0.000003}\rceil`$ working packets of a label, leaving the inert bits fixed. The changed label fraction is at most $`L`$ times that bound. It is infinitesimal since $`\log L=o(B)`$ by the scales of Section 43.2. For fixed clipping the scores are bounded, so the intersection identity makes the distance from the old second flag zero in standard part. Removing clipping by Section 48.3 identifies the two flags in the real cone.

Split each repaired joint atom into cells of mass $`2^{-k}`$. The cell index is now a balanced $`k`$-bit reading refining both repeated marginals. Either marginal can be made a prefix by ordering the cells inside its fibers. To use the certificate tests, choose all rounding, matching, subdivisions and extensions of recodings lexicographically. The original finite tables, packet dimensions and integer $`k`$ suffice to describe the algorithms. Their descriptions have length $`O(1+\log B+\log k+\log Q_0(1.16))<f`$. Their running times play no role. After aligning positions the transition between the two presentations of the common refinement preserves its partition. The positive-indicator test therefore gives one flag for the refinement.

## 48.6 Returning to the controlled flip

The two prefix presentations give distances to that flag of
```math
\sqrt{\operatorname{st}(k\log2/B)-H(Y)},\qquad
 \sqrt{\operatorname{st}(k\log2/B)-H(Z)}.
```
Indeed the indicators differ exactly on the extra coordinates. Apply the triangle inequality through their common flag. Since $`\operatorname{st}(k\log2/B)=H(Y,Z)+\epsilon`$, sending $`\epsilon`$ to zero proves the claimed inequality.

If a bit flips when $`j`$ distinct other bits are all set, the trigger has probability $`p=2^{-j}`$. Conditional on the controls both readings are fair, so the trigger is independent of either. Each conditional entropy is $`h_{\rm bin}(p)=-p\log p-(1-p)\log(1-p)`$ with zero terms defined by continuity. Hence
```math
d(F[Y],F[Z])\le 2\sqrt{h_{\rm bin}(2^{-j})}
 \le 2\sqrt{1+j\log 2}\,2^{-j/2}.
```
For the last step use $`-(1-p)\log(1-p)\le p`$ by $`\log x\le x-1`$ at $`x=1/(1-p)`$. At $`j=0`$ there is only a relabelling of the same partition and the first bound is zero. See [the balanced refinement and final estimate](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L43303-L43445).

Keep the register fixed and retain the prescribed menus. Chapters 43, 47 and 48 give the initial model with both budgets and the flip estimate, conditional on the simultaneous arithmetic inputs of Section 43.1 and the flag theory. Chapter 42 supplies the separate reconstruction implication. This moves two assumptions of Chapters 27 and 33 back to explicit earlier results. The existence of the arithmetic certificates, the remaining field and switch estimates and the general rank comparison in strong BSD are still outside this derivation.

## 48.7 Returning to the strong BSD question

Suppose the estimates of this chapter have been proved for one common model. What has been gained for an elliptic curve? The controlled flip supplies a bound for the reading flags of a change supported on a small set. Together with the model operations this enters the continuity and approximation arguments in Chapters 28–32. Chapter 33 also needs the two separate estimates on degrees from Chapter 43. Only with the additional switch and arithmetic data of Chapters 17–19 does this line of reasoning reach the conditional finiteness statement.

A useful oral examination is to grant finiteness for a fixed curve and then ask for the leading coefficient. In a minimal normalization the still separate target over the rationals is
```math
\frac{L^{(r)}(E,1)}{r!}
 =\frac{\Omega_E\,\operatorname{Reg}_E\,|\mathrm{Sha}(E)|\prod_p c_p}
 {|E(\mathbb Q)_{\rm tors}|^2},
 \qquad r=\operatorname{rank} E(\mathbb Q).
```
Here the real period integrates the absolute Néron differential over the entire real locus, the regulator uses the free Mordell–Weil lattice and $`c_p`$ are the Tamagawa numbers. The formula presupposes the matching vanishing order. Knowing the finiteness of the group whose order occurs on the right does not identify the analytic coefficient on the left. Section 13.12 describes the integral comparison, normalization and sign issues. A change by a factor of two in a putative determinant generator already changes its valuation at two. No estimate on the displacement of a reading flag determines that generator.

For a test of the geometry alone, close the book and try the [square examination](../trials/Squares.md). Then work through Chapter 49 with the code hidden and derive the dimension sequence before running the finite checks.
