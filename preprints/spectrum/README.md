# All sumset sizes of four integers by Euclidean subtraction

**Research draft · 1 January 2027**

[Python evaluator](spectrum.py) · [Batch evaluator](batch.cpp) · [Complete rows for orders 1–30](sizes.txt) · [Independent checks](check.py) · [Lean proof and guide](Lean.md)

For a set $`A`$ of four distinct integers, let $`hA`$ consist of sums of exactly $`h`$ terms of $`A`$, with repetitions allowed. [Nathanson, Problem 10, p. 16](https://arxiv.org/pdf/2411.02365#page=16) asks for the full set of possible cardinalities and its own cardinality. We give a finite arithmetic formula for both, for every positive integer $`h`$. The formula is recursive. Each term in the rank-two part uses six bounded integers and second differences of tetrahedral numbers. No sumset needs to be formed.

The main difficulty is a fiber with many representations. Subtracting one for every colliding pair overcounts its loss. Instead, in each two-dimensional fiber we count primitive edges, unimodular triangles and parallelograms. Organizing their contributions by addition of adjacent lattice directions groups them into a short list of nonnegative corrections. The same list works at **every order** for the corresponding set.

**Verification.** The [combined Lean theorem](../../lean/Spectrum/Count.lean) proves the range and count for every positive order, starting from repeated addition. The [proof guide](Lean.md) explains the translation argument and gives the build and axiom checks.

**Scope.** This is a recursive parametrization and counting procedure. It does not give a simple polynomial in $`h`$ for the answer. Finite computability and polynomial search bounds for four elements were already known. Sections 3–5 prove the formula independently of such bounds. Section 7 explains prior work and verification. We make no priority claim.

## 1. Formula for the range and its cardinality

Use the convention

```math
 M_n=\begin{cases}\binom{n+3}{3}&n\ge0,\\0&n<0,\end{cases}
 \qquad
 B(n;a,b)=M_n-M_{n-a}-M_{n-b}+M_{n-a-b}.
```

Think of $`B`$ as counting quadruples of nonnegative integers of total $`n`$ with one coordinate below $`a`$ and a second below $`b`$. This follows by inclusion and exclusion. In particular, $`B`$ is nonnegative.

### Which parameters to use

For a row $`r\in\mathbb Z^4`$ with coordinate sum zero, put $`d(r)=\sum_i\max(0,r_i)=\|r\|_1/2`$. Write $`r'`$ for its last three coordinates. Form the list $`F_h`$ of all ordered pairs of zero-sum rows $`u,v`$ passing these three tests.

1. $`2\le p=d(u)\le q=d(v)\le h`$.
2. $`d(u+v)\ge q`$ and $`d(u-v)\ge q`$.
3. Write $`(a,b,c)=u'\times v'`$. Require $`\gcd(a,b,c)=1`$ and $`0,a,b,c`$ pairwise distinct.

Only the last three entries of each row need be chosen from $`[-h,h]`$. Test 3 gives a witness $`\{0,a,b,c\}`$ immediately. Negative entries are harmless. Translate by the minimum and sort if preferred.

### Which corrections to subtract

For two rows $`r,s`$ set $`w=r+s`$ and compute

```math
 \alpha(r,s)=\sum_{r_i<0<s_i}\min(-r_i,s_i),\qquad
 \beta(r,s)=\alpha(s,r).
```

Start the following rule once at $`(u,v)`$ and once at $`(u,-v)`$. Keep multiplicities, including when different calls give identical triples.

1. If $`\alpha=0`$ or $`\beta=0`$, stop this branch.
2. Otherwise record $`(d(w),\alpha,\beta)`$.
3. Continue at $`(r,w)`$ and $`(w,s)`$.

Write $`C(u,v)`$ for the resulting list. It contains at most $`p+q`$ entries. If only orders up to $`h`$ matter, a call with $`d(w)>h`$ can be dropped together with its descendants. Both assertions are proved below.

### Theorem 1

Define the integer

```math
 \Phi_n(u,v)
   = B(n;p,q)
       -\sum_{(d,\alpha,\beta)\in C(u,v)}
                          B(n-d;\alpha,\beta).
 \tag{1}
```

For every $`h\ge1`$ the answer to the range question is

```math
 \boxed{\displaystyle
 \mathcal R_{\mathbb Z}(h,4)=
 \{M_h\}\ \cup\
 \{M_h-M_{h-p}:2\le p\le h\}\ \cup\
 \{\Phi_h(u,v):(u,v)\in F_h\}.}
 \tag{2}
```

For the count, form the following polynomial using **ordinary addition**, with repeated terms allowed.

```math
 P_h(X)=X^{M_h}+\sum_{p=2}^h X^{M_h-M_{h-p}}
                   +\sum_{(u,v)\in F_h}X^{\Phi_h(u,v)}.
```

Set $`K_h=h+(2h+1)^6`$. An explicit arithmetic formula for the number of distinct sizes is

```math
 \boxed{\displaystyle
 N(h)=\sum_{j=3h+1}^{M_h}
    \left\lceil\frac{[X^j]P_h(X)}{K_h}\right\rceil .}
 \tag{3}
```

Indeed, there are at most $`K_h`$ terms before collection, so each summand is either zero or one. The lower bound $`3h+1`$ follows by iterating $`|S+T|\ge |S|+|T|-1`$ for nonempty finite integer sets. To see the inequality, first add the least element of $`T`$ to all of $`S`$, then add each remaining element of $`T`$ to the largest element of $`S`$. The upper bound $`M_h`$ counts the choices of multiplicities.

Equivalently, initialize a zero bit for every index $`j`$, set the bit at each exponent in turn and sum the bits. Formula (3) accounts for coincidences even across the three parts of (2). For example, both $`\{0,1,2,11\}`$ from the second part and $`\{0,3,5,9\}`$ from the third part give 36 at order five. The program keeps one actual witness at each occupied index.

**Simultaneous version.** To get all possible vectors $`(|A|,|2A|,\ldots,|hA|)`$, choose a single term in (2), keep all its parameters fixed, and evaluate that term at each $`1\le n\le h`$ with $`h`$ replaced by $`n`$ in the value only. This follows from the proof. Independent choices from individual ranges would lose information about which sizes can occur together.

## 2. A full row and a worked calculation

At order six the 51 attainable sizes are precisely

```math
 \{19,24,25,29,31,33,35\}
 \ \cup\ [37,43]\ \cup\ [45,49]\ \cup\ [51,54]
 \ \cup\ [56,76]\ \cup\ [78,84].
```

Here and below intervals are integral. For example, the missing size 55 lies outside the window treated by the [earlier seven-gap note](../seven/README.md).

For one calculation in the middle of the range, take

```math
 u=(-2,-1,1,2),\qquad v=(0,-4,3,1).
```

We have $`p=3,q=4`$ and the normal is $`(-5,-7,1)`$. The set becomes $`\{0,2,7,8\}`$ after translation and sorting. The first call at $`(u,v)`$ has no correction. The other call starts a chain.

| Input | Sum | Recorded triple |
| --- | --- | --- |
| $`(u,-v)`$ | $`w_1=(-2,3,-2,1)`$ | $`(4,1,2)`$ |
| $`(u,w_1)`$ | $`w_2=(-4,2,-1,3)`$ | $`(5,1,1)`$ |
| $`(u,w_2)`$ | $`w_3=(-6,1,0,5)`$ | $`(6,1,1)`$ |

Every unused child has a zero width. At order six the result is

```math
 B(6;3,4)-B(2;1,2)-B(1;1,1)-B(0;1,1)
      =54-5-2-1=46.
```

The same three corrections give $`4,10,19,29,38,46,54,62`$ at orders one through eight. For the count formula the first values are as follows.

| $`h`$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| $`N(h)`$ | 1 | 4 | 10 | 17 | 32 | 51 | 81 | 113 | 161 | 213 | 278 | 350 | 455 |

## 3. Why the list of parameters is exact

Let $`A=\{a_0,a_1,a_2,a_3\}`$, write $`a`$ for this ordered tuple, and define

```math
 X_n=\{x\in\mathbb Z_{\ge0}^4:\textstyle\sum_i x_i=n\},
 \qquad
 L=\{z\in\mathbb Z^4:\textstyle\sum_i z_i=0,\ a\cdot z=0\}.
```

The fibers of $`x\mapsto a\cdot x`$ on $`X_n`$ are the nonempty intersections of $`X_n`$ with cosets of $`L`$. This is a rank-two lattice since the two equations are independent. Call a nonzero relation active at order $`h`$ if $`d(z)\le h`$. Indeed, $`x,x+z`$ both belong to $`X_h`$ exactly when $`x`$ dominates $`z^-`$ coordinatewise, where $`z^-_i=\max(0,-z_i)`$. There are $`M_{h-d(z)}`$ such starts. Every nonzero relation has degree at least two because the entries of $`a`$ are distinct.

### Zero or one independent active relation

With none there are $`M_h`$ values. The set $`\{0,1,h+1,(h+1)^2\}`$ realizes this case by positional notation. If the active relations span a line, take its primitive generator $`u`$ in $`L`$. Each fiber is an unbroken string of steps $`u`$ by convexity. The number of strings equals the number of points minus the number of steps, giving $`M_h-M_{h-d(u)}`$.

For each $`2\le p\le h`$ take $`\{0,1,p,hp+1\}`$. Different multiplicities of the largest element give disjoint ranges, since the remaining terms contribute between zero and $`hp`$. On the first three elements the primitive relation is $`(p-1,-p,1)`$. This realizes the second part of (2). Both arguments apply unchanged at lower orders with the same witnesses and the convention $`M_n=0`$ for negative suffixes.

### Two independent active relations

Choose $`u`$ shortest nonzero in $`L`$ for the norm $`d`$. Choose $`v`$ shortest outside its line, breaking ties by minimizing the index of the lattice generated by $`u,v`$ in $`L`$. Thus $`2\le p\le q\le h`$, and $`v\pm u`$ both have degree at least $`q`$.

**They form a basis.** Otherwise some nonzero coset modulo $`\mathbb Zu+\mathbb Zv`$ has a representative $`z=\lambda u+\mu v`$ with both coefficients of absolute value at most $`1/2`$. We have $`\mu\ne0`$ by minimality of $`u`$, and $`d(z)\le(p+q)/2\le q`$. Replacing $`v`$ by $`z`$ either improves the degree or preserves it and reduces the index by the factor $`|\mu|`$, a contradiction.

Omitting the initial coordinate identifies $`L`$ with the integral kernel of the nonzero row $`(a_1-a_0,a_2-a_0,a_3-a_0)`$. Divide the latter by the gcd of its entries to form a primitive row $`b`$. Append to $`u',v'`$ any integer row $`z'`$ with $`b\cdot z'=1`$. These three rows form an integral basis of $`\mathbb Z^3`$, by subtracting the appropriate multiple of $`z'`$ from any vector to enter the kernel. Consequently $`u'\times v'=\pm b`$, proving Test 3.

**Converse.** Given any pair passing the tests, put $`b=u'\times v'`$ and take the set consisting of zero and the three entries of $`b`$. Its elements are distinct. An integer row $`z'`$ with $`b\cdot z'=1`$ exists by Bézout. The matrix of rows $`u',v',z'`$ has determinant one, so $`u',v'`$ span the entire integral kernel. Restoring the initial coordinate gives a basis of exactly the desired lattice. No assumption on the shortest vector of this constructed lattice is needed.

It remains to compute the number of fibers from a basis. This is the part where a pair count alone would fail.

## 4. A planar identity for each fiber

View a single nonempty fiber $`S`$ in its affine lattice, using any basis to put that lattice in bijection with $`\mathbb Z^2`$. Every lattice point in the convex hull of $`S`$ lies in $`S`$, since the original nonnegativity constraints are convex. Count the following **unordered** objects with vertices in $`S`$.

| Symbol | Object |
| --- | --- |
| $`V`$ | a point |
| $`E`$ | a segment with primitive difference, meaning no lattice point strictly inside it |
| $`T`$ | a triangle whose two edges from one vertex form a lattice basis |
| $`Q`$ | a parallelogram whose two adjacent sides form a lattice basis |

**Lemma 2.** For every such fiber, including a singleton or a collinear fiber,

```math
                       V-E+T-Q=1.
 \tag{4}
```

**Proof.** Choose a real linear functional with distinct values at the points. At $`x\in S`$ list in angular order all primitive steps $`r`$ with $`x+r\in S`$ and positive functional increment. These rays lie in an open half-plane. A list is empty exactly at the unique maximum, since a step to a higher point can be divided by its content and still stays in the convex hull.

Two successive steps $`r,s`$ form a basis. If their absolute determinant exceeded one, the half-open parallelogram on $`r,s`$ would contain a nonzero lattice point $`\lambda r+\mu s`$ with $`0\le\lambda,\mu<1`$. Both coefficients are positive by primitivity. Using the opposite point $`r+s-(\lambda r+\mu s)`$ if necessary makes their sum at most one. The triangle on $`x,x+r,x+s`$ then contains a point giving an intermediate ray, after dividing the step by its content. This contradicts succession.

Conversely, for a basis pair in the list, the two steps are successive exactly when $`x+r+s\notin S`$. If the fourth point is present it gives an intermediate ray. If it is absent, one original coordinate satisfies $`x_i+r_i+s_i<0`$ despite both single steps being feasible. Thus $`r_i,s_i<0`$. Any intermediate lattice step is $`ir+js`$ for positive integers $`i,j`$ by the basis property, and violates this same constraint.

A list of length $`k>0`$ has $`k-1`$ successive pairs. Summing the lengths counts $`E`$, each edge at its lower endpoint. Summing all basis pairs counts $`T`$, each triangle at its lowest vertex. Among these, the ones with fourth point present count $`Q`$, each parallelogram at its lowest vertex. Hence $`T-Q=E-(V-1)`$, as required.

For example, the four vertices of a unit lattice square give $`4-6+4-1=1`$. Both diagonals are counted as edges. The parallelogram term is essential.

## 5. From planar incidences to the subtraction rule

Sum (4) over all fibers in $`X_n`$. The left side becomes a count of objects placed anywhere in the simplex using lattice steps, and the right side is $`|nA|`$. We now organize those objects so every incidence has a precise multiplicity.

### 5.1. An index for all directions and basis pairs

A direction here is a primitive step up to sign. Draw the two sectors with initial ordered pairs $`(u,v)`$ and $`(u,-v)`$. At each node $`(r,s)`$ insert $`w=r+s`$ and recurse into $`(r,w)`$ and $`(w,s)`$. For now do this without pruning. Each node is a basis.

* Apart from the original two directions, every direction is inserted exactly once. In one sector the coefficients of an interior primitive vector are coprime positive integers $`(i,j)`$. If $`i=j`$ it is the current sum. Otherwise the larger coefficient determines the child, and rewriting in the child's basis subtracts the smaller from the larger. This ends at $`(1,1)`$.
* Every unordered pair of directions forming a basis occurs at exactly one node, except for the initial pair, which occurs at both roots. Two interior directions in opposite sectors cannot form a basis, since the absolute determinant is then a sum of two positive integer products. In a common sector, two nonnegative coordinate columns of determinant $`\pm1`$ are comparable coordinatewise unless they are the two axes. Indeed, for $`a>c`$ and $`d>b`$ we have $`ad-bc=(a-c)d+c(d-b)`$, which can equal one only for the axes. Subtract the smaller column from the larger to get the unique parent. This proves the assertion by descent.
* Every triangle counted in $`T`$ has three directions consisting of a node pair and its inserted sum, uniquely. Up to signs any two sides give the third by addition or subtraction. For a nonroot pair the difference up to sign is the other direction of its parent, by the preceding descent. For the two axes the two choices of diagonal belong to different roots. Thus every possible triangle belongs to a node. Within its sector the inserted column has strictly larger coordinate sum than either parent column, proving uniqueness. For that node the two translation types of triangle are $`\{0,r,w\}`$ and $`\{0,s,w\}`$. Indeed the edge in direction $`w`$ may be oriented as $`w`$, and its opposite vertex is then reached from its start by either $`r`$ or $`s`$.

A parallelogram is assigned using its **sides**, independently of either diagonal. For fixed unoriented basis directions there is just one translation type. Reversing a side translates the template.

### 5.2. The weight of a node

For a finite template of zero-sum steps containing zero, the number of translations into $`X_n`$ is $`M_{n-D}`$, with $`D`$ the sum of the coordinatewise deficits needed to make all vertices nonnegative. This follows by subtracting those compulsory multiplicities from the starting point. All translated vertices have the same image under $`x\mapsto a\cdot x`$.

Write $`d=d(w)`$. In one coordinate put $`\ell(t)=\max(0,-t)`$. Then

```math
 \begin{aligned}
 \max\{\ell(r_i),\ell(r_i+s_i)\}
    &=\ell(r_i+s_i)+\min(\ell(r_i),\ell(-s_i)),\\
 \ell(r_i)+\ell(s_i)
    &=\ell(r_i+s_i)+\min(\ell(r_i),\ell(-s_i))
                          +\min(\ell(s_i),\ell(-r_i)).
 \end{aligned}
```

These follow by checking the signs. The deficit of the parallelogram in one coordinate is $`\ell(r_i)+\ell(s_i)`$, since both sides can be used independently. Summing over coordinates now gives the entire contribution of a node.

| Object | Signed translation count |
| --- | ---: |
| New edge in direction $`w`$ | $`-M_{n-d}`$ |
| Triangle $`\{0,r,w\}`$ | $`+M_{n-d-\alpha}`$ |
| Triangle $`\{0,s,w\}`$ | $`+M_{n-d-\beta}`$ |
| Parallelogram $`\{0,r,s,w\}`$ | $`-M_{n-d-\alpha-\beta}`$ |

Their sum is $`-B(n-d;\alpha,\beta)`$. Initially there are $`M_n`$ points and the two original edge families cost $`M_{n-p}+M_{n-q}`$. We charged the initial parallelogram twice, so restore it once with $`+M_{n-p-q}`$. The starting expression is therefore $`B(n;p,q)`$. This gives (1) before pruning. For any fixed order only finitely many objects exist, so the grouping does not involve any convergence assumption.

### 5.3. Why the recursion stops

A coordinate contributes to $`\alpha`$ only when the signs there are strictly negative and positive, in that order. A child with that sign pattern must inherit it from its parent. The same holds for the reverse pattern. Thus if either width vanishes, all terms below it vanish as well.

For a stronger bound, assign to a pair the energy

```math
               e(r,s)=\sum_{r_i s_i<0}(|r_i|+|s_i|).
```

In one opposed coordinate with magnitudes $`x,y`$, the two children have total energy $`\max(x,y)`$ there if $`x\ne y`$ and zero if $`x=y`$. In an unopposed coordinate they have zero. Consequently

```math
 e(r,w)+e(w,s)+\alpha+\beta\le e(r,s).
```

Each recorded node costs at least two units. The two roots together have energy at most $`2(p+q)`$ since each coordinate is opposed at most once. Thus termination holds and the entire list satisfies

```math
 \sum_{C(u,v)}(\alpha+\beta)\le 2(p+q),
 \qquad \#C(u,v)\le p+q .
 \tag{5}
```

Finally, $`d(w)\ge\max(d(r),d(s))`$ at the two roots by Test 2. This property propagates to both children. Indeed $`2d(w)\le d(r+w)+d(s)`$ since $`2w=(r+w)+s`$, and likewise with $`r,s`$ exchanged. The shifts along each branch never decrease, proving the order cutoff. This finishes the proof of Theorem 1.

## 6. Consequences and cost

### 6.1. A single generating function for the whole profile

Fix a pair from Test 3 with a reduced basis as above and its associated set $`A`$. Summing (1) over $`n`$ gives the formal power series

```math
 \sum_{n\ge0}|nA|t^n =
 \frac{(1-t^p)(1-t^q)
       -\sum_{C(u,v)}t^d(1-t^\alpha)(1-t^\beta)}
      {(1-t)^4}.
 \tag{6}
```

The convention is $`0A=\{0\}`$. Each correction subtracts a shifted rectangular array of terms from the numerator after division by $`(1-t)^2`$. In particular the coefficient of eventual linear growth is

```math
           pq-\sum_{C(u,v)}\alpha\beta=\max A-\min A .
 \tag{7}
```

To justify the second equality, translate $`A`$ to minimum zero and write $`D=\max A`$. The gcd of the translated set is one by Test 3. Its elements generate every residue modulo $`D`$ by nonnegative sums, since negatives can be replaced by repeated additions in a finite group. Fix one such representative $`s_j`$ with length $`l_j`$ per residue. For $`n\ge\max l_j`$, all $`s_j+kD`$ with $`0\le k\le n-l_j`$ occur by padding with zero. Thus $`|nA|=Dn+O_A(1)`$ by comparison with $`[0,nD]`$. Each box in (1) has eventual slope equal to its area, by summing the choices of its two bounded coordinates. This proves (7).

For example, the three rectangles in Section 2 remove $`2+1+1`$ from $`3\cdot4`$, leaving diameter eight. More generally (7) shows that the two-independent-relation part always has normalized diameter at most $`pq\le h^2`$. This last bound was already known. It provides a separate way to check small orders by direct enumeration.

### 6.2. Aggregate cost for a single order

The following estimate concerns computing the range and count in one pass at a **single** $`h`$. Use a word model with $`O(\log(h+2))`$ bits per word and a constant number of words for any quantity bounded by a fixed power of $`h+2`$.

There are $`O(h^6)`$ row pairs to test. Equation (5) alone would allow $`O(h^7)`$ correction work. In fact the total number of recorded nodes over all pairs is $`O(h^6)`$, as follows.

Fix a location in one of the two unpruned trees. In coordinates relative to the root rows, its current pair has the form

```math
 r=i u+j v_*,\qquad s=k u+l v_*,
 \quad il-jk=1,\quad i,j,k,l\ge0,
 \qquad v_*=\pm v .
```

Put $`m=i+j`$ and $`n=k+l`$. Each ordered pair $`(m,n)`$ occurs at most once per tree, since the child operations on the pair of sums are $`(m,m+n)`$ and $`(m+n,n)`$ starting from $`(1,1)`$. Subtraction determines the unique history.

At a recorded node there are two distinct opposed coordinates, one of each orientation. For either of them, say $`a`$, invert the determinant-one matrix. Opposite signs give

```math
 |u_a|+|(v_*)_a|=n|r_a|+m|s_a|\le 2h.
```

There are $`O(h^2/(mn))`$ possibilities for that coordinate pair since both magnitudes are positive. Choose the two coordinates in a bounded number of ways, choose a third freely in $`O(h^2)`$ ways and recover the fourth by the zero-sum conditions. Thus at most $`O(h^6/(m^2 n^2))`$ inputs record this node. Summing over all positive $`m,n`$ gives the claim. Calls that stop immediately add at most two per recorded node plus the roots.

The arithmetic therefore takes $`O(h^6)`$ word operations **apart from gcd tests**, and $`O(h^6\log(h+2))`$ including ordinary Euclidean gcd. The range uses $`O(h^3)`$ flags. A depth-first stack uses $`O(h)`$ entries. The polynomial in (3) need never be stored symbolically. The Python implementation also stores representatives and groups candidate rows by degree. These bounds are in the numerical order $`h`$ and do not assert polynomial time in the bit length of $`h`$.

## 7. Reproduction and status

From this directory, with Python 3.10 or newer, run

```sh
python spectrum.py 6 --witnesses
python check.py 13
```

The Python evaluator removes only symmetries and impossible rows. A row belonging to a passing pair is primitive because a common divisor of its entries would divide all minors. It has support at least three by distinctness. Sort the first row, choosing the lexicographically smaller sorted sign. Within ties sort the second row, choosing its sign so that the first nonzero entry is negative. To see the two operations are compatible, look at the first tie block containing a nonzero entry and choose a sign giving a negative entry in that block before sorting. Every pair is therefore represented. For the sorted first row $`(a,b,c,d)`$ we need $`a<0`$, $`3b\le -a`$ and $`2c\le -a-b`$, which are the bounds in `grids`. All remaining exact tests are applied in `frames`.

[The checker](check.py) does two different checks.

* For every generated pair up to the supplied limit, verify (5), (7) and the cutoff, and compare (1) with direct iterated addition at several orders, including an order above the limit. At limit 13 this gave **111,823 pairs and 400,462 comparisons**, with up to 17 corrections in one list.
* For each order through the limit, form sumsets directly for every primitive set $`\{0,a,b,c\}`$ with $`0<a<b<c\le h^2`$ up to reflection, and add the explicit witnesses for ranks zero and one. Section 6.1 proves this covers the range. The comparison tests equality of entire rows and checks every returned witness. All rows through 13 matched, including agreement with the batch output. The diameter bound also follows independently by expanding a two-by-two minor after decomposing the two zero-sum rows into $`p,q`$ unit differences respectively. Each resulting minor is $`0`$ or $`\pm1`$, and each difference of two heights is also such a minor by changing the omitted coordinate.

For a faster batch computation use

```sh
g++ -std=c++14 -O3 batch.cpp -o batch
./batch 30 > sizes.txt
```

The C++ program implements the same formula with a different row loop. Each line in [sizes.txt](sizes.txt) gives the order, the number of distinct sizes, then all sizes compressed into disjoint inclusive intervals. The file ends at order 30 for illustration. The theorem and Python method have no such cutoff. The C++ sample limits batches to 100 as an implementation choice. It can be slow well before that limit.

The [Lean development](../../lean/Spectrum.lean) proves Equations (1)–(3) for the stated rank-two parameters and the full range and count, including the cases of active rank at most one. It uses a direct count of preferred successors in place of Lemma 2. The planar proof of Lemma 2, the runtime estimate and the separate Python and C++ code have not been formally verified.

### Context

* M. B. Nathanson, [Problems in additive number theory, VI](https://arxiv.org/abs/2411.02365), Section 6, Theorem 9 and Problem 10. The three-point answer has only a single relation degree. See also [Compression and complexity for sumset sizes in additive number theory](https://arxiv.org/abs/2505.20998) on finite computation.
* H. Shin, [Iterated-sumset spectra](https://arxiv.org/abs/2609.01690), especially Lemma 3.1 and Proposition 3.3 for the diameter bound and the low-rank terms. E. Zhang, [Exact diameter compression for four-point sumset cardinalities](https://arxiv.org/abs/2610.02216), determines the optimal universal interval. Our formula uses the individual relation degrees and corrections instead of looping over that interval.
* [Sumsets and Projective Curves](https://doi.org/10.1007/s00009-022-02108-0) gives the Hilbert-function interpretation. I. Peeva and B. Sturmfels, [Syzygies of codimension 2 lattice ideals](https://doi.org/10.1007/PL00004645), give important prior work on codimension-two lattice geometry. Equation (6) is a Hilbert series. The incidence proof here does not require a minimal free resolution.

**Disclosure.** OpenAI ChatGPT (Codex) developed this draft, proof and code in response to the repository owner's request. Lean checks the stated range and count. The exposition and the relationship to prior results still need independent review.
