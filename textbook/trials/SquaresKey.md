# Arithmetic squares · worked solutions

Mark out of 60. Keep this file separate from [the examination](Squares.md) until a first submission is saved. Give credit for equivalent arguments. A numerical answer without the requested proof receives only the marks explicitly assigned to that calculation. This test covers individual implications. It cannot establish a reader's ability to prove strong BSD independently.

## 1. Removing the invisible summand

Let $`k_i=\dim(X\cap P_i)`$ and $`l_i=\dim(\pi_{Q_i}X)`$. The kernel of projection is the intersection, so $`k_i+l_i=\dim X`$ and $`0\le k_i\le2`$. Hence $`l_i/i\to r`$ for any representative with limiting length $`r`$. Its limiting degree, whenever defined, is at most $`6-r`$. Adjoin $`P_i`$ to $`X`$ at each index. The discrepancy is at most $`2/i`$, so the class stays the same. Projection stays unchanged and the marked intersection now has dimension two. Thus $`6-r`$ is attained. The zero class has maximum six and the normalized degree is $`-r`$. The zero spaces and the marked planes alone give respective unnormalized limits zero and six for the same class.

The whole degree minus the degree of $`X`$ is
```math
3(2-k_i)-\frac{i-2-l_i}{i}
 \ \ge\ -\frac{i-k_i-l_i}{i}.
```
The difference between the two sides is $`(2-k_i)(3+1/i)`$. Thus $`c=-1`$ works and is sharp on cuts containing $`P_i`$ with positive codimension. Award two marks for the rank calculation and upper bound, two for attainment, one for the normalization and ambiguity, and two for the quotient estimate.

## 2. The inverse of the section count

Forward differences of the given row are $`1,1,3,3,4,6`$. Each summand $`(w-d)_+`$ gains one exactly when $`w\ge d`$. Taking successive differences of those cumulative counts starting at zero gives multiplicities $`1,0,2,0,1,2`$. Thus the list is $`(0,2,2,4,5,5)`$ up to permutation. The same operation recovers every list supported through five, proving uniqueness. Without width six we still know every entry below five. Any number of extra fives, including zero, would be compatible if the rank is unknown.

At positive indices the error is bounded by $`(1+2+1)\epsilon=4\epsilon`$. At zero the bound is $`2\epsilon`$. Thus $`\epsilon<1/8`$ suffices for nearest-integer recovery. A weak inequality at the endpoint would permit ties. Award two marks for the list, two for the general proof, one for missing data and two for the error argument.

## 3. Optimizers and the price of changing parameter

Set $`I=P\cap T`$, $`J=P+T`$. Supermodularity gives $`d(I)+d(J)\ge d(P)+d(T)`$. Modularity gives $`|J|-|T|=|P|-|I|`$. In changing the two test cuts from $`P,T`$ to $`I,J`$, the gain in the parameter terms is exactly $`(t-s)D(P,T)`$. The total gain is at most $`a+b`$ by definition of shortfall. Therefore
```math
D(P,T)\le\frac{a+b}{t-s}.
```
Take the zero and whole cuts of a line of length one, $`d(X)=-u|X|`$ with $`s<u<t`$. Put $`P`$ equal to the whole and $`T`$ equal to zero. The shortfalls are $`u-s`$ and $`t-u`$. They are positive and their sum is $`t-s`$, giving equality.

If the objective changes everywhere by at most $`\eta`$, the maximum changes by at most $`\eta`$, by taking suprema in the two pointwise inequalities. The value of a new optimizer also changes by at most $`\eta`$. Its old shortfall is therefore at most $`2\eta`$. Award three marks for the bound, two for sharpness, and two for the uniform perturbation estimate.

## 4. The obstruction to commuting kernels with quotients

Let $`K=\ker f`$ and $`\bar f:B/A\to S/U`$. Restrict $`f`$ to $`f^{-1}(U)`$ and pass to residues modulo $`f(A)`$. The result is an exact sequence
```math
0\longrightarrow K/(K\cap A)\longrightarrow\ker\bar f
 \longrightarrow (U\cap f(B))/f(A)\longrightarrow0.
```
For onto, lift a value in $`U\cap f(B)`$. For the middle kernel, if a representative has value $`f(a)`$ with $`a\in A`$, subtract $`a`$ to get a representative in $`K`$. The only elements of $`K`$ lost on passage to $`B/A`$ are in $`K\cap A`$.

The necessary and sufficient condition is $`U\cap f(B)=f(A)`$. It is enough that $`f(A)=U`$, but this can be stronger than needed. With $`B=S`$ a plane, $`A=0`$, $`f`$ the identity and $`U`$ a line, the original kernel is zero and the new one has dimension one. For the lower endpoint of an interval, both widths $`s+w`$ and $`s+w-\mu`$ are on its final line when $`w\ge\mu`$. The difference of section lengths is then $`\mu`$ times its rank, the full realized length, so evaluation supplies the needed lifts. At smaller widths inject by prefix into width $`\mu`$. Award three marks for exactness, one for the sharp condition, one for the example and two for the width argument.

## 5. Translation invariance from two lengths

Write $`P=\log3`$ or $`\log5`$. Additivity and the given whole-period value imply
```math
F(x,y)+F(y,y+P)=F(x,x+P)+F(x+P,y+P).
```
Both sums equal $`F(x,y+P)`$. Cancel the periods to obtain translation invariance by $`P`$, hence also by $`-P`$. The two periods have irrational ratio, since a rational relation would equate positive powers of distinct primes. Their integer combinations approximate zero by nonzero numbers. Indeed reducing $`M+1`$ multiples of the second modulo the first gives two in one of $`M`$ equal subintervals. Their difference after subtracting a multiple of the first is nonzero and smaller in absolute value than the first period divided by $`M`$. Multiples of this difference approximate any displacement.

The bound controls a change in either endpoint by nine times its displacement. Thus continuity gives invariance for every real translation. The continuous additive function $`u\mapsto F(0,u)`$ on positive lengths is linear by first computing its values on positive rationals and passing to the limit. Its slope is two. The answer is $`2(y-x)`$. For just one period integrate $`2+\cos(2\pi t/\log3)`$ over the interval. The integrand lies between one and three and has mean two over a period. Award two marks for cancellation, two for density, two for continuity and linearity, and one for the counterexample.

## 6. The endpoint correction on an uneven mesh

Write $`\Delta_i=z_i-z_{i-1}`$. Reversing the order in the finite sum gives
```math
\sum_i\delta_i z_i=\sum_j(R-s_{j-1})\Delta_j
 =\sum_j(W-s_j)\Delta_j-(W-R)M+\sum_j\delta_j\Delta_j.
```
Since $`\Delta_j\ge0`$ and their sum is $`M`$, the last term is at most $`hM`$. Substitution gives the desired estimate with $`K=1`$. Put the entire increase at a longest interval, take $`E=0`$ and choose $`C=s_jM`$ for that index. All inequalities become equalities, proving sharpness for $`M>0`$.

Let $`U,V`$ be the two separate areas and $`Z`$ the area of the sums. Then
```math
2Z-U-V\le 2hM+4E.
```
The left side is the sum of the nonnegative weighted discrepancies. Each absolute length difference is bounded by discrepancy, so the same bound applies to the absolute area difference on every prefix. Equality at the last point alone permits different earlier cuts. In a plane take two different lines until the last point, then let both families become the whole plane. For an example with different earlier lengths, take zero and a line before the last point. Both pairs are increasing. Award three marks for the identity, two for sharpness, two for discrepancy, and two for the prefix conclusion and counterexample.

## 7. Two distinct tests on a polynomial tape

The width-preserving change of variables $`(f,g)\mapsto(f,f+g)`$ is its own inverse. It identifies the solution space with $`x^2V[w-2]\oplus(x+1)^3 V[w-3]`$. Its dimension is $`(w-2)_++(w-3)_+`$, giving delays two and three.

The irreducible quadratic $`H`$ is coprime to both factors. Dividing a vanishing pair by $`H`$ therefore preserves the two constraints. The kernel dimension is $`(w-4)_++(w-5)_+`$. The image dimension is the original count minus that number. It is three at width four and four at width five, so width five is the first surjective width.

Modulo $`x^2`$ the first component vanishes identically, and the second transformed component vanishes precisely when the free polynomial in the second summand is divisible by $`x^2`$. Thus the kernel has dimension $`(w-2)_++(w-5)_+`$. The target of dimension four is never filled. For $`w=3`$ the pair $`(x^2,x^2)`$ passes both constraints and vanishes, while division by $`x^2`$ gives $`(1,1)`$ which fails the first constraint. Award three marks for the change of coordinates and dimensions, three for the coprime calculation, and three for the failed test with its witness.

## 8. Balancing the cells and balancing a reading

Rounding entries down to multiples of four leaves only four in the top left cell. Row deficits in units of four are $`(1,2)`$ and column deficits are $`(1,1,1)`$. Assign the first missing column label to the first row, the other two to the second. One resulting table is
```math
\begin{pmatrix}8&0&0\\0&4&4\end{pmatrix}.
```
Keep the four retained inputs and permute the discarded labels to fill those counts. The second marginal is $`(1/2,1/4,1/4)`$, so it is not balanced. A prefix of a uniform binary word must be uniform on a power-of-two number of outputs. Equal positive marginal counts are required as well as divisibility by the cell size. The repair leaves this distinction intact.

For the separate flip, condition on the trigger. Either reading is fair under both values of the trigger, proving independence of the trigger from each. Given either reading the other is opposite with probability $`1/8`$. Thus both conditional entropies equal $`-(1/8)\log(1/8)-(7/8)\log(7/8)`$ and the distance is at most twice the square root of this number. Award three marks for repair and retention, two for the prefix obstruction and two for the independent entropy calculation.
