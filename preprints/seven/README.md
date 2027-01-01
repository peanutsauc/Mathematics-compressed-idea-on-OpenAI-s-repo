# Seven below the maximum for four-element sumsets

**Research note · 1 January 2027** · [Constructions](Witnesses.md) · [Lean lemmas](../../lean/SevenGap.lean) · [Checks](check.py) · [Repository](../../README.md)

Let $`A`$ be a set of four distinct integers. Write $`hA`$ for the set of sums of exactly $`h`$ terms from $`A`$, allowing repetitions. There are $`M_h=\binom{h+3}{3}`$ unordered choices of summands. Call $`\Delta_h(A)=M_h-|hA|`$ the defect. Our question is which small defects are possible.

**Theorem.** Put $`D_h=\{\Delta_h(A): A\subset\mathbb Z,\ |A|=4\}`$. Then

```math
 \begin{aligned}
  D_h\cap[0,12]&=\{0,1,\ldots,12\}\setminus\{7\}
       &&(h\ge4),\\
  D_h\cap[0,19]&=\{0,1,\ldots,19\}\setminus\{7\}
       &&(h\ge6).
 \end{aligned}
```

For $`h=3`$, the set $`\{0,1,3,4\}`$ gives every integer from 0 through 12, so the defect is $`20-13=7`$. Thus 4 is the first order from which the exclusion always holds. At $`h=10`$, for example, every size from 267 through 286 occurs except 279.

**Context and status.** This is a proposed solution to the seven-gap pattern within [Nathanson's Problem 10](https://arxiv.org/abs/2411.02365), which asks for the whole range. An [Ideosphere study](https://ideosphere.ai/papers/mcr-h4) records the pattern at orders 4, 5 and 6. We use the relation viewpoint of [Shin, §2](https://arxiv.org/abs/2609.01690) and [E. Zhang, §§2–3 and 6–7](https://arxiv.org/abs/2610.02216). In particular Zhang already uses reduction modulo two to bound the diameter when four directions are present. Our argument uses the small overlap forced by parity to exclude that configuration **at every diameter** when the defect could equal seven. We make no priority claim. This is a research draft, with selected arithmetic steps verified in Lean. The problem of all attainable sizes is outside the theorem.

## 1. Count the loss within each fiber

Write $`A=\{a_0,a_1,a_2,a_3\}`$. The map

```math
 X_h=\{x\in\mathbb Z_{\ge0}^4:\textstyle\sum_i x_i=h\}
       \longrightarrow hA,\qquad x\longmapsto a\cdot x
```

is a projection of integer points in a simplex. A fiber of size $`t`$ loses $`t-1`$ values, but contributes $`\binom t2`$ colliding pairs. Thus the pair count gives an upper bound for the defect. For a lower bound, select a real linear functional and count points that have a neighbor of strictly larger functional value in the same fiber. Each fiber retains at least one maximizer.

The lattice of differences is

```math
 L=\{z\in\mathbb Z^4:\textstyle\sum_i z_i=0,\ a\cdot z=0\},
 \qquad d(z)=\sum_i z_i^+=\tfrac12\sum_i|z_i|.
```

The two defining rows are independent, so $`L`$ is free of rank two. Every nonzero relation uses at least three coordinates. Support two would imply equality of two elements of $`A`$.

Call $`\{z,-z\}`$ active when $`0<d(z)\le h`$, counting multiples separately. For a chosen sign, an edge from $`x`$ to $`x+z`$ has the unique form $`x=z^-+w,\ x+z=z^++w`$ with $`w\in X_{h-d(z)}`$. It contributes one of $`M_{h-d(z)}`$ pairs. Its starting points are all distinct. Orient a linear functional to increase on $`z`$. The lower bound above then shows

```math
                 \Delta_h(A)\ge M_{h-d(z)} .
```

In particular any relation of degree at most $`h-2`$ forces defect at least ten. This is the simplex version of counting chain starts in [Chapter 11](../curve/Alphabet.md).

## 2. Two relations of degree one below the limit already cost eight

Assume $`h\ge4`$ and defect at most seven. All active vectors have degree $`h-1`$ or $`h`$. Since $`2(h-1)>h`$, they are primitive in $`L`$, and different unsigned directions are independent.

Suppose $`u,v`$ both have degree $`h-1`$ and represent different directions. For each of the four choices of signs, take the coordinatewise overlap of their negative parts, summed over coordinates. Summed over the four choices this is

```math
           \sum_i\min(|u_i|,|v_i|)\le 2(h-1).
```

In each coordinate at most one sign choice contributes. Choose signs with overlap at most $`(h-1)/2<h-2`$. A common starting point would dominate the coordinatewise maximum of the two negative parts. Its coordinate sum would exceed $`2(h-1)-(h-2)=h`$. Thus the two lists of four starts are disjoint.

Independence gives one linear functional increasing on both signed vectors, by prescribing value one on each and extending linearly. Its eight distinct nonmaximizers force defect at least eight. Contradiction.

Hence **at most one** active direction has degree $`h-1`$. If there are at most three active directions in total, the pair count is at most $`4+1+1=6`$. A defect of seven therefore requires at least four.

## 3. The parity obstruction

Take any four distinct unsigned directions. They are primitive, so their images in $`L/2L`$ are nonzero. That two-dimensional space over $`\mathbb F_2`$ has only three nonzero elements. Choose two representatives $`p,q`$ with equal residue. Both

```math
                   r=(p+q)/2,\qquad s=(p-q)/2
```

belong to $`L`$. Independence makes them nonzero and independent. The triangle inequality gives $`d(r),d(s)\le h`$. By §2 their degrees sum to at least $`2h-1`$.

The identity $`|x+y|+|x-y|=2\max(|x|,|y|)`$ gives

```math
 \begin{aligned}
 C&=\sum_i\min(|p_i|,|q_i|)\\
  &=2\big(d(p)+d(q)-d(r)-d(s)\big)\le2.
 \end{aligned}
```

Each support has at least three elements among four, so they share at least two coordinates. Each shared coordinate contributes at least one. Therefore equality holds everywhere. In particular

- both degrees are $`h`$,
- both supports have size three, with two common positions and one private position each,
- the smaller absolute coefficient at each common position is one.

A degree-$`h`$ triple with zero sum has absolute entries $`h,j,h-j`$ for some $`1\le j<h`$. It has at most one unit entry since $`h\ge4`$. Thus each vector supplies precisely one of the two shared units, at opposite positions. Its absolute entries are $`1,h-1,h`$.

Now orient each vector so its private entry is positive. Private entries are even since $`p\equiv q\bmod 2L`$. The following are the only possibilities after ordering the common positions first.

| Parity | $`p`$ | $`q`$ |
|---|---|---|
| $`h`$ even | $`(-1,1-h,h,0)`$ | $`(1-h,-1,0,h)`$ |
| $`h`$ odd | $`(1,-h,h-1,0)`$ | $`(-h,1,0,h-1)`$ |

In both rows $`p+q=k(-1,-1,1,1)`$ for a positive integer $`k`$. The two weighted equations imply $`a_0+a_1=a_2+a_3`$. This is a relation of degree two, contradicting §1. **Four directions are impossible.** The defect, if at most seven, is at most six. ∎

The exclusion proof uses neither experimental data nor an upper bound on the diameter. The same proof applies to four distinct points in a torsion-free abelian group. The relation lattice then has rank at most two and cancellation of $`k`$ still holds.

## 4. Attainment and checks

[The companion proof](Witnesses.md) constructs all the other asserted defects. Its finite part uses [233 explicit witnesses](small.csv) for orders 4 through 16. Each row is a positive certificate for the set $`\{0,a,b,c\}`$. The only negative assertion is proved above. To verify the file, run from the repository root with Python 3.10 or newer and the pinned Lean toolchain

```sh
python preprints/seven/check.py
lake build SevenGap
```

The script checks each certificate by counting triples and also by repeated binary shifts. It samples the infinite constructions separately. [SevenGap.lean](../../lean/SevenGap.lean) proves the scalar overlap identity, orientation inequality, equality case, support bound, oriented sign pattern, cancellation of the two equations and final numerical bound. The fiber and lattice arguments and the existence constructions are written proofs. The Lean file does not certify the entire theorem.
