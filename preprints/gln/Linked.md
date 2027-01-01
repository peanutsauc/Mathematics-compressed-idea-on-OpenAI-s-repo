# 10. A smaller test when the segment labels are known

[Chapter 9](RankTests.md) · [Guide](README.md) · [Laboratory](ranks.html) · [Exact checks](monodromy.py)

Two copies of the same length force a test in the scalar model. Two identical segments on the same line, by themselves, need no tests under the labelled order. This apparent contradiction is a useful way to appreciate the strength of the comparison in the submission.

We will prove an optimal criterion for the full upper set of a fixed multisegment. The proof combines the source's first-step argument, reconstructed in §10.3, with a sampling argument developed here. Everything through §10.5 is finite combinatorics. The application to arithmetic uses the hypotheses of [Chapter 8](Monodromy.md).

## 10.1 The data and the claim

A line consists of a fixed Weil label and a coset of $`\mathbf Z`$ in the real exponent axis. Give the line a positive integer degree $`e`$ and choose an origin. A segment on it is an inclusive integer interval $`[a,b]`$. Shifting the origin shifts all endpoints equally. A multiset $`X`$ of such objects has, on each line, the counts

```math
C_X(i,j)=\#\{[a,b]\in X:a\le i\le j\le b\}.
```

Write $`X\preceq Y`$ if on every line the diagonal counts agree and $`C_X(i,j)\le C_Y(i,j)`$ for every $`i\le j`$. The [source coordinate calculation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Constituents/ZelevinskyOrderRealExponents.lean#L13-L35) and [count_cut](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Constituents/ZelevinskyOrderRealExponents.lean#L55-L67) identify these with multiplicities in labelled cuts. The scalar rank sums along a diagonal of this table,

```math
R_X(k)=\sum_{\text{lines }L}e_L\sum_i C_{X,L}(i,i+k).
```

Each segment contributes its length minus $`k`$, truncated at zero, times its degree. Finiteness makes all sums finite. An upward comparison can never cancel a positive increase on one line against a loss on another.

**Definition 10.1.** A linked pair is a pair on the same line, ordered so that

```math
a<c\le b+1,\qquad b<d,\qquad [a,b],\ [c,d]\in X .
```

Put $`h=b-c+1`$, the size of the intersection, and $`L=d-a+1`$, the size of the union. Associate to this pair the closed interval of positive powers

```math
J=[h+1,L-1]=[b-c+2,d-a].
```

**Theorem 10.2.** A set $`Q`$ certifies equality against **every** $`Y\succeq X`$ if and only if it intersects all these intervals from the starting multiset $`X`$. Here certification means that agreement of scalar ranks on $`Q`$ forces $`Y=X`$. No enumeration of possible targets is required.

The quantifiers concern all multisegments above $`X`$. If an arithmetic problem admits fewer targets, the rule is still sufficient. Its minimality in that smaller class would need a realization theorem for the rivals.

## 10.2 How a move changes a rectangle

Replace $`[a,b],[c,d]`$ by their union $`[a,d]`$ and intersection $`[c,b]`$, omitting the latter when empty. Denote the result by $`X'`$. For $`i\le j`$, subtracting the four interval indicators gives

```math
C_{X'}(i,j)-C_X(i,j)=
 (\mathbf1_{a\le i}-\mathbf1_{c\le i})
 (\mathbf1_{j\le d}-\mathbf1_{j\le b})
 =\mathbf1_{a\le i<c}\mathbf1_{b<j\le d}.
```

Thus one move adds one to every cell of a rectangle, and nowhere else. Since $`c\le b+1`$, it misses the main diagonal. So $`X\preceq X'`$. The differences $`j-i`$ taken on this rectangle fill every integer from $`(b+1)-(c-1)`$ to $`d-a`$. These are exactly the powers in $`J`$. There are no holes since the difference of two integer intervals is an integer interval.

Alternatively, put $`u=c-a`$ and $`v=d-b`$. The lengths change from $`h+u,h+v`$ to $`h,h+u+v`$. At any power the rank gain divided by the degree is

```math
(h+u+v-k)_++(h-k)_+-(h+u-k)_+-(h+v-k)_+ .
```

This gain is positive precisely for $`h<k<h+u+v`$. [SegmentCuts.lean](../../lean/SegmentCuts.lean) proves the rectangle formula, diagonal invariance, nonnegativity and strict window with arbitrary positive degree. Compare the source's [union_inter](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Constituents/ZelevinskyOrderRealExponents.lean#L106-L125).

This already proves necessity in Theorem 10.2. If $`Q`$ misses one interval, perform just that move. Every sampled rank stays fixed.

## 10.3 Why a strict comparison always admits a first move

The difficult direction is that an arbitrary strict comparison must contain an entire such rectangle. The next proof unpacks the choices in [MultisegmentRanks.pair](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Constituents/MultisegmentRanks.lean#L24-L59). It also explains why picking any linked pair can overshoot the target.

Work on a line where the counts differ. Such a line exists by the inversion formula in Chapter 8. Put $`D(i,j)=C_Y(i,j)-C_X(i,j)`$. It is nonnegative, finitely supported on $`i\le j`$, and zero on the diagonal. We seek a rectangle inside the positive entries of $`D`$.

**Step 1. Find a row with a known boundary.** Let $`a`$ be the smallest row index with a positive entry. Choose the largest $`k`$ with $`D(a,k)>0`$. Then $`k>a`$, $`D(a,k+1)=0`$ and the preceding row vanishes for every column in use.

**Step 2. Find the left segment.** For $`a\le j\le k`$, subtract row $`a-1`$ from row $`a`$ and compare columns $`j,k`$. The result is

```math
D(a,j)-D(a,k)
 =\#Y\{l=a,\ j\le r<k\}-\#X\{l=a,\ j\le r<k\},
```

where $`(l,r)`$ denotes a segment's endpoints. At $`j=a`$ the left side is negative, so $`X`$ has a segment starting at $`a`$ and ending before $`k`$. Take the largest such end $`b`$. For $`b<j\le k`$ the subtracted count of $`X`$ is zero. Hence $`D(a,j)\ge D(a,k)>0`$ across that row interval.

**Step 3. Extend the positive row downwards.** The four-corner identity for $`a\le i\le j`$ and $`b<j\le k`$ is

```math
D(i,j)-D(a,j)-D(i,k+1)+D(a,k+1)
 =\#Y\{a<l\le i,\ j\le r\le k\}
 -\#X\{a<l\le i,\ j\le r\le k\}.
```

It follows by counting exactly which segments survive the row difference and the column difference. Whenever the last count vanishes, $`D(i,j)\ge D(a,j)>0`$. Apply this at $`i=j=b+1`$. Since the diagonal must be zero, some segment of $`X`$ starts in $`(a,b+1]`$ and ends in $`(b,k]`$.

**Step 4. Find the right segment.** Among those segments pick one $`[c,d]`$ of smallest start $`c`$. For $`a\le i<c`$ and $`b<j\le d`$, the last count in Step 3 vanishes by minimality of $`c`$. Consequently $`D(i,j)>0`$ throughout the required rectangle. The pair obeys the linking inequalities. Replacing it as in §10.2 increases $`C_X`$ by exactly one inside this rectangle and keeps $`X'\preceq Y`$. This proves the first-step lemma. $`\square`$

The submission [constructs the intermediate family](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Constituents/ZelevinskyOrderRealExponents.lean#L126-L154) and [iterates](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Constituents/ZelevinskyOrderRealExponents.lean#L158-L167). In integer coordinates one can use the sum of all remaining count differences as a termination measure. Each move reduces it by $`(c-a)(d-b)>0`$. This gives a whole chain, but we need only its first step.

## 10.4 Finish the optimality argument

Suppose $`Y\ne X`$. The lemma chooses a linked pair of $`X`$ with $`X\preceq X'\preceq Y`$. For every $`k`$ in that pair's interval, positivity gives $`R_X(k)<R_{X'}(k)\le R_Y(k)`$. A set hitting every interval detects this strict change. This proves sufficiency.

List all linked pairs of the reference, sort their intervals by right endpoint and run the greedy scan of Chapter 9. Again, each chosen endpoint comes with a disjoint forcing interval. The result is optimal. For $`m`$ segments and $`p`$ linked pairs, direct enumeration and sorting use $`O(m^2+p\log(p+1))`$ time and $`O(p)`$ extra space. Positive degrees affect the size of the change, never the set of powers at which it is strict.

[LinkedTests.lean](../../lean/LinkedTests.lean) makes the boundary of the formal proof explicit. Its `FirstStep` record requires all strict rivals to increase on one listed interval, and each listed interval to have a rival changing nowhere outside it. The theorem `characterize` converts these hypotheses into a hitting criterion. `best` proves both correctness and the universal lower bound for the sorted scan. The extraction of the first rectangle in §10.3 is a written proof here. Our local Lean project has no dependency on the upstream classification.

## 10.5 A comparison you can check by hand

Take one degree-one line with $`X=\{[0,2],[2,4],[6,6],[6,6]\}`$. Its lengths are $`1,1,3,3`$. The scalar plan must test powers 1 and 3. With endpoints retained, there is only one linked pair. The singleton points at 6 are separated from 4 by a gap and are identical to each other. The linked pair has $`h=1`$ and $`L=5`$, so **any one of powers 2, 3 or 4 suffices**. The right-endpoint algorithm chooses 4.

| Power | 0 | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- | --- |
| Starting family | 8 | 4 | 2 | 0 | 0 | 0 |
| Union, intersection and two singletons | 8 | 4 | 3 | 2 | 1 | 0 |
| Increase | 0 | 0 | 1 | 2 | 1 | 0 |

On the other hand, putting each of those two length-three segments on its own line removes the last linked pair. Zero tests suffice under labelled comparability. Identical length data can therefore give different optimal answers.

## 10.6 Falsification exercises

1. Use the same line with $`[0,0],[1,1],[2,2]`$. A move may create another possible move. Why is it safe to ignore the later interval? For target $`[0,1],[2,2]`$, which first choice overshoots?
2. Allow a line of degree zero. Which direction of the proof fails?
3. Drop the order hypothesis while retaining the support. Find two incomparable families undetectable even with every scalar rank.

**Checks.** Both initial pairs force power 1. Joining the last two singletons first increases $`C(1,2)`$ beyond the target, illustrating why the rectangle must be chosen carefully. Degree zero makes a genuine first move invisible to scalar ranks, destroying sufficiency. The two three-point examples in [§8.4](Monodromy.md) answer the last problem.

Run [monodromy.py](monodromy.py) to compare the rule to all rivals on two small grids. The oracle forms the labelled cuts directly, groups by support and compares all pairs within each group. Although the enumeration starts with at most four segments, no upper rival is lost. On each line the difference in cardinalities between cuts zero and one is the number of segments. An upward move cannot increase it. Equality of support confines the endpoints to the original grid.

[Next · What makes a family compatible?](Companions.md) · [Try the laboratory](ranks.html) · [Return to the guide](README.md)
