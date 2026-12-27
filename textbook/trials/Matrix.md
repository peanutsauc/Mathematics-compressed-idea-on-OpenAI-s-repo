# M. An analytic function from a singular matrix

## M.1 The problem

Let $`A`$ and $`B`$ be square integer matrices of size $`m`$. The rank of $`A`$ over $`\mathbb Q`$ is $`s`$, and $`r=m-s`$. Suppose a function $`F`$ is holomorphic on the open right half-plane and extends holomorphically across zero. On the half-plane it satisfies $`|F(z)|\le C(1+|z|)^N`$ for some constants $`C,N>0`$.

An instrument reports the values of $`F`$ at positive integers $`n`$ in a fixed infinite arithmetic progression. For one fixed positive integer $`b`$ these reports lie in $`b^{-1}\mathbb Z`$. The only accuracy guarantee is
```math
F(n)-\det(A+nB)\longrightarrow 0
```
along the progression. The error is absolute. No rate is given.

**First task.** Determine whether these measurements force a zero of order at least $`r`$ at the origin. Find a test for exact order $`r`$ and an invariant expression for $`|F^{(r)}(0)|/r!`$ in terms of the integral map $`A`$ and the perturbation $`B`$. Include the cases $`r=0`$ and $`s=0`$.

**Concrete case.** Take
```math
u=(1,2,-1)^{\mathsf T},\qquad A=6uu^{\mathsf T},
\qquad B=\operatorname{diag}(2,3,5).
```
Compute the coefficient, including its sign. Give a second calculation using the local losses of Section 8.9. What would go wrong if two independent integer null vectors were used without checking their index?

**Second task.** Try to disprove your answer by changing one hypothesis at a time. Consider a growing denominator, a sparse sequence of samples, a growth condition only on the positive real axis, and an estimate on the relative error alone. Keep the same concrete matrices in all four experiments.

**Before turning the page.** Record an attempted proof. In particular, explain how data moving away from the origin could determine even one Taylor coefficient there. A calculation of the polynomial determinant alone does not settle the problem about $`F`$.

## M.2 When does an approximate observation become exact?

Put $`P(z)=\det(A+zB)`$. Expansion over permutations shows that $`P`$ has integer coefficients and degree at most $`m`$. For every reported $`n`$, the difference $`F(n)-P(n)`$ belongs to $`b^{-1}\mathbb Z`$. Whenever it is nonzero its absolute value is at least $`1/b`$. The error tends to zero, so every sufficiently late sample satisfies $`F(n)=P(n)`$.

**A failed proof.** The identity theorem for holomorphic functions requires a limit point inside the domain. No point of the open half-plane has a neighborhood containing infinitely many positive integers if we choose that neighborhood bounded. After the change of variable $`w=(z-1)/(z+1)`$ the samples approach $`1`$, still outside the open disk. Exactness alone has not solved the problem.

What distinguishes this sequence from a sparser one? The map sends a sample at $`n`$ to a real point $`a_n`$ whose distance to the boundary is $`1-a_n=2/(n+1)`$. On an arithmetic progression these distances have divergent sum. We will prove that a bounded function cannot afford this many zeros unless it vanishes identically.

## M.3 A uniqueness theorem proved from finite products

**Lemma.** Let $`h`$ be bounded and holomorphic on the unit disk. If it vanishes at distinct real points $`0<a_j<1`$ with $`\sum_j(1-a_j)=\infty`$, it is identically zero.

**Proof.** Suppose otherwise. Divide by the finite power of $`w`$ giving the exact order at zero. The result $`g`$ is still bounded, by compactness on $`|w|\le1/2`$ and direct estimation outside. It satisfies $`g(0)\ne0`$. Write $`M=\sup |g|`$.

For any fixed number $`k`$ of zeros, put
```math
D_k(w)=\prod_{j=1}^k\frac{a_j-w}{1-a_jw}.
```
The factors are holomorphic on a neighborhood of the closed disk. Each has modulus one on the unit circle, as is seen by squaring the absolute values. After filling the removable singularities, $`g/D_k`$ is holomorphic in the disk. For $`\max_{j\le k}a_j<R<1`$, the maximum principle gives
```math
\frac{|g(0)|}{\prod_{j=1}^k a_j}
 \le\frac{M}{\min_{|w|=R}|D_k(w)|}.
```
As $`R`$ tends to one the minimum tends to one by uniform continuity of this **finite** product. Thus $`|g(0)|\le M\prod_{j=1}^k a_j`$. Since $`\ln a_j\le -(1-a_j)`$, the products tend to zero. This contradicts $`g(0)\ne0`$. No infinite product of functions had to be constructed.

**Application.** Choose an integer $`L\ge\max(m,N)`$. For $`\Re z>0`$ one has $`|1+z|^2\ge1+|z|^2\ge(1+|z|)^2/2`$. Therefore
```math
h(w)=\frac{F(z)-P(z)}{(1+z)^L},\qquad z=\frac{1+w}{1-w},
```
is bounded and holomorphic on the disk. Discarding finitely many samples gives the zeros required by the lemma. Hence $`F=P`$ on the half-plane. On a small disk about zero the extension and $`P`$ agree on the open right half of the disk, so the ordinary identity theorem now identifies their germs.

This step consumes the location of the samples, uniform growth throughout the domain, and the common denominator. It uses no rank calculation.

## M.4 Finding the right derivative

One might try to differentiate the determinant by writing $`\det(A)\operatorname{tr}(A^{-1}B)`$. At a singular matrix the expression is undefined. Even the right order of differentiation is still unknown. We need coordinates in which every forced zero is visible.

View $`A`$ as a map between two copies of $`\mathbb Z^m`$. Define
```math
K=\ker A,\qquad Q=\mathbb Z^m/A\mathbb Z^m,\qquad
T=Q_{\rm tors},\qquad C_0=Q/T.
```
Both $`K`$ and $`C_0`$ are free of rank $`r`$. Apply $`B`$ to a vector of $`K`$, then project to $`C_0`$. Call this map $`\beta:K\to C_0`$. Its determinant in integral bases has a well-defined absolute value. Changing either basis multiplies the determinant by a unit of $`\mathbb Z`$.

**Theorem.** Under the assumptions in M.1 all coefficients of degrees less than $`r`$ vanish and
```math
\frac{|F^{(r)}(0)|}{r!}=\#T\cdot|\det\beta|.
```
The order is exactly $`r`$ if and only if $`\beta`$ is invertible over $`\mathbb Q`$. We count the zero germ as having infinite order. If the order is exact, the second factor is also the finite index $`[C_0:\beta K]`$.

**Proof.** Choose unimodular matrices $`U,V`$ such that $`UAV=\operatorname{diag}(d_1,\ldots,d_s,0,\ldots,0)`$ is the Smith form, with positive nonzero entries. Write $`D=\operatorname{diag}(d_1,\ldots,d_s)`$. In the resulting bases
```math
U(A+zB)V=
\begin{pmatrix}
 D+zX& zY\\
 zZ& zW
\end{pmatrix}.
```
The last $`r`$ source columns of $`V`$ are an integral basis of $`K`$. The last $`r`$ target coordinates after applying $`U`$ give the free quotient. In those bases $`W`$ is the matrix of $`\beta`$.

Factor $`z`$ from each of the last $`r`$ columns. At zero the remaining matrix is block upper triangular with diagonal blocks $`D,W`$. Thus its determinant at zero is $`(\prod_i d_i)\det W`$. The signs of $`\det U,\det V`$ are the only changes incurred. Smith form also gives $`\#T=\prod_i d_i`$. This proves the coefficient formula since M.3 identified $`F`$ with the polynomial. A square map of free lattices has nonzero determinant exactly when its rational extension is invertible, and Smith form computes the resulting index.

When $`r=0`$ the second determinant is empty and equals one. When $`s=0`$ the torsion group is trivial, $`A=0`$ and the answer reduces to $`|\det B|`$. In particular, the coefficient formula does not presuppose the exact order.

**A further failure.** For $`A=\operatorname{diag}(1,0)`$ and $`B`$ interchanging the two basis vectors the map $`\beta`$ is zero. The polynomial is $`-z^2`$. A vector can leave the kernel through the first-order perturbation and only contribute at a later order. Nullity alone gives only a lower bound.

## M.5 A coefficient computed three ways

For the example, $`u`$ is primitive because its first entry is one. The image of $`A`$ is $`6\mathbb Zu`$ and its saturation is $`\mathbb Zu`$. Thus $`Q`$ has torsion of order six and $`C_0=\mathbb Z^3/\mathbb Zu`$. The kernel is the perpendicular lattice of $`u`$ with basis
```math
k_1=(-2,1,0)^{\mathsf T},\qquad k_2=(1,0,1)^{\mathsf T}.
```
Indeed the equation $`x+2y-z=0`$ has the unique solution $`yk_1+zk_2`$ for each integer pair $`(y,z)`$.

**First computation.** Identify $`C_0`$ with the dual lattice $`K^*`$ by taking dot products with $`k_1,k_2`$. This map from $`\mathbb Z^3`$ is onto since the second and third standard vectors have images $`(1,0)`$ and $`(0,1)`$. Its kernel is exactly $`\mathbb Zu`$. Thus $`\beta`$ has matrix
```math
(k_i^{\mathsf T}Bk_j)_{ij}
   =\begin{pmatrix}11&-4\\-4&7\end{pmatrix}.
```
The determinant is $`77-16=61`$. The coefficient has magnitude $`6\cdot61=366`$. For real $`z>0`$, $`6uu^{\mathsf T}+zB`$ is positive definite. Its determinant is positive, so the leading coefficient is $`+366`$. The second derivative is $`732`$.

**Second computation.** For a nonzero integer matrix of rank $`s`$, Section 8.9 gives
```math
s\sum_p D_{A,p}=\sum_{i=1}^s\sum_p v_p(d_i)\ln p
              =\ln\#T .
```
For $`A`$ the only nonzero Smith factor is six. Its slopes are $`\ln 2,\ln 3`$ at the two contributing primes. For the two-by-two matrix of $`\beta`$, the entries have gcd one and the determinant is the prime $`61`$. Its only nonzero slope is $`\tfrac12\ln61`$ at $`61`$. The two losses therefore yield
```math
\ln\left|[z^2]F\right|=\sum_p D_{A,p}+2\sum_p D_{\beta,p}
                     =\ln 2+\ln3+\ln61 .
```
More generally, in the exact-order case, the right side is $`s\sum_pD_{A,p}+r\sum_pD_{\beta,p}`$ with the terms of rank zero omitted. This equality is a matrix statement. It uses the exact Smith formula on a unit segment. A bound on the sum of the losses would give only a bound on the coefficient.

**Third computation.** Expand the determinant by multilinearity in the columns. Choosing two columns from $`6uu^{\mathsf T}`$ kills a term because the columns are proportional. Choosing no such column gives $`30z^3`$. Choosing one gives
```math
6z^2(1^2\cdot3\cdot5+2^2\cdot2\cdot5+(-1)^2\cdot2\cdot3)
 =366z^2 .
```
This checks both the sign and the factorial without using the lattice formula.

**A hidden factor of nine.** Replace $`k_1,k_2`$ by $`3k_1,k_2`$. They are independent over $`\mathbb Q`$ and still span the full kernel modulo two. Their lattice has index three, so the determinant of the pairing on these vectors is $`9\cdot61`$. Both arguments of the pairing have changed. Using this number in the first computation predicts $`3294`$ in place of $`366`$. If only the source of a map changed while the target basis stayed fixed, the factor would instead be three. This distinction determines which saturation check is required.

## M.6 Four ways to falsify an argument

Keep $`P(z)=366z^2+30z^3`$. Each experiment violates one part of M.1 while preserving the rest. All four functions still have order two. The discrepancy is therefore invisible to a test of vanishing order.

**Growing denominators.** Add $`z^2 2^{-z}`$ to $`P(z)`$. This is polynomially bounded in the right half-plane. At positive integers the error $`n^2/2^n`$ is rational and tends to zero. Its reduced denominator is unbounded since $`v_2(n)\le\log_2 n`$. The leading coefficient increases by one.

**Sparse sampling.** Use the branch of the logarithm real on the positive ray. Add
```math
z^2\sin\left(\frac{\pi}{\ln3}\log\frac{1+z}{2}\right).
```
The argument of the sine has bounded imaginary part throughout the right half-plane, so the sine is bounded there. At $`n=2\cdot3^j-1`$ for $`j\ge0`$ the observations are unchanged integers. At zero the added coefficient is $`\sin(-\pi\ln 2/\ln3)\ne0`$. The corresponding distances $`2/(n+1)`$ now have finite sum. This counterexample concerns these particular sparse points.

**Growth on one ray.** Add $`z\sin(\pi z)`$ to $`P(z)`$. All positive integer values are unchanged and growth on the positive real ray is polynomial. The extra coefficient is $`\pi`$. On the vertical line $`\Re z=1`$ the sine grows exponentially. The bounded disk function in M.3 cannot be obtained by division by any fixed power of $`1+z`$.

**Relative accuracy.** Add $`z^2`$ to $`P(z)`$. The samples are integers and the relative error is $`1/(366+30n)`$, tending to zero. The absolute discrepancy is $`n^2`$. The coefficient increases by one.

## M.7 A harder reconstruction

**Problem.** Suppose the grid now has step $`1/b_n`$, the integers $`b_n`$ are positive, and all samples are taken at distinct positive integers $`n`$ in an infinite set $`S`$. Give a sufficient quantitative condition involving the error and a sufficient geometric condition on $`S`$. Show that a weak inequality at the threshold is inadequate. Then decide whether knowing all local slopes of $`A`$ can replace measuring the perturbation.

**Proof.** Write $`E_n=F(n)-P(n)`$. It is enough to have
```math
\sum_{n\in S}\frac1n=\infty,\qquad b_n|E_n|<1
\quad\text{for all sufficiently large }n\in S.
```
Indeed $`b_n E_n`$ is integral. The strict bound makes it zero, and the disk proof applies since $`2/(n+1)\ge1/n`$. The error need not be estimated away from the selected points. These are sufficient conditions. They are not claimed necessary for each particular $`F`$.

To attain equality in the error condition take $`F(z)=P(z)+2^{-z}`$ and $`b_n=2^n`$. Every hypothesis except strictness is satisfied even with $`S`$ all positive integers. The order at zero has fallen to zero.

Finally fix $`A`$ and replace $`B`$ by $`qB`$ with a positive integer $`q`$. All slopes of $`A`$ stay unchanged. The determinant polynomial becomes $`P(qz)`$, so the coefficient at order $`r`$ changes by $`q^r`$ when it is nonzero. In the concrete case the coefficient is $`366q^2`$. Thus the initial matrix can recover the finite factor but cannot determine the derivative on its kernel.

**Reconstruction exercise.** Close the book. Derive the coefficient twice, once by choosing adapted bases and once by expanding columns. For each equality in the analytic argument, give a counterexample to the preceding weaker formulation. Finally identify the exact assumption that links the analytic function to the matrix. Nothing about a matrix pencil produces the sample estimates for a function chosen independently of it.

## M.8 A Lean laboratory

For a family containing the example, set $`u=(1,x,y)^{\mathsf T}`$, $`A=auu^{\mathsf T}`$ with $`a\ne0`$, and $`B=\operatorname{diag}(p,q,r)`$. Here $`r`$ denotes the last entry, independent of the nullity. The first coordinate of $`u`$ ensures a primitive vector. Solving the integer kernel equation produces $`(-x,1,0)`$ and $`(-y,0,1)`$. In [MatrixLab.lean](../../lean/MatrixLab.lean) the polynomial identities hold even at $`a=0`$, when these are no longer a basis for the entire kernel.

**Exercise.** Predict the three monomials in the determinant of the restricted pairing by selecting columns. Then recover them by expanding the two-by-two Gram determinant. Reconstruct the two theorems below before reading the definitions in the module.

```lean
theorem gramValue (x y p q r : Int) :
    gram x y p q r 1 = q*r + p*x*x*r + p*q*y*y := by
  unfold gram
  grind

theorem expansion (a x y p q r z : Int) :
    pencil a x y p q r z =
      z^2 * (a * gram x y p q r 1 + z*p*q*r) := by
  unfold pencil det3
  rw [gramValue]
  grind
```

**Reading the proof.** After unfolding the definitions, the first proof cancels the two terms containing the product of both squared coordinates. The second rewrites the pairing determinant using the first proof. The remaining identity is polynomial in seven integer variables. Checking it on small examples alone would not establish that identity. The module also proves the square of the index factor and evaluates the example. The argument passing from integer samples to holomorphic functions and the general Smith form proof are mathematical arguments in M.2–M.4.
