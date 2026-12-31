# 9. Which monodromy powers must one test?

[Chapter 8](Monodromy.md) · [Guide](README.md) · [Chapter 10](Linked.md) · [Interactive laboratory](ranks.html)

The source asks for equality of ranks at **every** power in its [monodromy clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/NonSemisimple/Statement.lean#L53-L55). Nilpotence gives a dimension bound immediately. Can we find a smallest test tailored to the known object? This chapter and the next develop consequences of that question for these notes. We make no historical priority claim. The algorithms and optimality statements below are separate from the upstream theorem.

## 9.1 State the information budget first

Take the known object $`W`$ in Chapter 8 and write $`X`$ for the list of its Jordan block lengths, repeated according to multiplicity. The unknown object has list $`Y`$. For an arbitrary list define

```math
R_X(k)=\sum_{a\in X}(a-k)_+,\qquad
 S_X(k)=\#\{a\in X:a>k\}.
```

Here $`t_+=\max(t,0)`$. On a single chain $`N^k`$ kills the last $`k`$ entries, up to the length of the chain. This proves the formula for the rank. Taking first differences yields $`S_X(k)=R_X(k)-R_X(k+1)`$. In particular, $`S_X`$ decreases weakly and the number of blocks of length exactly $`a>0`$ is $`S_X(a-1)-S_X(a)`$.

Assume **equal dimension** and **one-sided dominance** throughout this chapter,

```math
R_X(0)=R_Y(0),\qquad R_X(k)\le R_Y(k)\quad\text{for every }k.
```

The latter is a prior theorem or promise. It cannot be verified by checking the proposed sample alone. A test at positive $`k`$ asks for the scalar rank $`R_Y(k)`$. Say that $`Q`$ **certifies** $`X`$ if, for every such $`Y`$, equality at all $`k\in Q`$ implies equality everywhere. We only ask whether the reference profile is correct. Identifying an arbitrary rival is a different task.

## 9.2 The sharp criterion

**Theorem 9.1.** For sorted positive lengths $`x_1\le\cdots\le x_m`$, the following are equivalent.

1. $`Q`$ certifies $`X`$.
2. Every integer interval $`(i,j]`$ with $`0\le i\le j`$ containing no test contains at most one length of $`X`$, counted with multiplicity.
3. $`Q`$ meets each closed interval $`[x_i,x_{i+1}]`$ for $`1\le i<m`$.

In particular, a repeated length forces a test at that exact power. A single block needs no tests under the promise.

**Proof of sufficiency.** Suppose a strict gap occurs. Pick a maximal consecutive run $`i+1,\ldots,j`$ on which $`R_Y>R_X`$. A left boundary exists by dimension at zero. A right boundary exists since both ranks vanish eventually. At $`i`$ and $`j+1`$ the profiles agree. Subtracting the first two rank values and then the last two shows

```math
S_X(i)\ge S_Y(i)+1,\qquad S_Y(j)\ge S_X(j)+1 .
```

The signs have opposite directions. Since $`S_Y(i)\ge S_Y(j)`$ we get $`S_X(i)-S_X(j)\ge2`$. The left side counts the lengths of $`X`$ in $`(i,j]`$. Agreement at all tests leaves this entire run test-free, contradicting condition 2. The argument explains why two lengths, with multiplicity, are the threshold.

**Proof of necessity.** Suppose a test-free interval contains two entries $`a\le b`$. Replace those two by $`a-1,b+1`$, dropping a zero if necessary. Dimension is preserved. For every $`k`$,

```math
R_Y(k)-R_X(k)
 =\mathbf 1_{k\le b}-\mathbf 1_{k<a}
 =\mathbf 1_{a\le k\le b}.
```

Every test misses the change, yet the competitor satisfies dominance. Finally two entries in any test-free interval include two adjacent entries of the sorted list, and a missed $`[a,b]`$ is itself $`(a-1,b]`$ on the integers. This proves all equivalences. $`\square`$

The displayed identity uses positive $`a`$. Zero-length placeholders can be removed before sorting. [RankGaps.lean](../../lean/RankGaps.lean) proves the equivalence of 1 and 2 even for unsorted lists with zeros. In that proof `leftEdge` and `rightEdge` find the run, `extractTwo` selects occurrences while preserving the profile, and `criterion` quantifies over all competitors. [ProbeSchedule.lean](../../lean/ProbeSchedule.lean) proves the consecutive-pair reduction and optimality.

## 9.3 The missed interval has a filtered matrix witness

One might worry that the numerical rival has no interpretation as an extension of the original blocks. Here is a direct construction. Use basis $`e_1,\ldots,e_b,f_1,\ldots,f_a`$. Set

```math
Ne_i=e_{i+1}\ (i<b),\quad Ne_b=0,\quad
 Nf_i=f_{i+1}\ (i<a),\quad Nf_a=e_a.
```

The $`e`$-subspace is invariant of length $`b`$ and its quotient has length $`a`$. The chain starting at $`f_1`$ continues through $`e_a,\ldots,e_b`$ and has length $`b+1`$. Put $`g_i=f_{i+1}-e_i`$ for $`1\le i<a`$. These vectors form a chain of length $`a-1`$, ending at $`Ng_{a-1}=0`$ when $`a>1`$. Modulo the long chain they project to the independent classes of $`-e_i`$, so the two chains together form a basis.

Assign levels $`i`$ to $`e_i`$ and $`i-1`$ to $`f_i`$. Every nonzero arrow raises level by one. Let $`F`$ act at level $`t`$ by $`q^{-t}`$. Then $`FNF^{-1}=q^{-1}N`$ and the graded object has exactly the same $`F`$-eigenvalues. This construction proves sharpness in the filtered linear problem with freely chosen levels. It does not assert that every such extension occurs for a prescribed number field, Galois representation or fixed local labelling.

## 9.4 Finding a minimum set, with a lower bound

Scan adjacent intervals in sorted order. Whenever the last chosen power lies strictly to the left of the current interval, choose its right endpoint. Start with the sentinel zero.

```python
def plan(lengths):
    xs = sorted(lengths)
    powers = []
    for a, b in zip(xs, xs[1:]):
        if not powers or powers[-1] < a:
            powers.append(b)
    return powers
```

**Theorem 9.2.** The scan returns a minimum-cardinality certifying set. Sorting costs $`O(m\log m)`$ and the scan is linear in the number of blocks.

**Proof.** Right endpoints never decrease. Hence a previous choice at least as large as the current left endpoint still lies inside. When a new point is chosen, retain the interval that forced it. Each retained interval begins strictly after the preceding retained interval ends. Any valid answer must hit those pairwise disjoint intervals, requiring at least one different point for each. The scan attains that bound. $`\square`$

Even a deterministic adaptive algorithm has this lower bound on the branch where every reported value agrees with $`X`$. If it stops earlier, the adversary from Theorem 9.1 answers every query on that branch identically.

**Worked example.** Take $`X=(1,2,2,4,6,9,9)`$. The forcing intervals for the scan are $`[1,2],[4,6],[9,9]`$. They give $`Q=\{2,6,9\}`$. Repetition forces 2 and 9, while 6 could be replaced by 4 or 5.

| Power | Reference rank | Rival after moving one box from 4 to 6 |
| --- | --- | --- |
| 0 | 33 | 33 |
| 2 | 20 | 20 |
| 4 | 12 | 13 |
| 5 | 9 | 10 |
| 6 | 6 | 7 |
| 9 | 0 | 0 |

Leaving out 6 without replacing it makes the rival invisible. A test returning zero still carries information. The unknown largest block could exceed nine.

## 9.5 Applying the result with the correct quantifiers

In [Chapter 8](Monodromy.md) the arithmetic argument supplies dominance for any attached $`V`$. Compute the list from $`W=\psi_v`$. A segment of length $`d+1`$ and degree $`e`$ contributes **$`e`$ copies** of that length to the scalar list. Apply Theorem 9.1, then the source equivalence. Within those hypotheses,

```math
V^{\mathrm{F\text{-}ss}}\simeq W
 \quad\Longleftrightarrow\quad
 R_V(k)=R_W(k)\quad(k\in\operatorname{plan}(X)).
```

This is a conditional consequence. The optimality in Theorem 9.2 is universal among profiles satisfying the two numerical promises. Fixed labels impose further restrictions. [Chapter 10](Linked.md) exploits precisely that difference.

**Problems.**

1. Remove dominance. For $`X=(2,4)`$ the scan asks only for $`k=4`$. Find a rival of the same dimension that passes.
2. For $`m`$ distinct lengths show that the minimum number of probes is $`\lfloor m/2\rfloor`$. Why can repeated lengths change this count?
3. The identity for first differences determines the full partition from all ranks. Does the smaller set also reconstruct any rival?

**Checks.** Six blocks of length one pass the test at four. For distinct lengths the scan chooses the second, fourth and subsequent even-numbered lengths. Two equal lengths produce a singleton interval. Finally, for $`X=(1,1,1,1)`$ the plan is just power one. Rivals $`(1,3)`$ and $`(2,2)`$ both give rank two there and differ at power two. Both are detected, but they cannot be distinguished by this sample.
