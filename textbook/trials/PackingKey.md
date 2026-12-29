# Solutions to Packing with only pair laws

Collect the [first attempt](Packing.md) before showing this key. Award marks for the argument, including what the computation permits the reader to conclude. The numbers in parentheses are the marks available for the preceding step.

## 1. Integrate the one-sided triangle

For $`b,b'>0`$ insert $`Z+b'u`$ between $`X+(b+b')u`$ and $`Y`$. After translating the first leg back by $`b'u`$,
```math
C(Y,X+(b+b')u)\le C(Z,X+bu)+C(Y,Z+b'u).
```
Every term has its own pair law. Multiply by $`u^{p-2}`$ for $`u>0`$ and integrate. For $`x>0`$,
```math
\int_0^{x/b} u^{p-2}(x-bu)\,du
=\frac{x^p}{p(p-1)b^{p-1}}.
```
The original integrand with positive part gives zero for $`x\le0`$. The possible singularity at zero is integrable since $`p-2>-1`$. Tonelli applies to each nonnegative term. (2)

Repeat with $`X,Y`$ and the durations reversed. Add the inequalities and cancel the common coefficient to obtain
```math
\frac{d_p(X,Y)^p}{(b+b')^{p-1}}\le
\frac{d_p(X,Z)^p}{b^{p-1}}+\frac{d_p(Z,Y)^p}{(b')^{p-1}} .
```
(2)

Take $`b=d_p(X,Z)+s`$, $`b'=d_p(Z,Y)+s`$ for $`s>0`$. After multiplication by $`(b+b')^{p-1}`$, let $`s`$ decrease to zero. A summand belonging to a zero distance stays zero. This also treats the case that both vanish. Taking the positive root proves the assertion. A zero-mass nonzero cut has an indicator at distance zero from the zero flag, so only a pseudometric is guaranteed. (2)

## 2. Read entropy from the center

Put $`L=\log\sum_i\pi_i e^{x_i/\theta}`$, $`p_i=\pi_i e^{x_i/\theta-L}`$ and $`\mu=\sum_i p_i x_i`$. The objective diverges at both ends and has positive second derivative in $`z`$. At its unique minimizer the incoming exponential equals the weighted outgoing exponential. Taking logs gives
```math
(z-x_0)/r=L-z/\theta,\qquad
z=\theta x_0+r\theta L,\qquad m=\theta L-x_0 .
```
The last equality uses $`r+\theta=1`$. (2)

Since $`L'=-\mu/\theta^2`$ and $`p_i'=p_i(\mu-x_i)/\theta^2`$,
```math
-m'=\mu/\theta-L=\sum_i p_i\log(p_i/\pi_i),\qquad
m''=-\mu'/\theta=\mathrm{Var}_p(x)/\theta^3 .
```
The first expression is the relative entropy of the tilted law with respect to the prior. The second vanishes anywhere inside the interval exactly when all outgoing scores agree, which is also the condition for affinity. (2)

Let $`I`$ index the maximizers. Cancel the common exponential of the maximum to see $`p_i\to{\bf1}_{i\in I}\pi_i/\pi(I)`$. Relative entropy is continuous on this finite simplex because $`u\log u\to0`$ at zero and all prior weights are positive. Thus $`-m'\to-\log\pi(I)`$. Replacing $`\pi(I)`$ by the mass of a single winner fails in a tie. (2)

## 3. Refining a conditional law

Writing $`b`$ for the column of conditional label probabilities, the first matrix is $`\mathbb E[bb^{\mathsf T}]`$ and the second is $`(\mathbb E b)(\mathbb E b)^{\mathsf T}`$. They are
```math
\begin{pmatrix}3/8&1/8\\1/8&3/8\end{pmatrix},
\qquad
\begin{pmatrix}1/4&1/4\\1/4&1/4\end{pmatrix}.
```
Both have uniform marginals. Their disagreement masses are $`1/4`$ and $`1/2`$. (2)

Within a coarse cell of mass $`w>0`$ let the fine relative weights be $`\alpha_s`$ and the conditional vectors $`b_s`$. Put $`\bar b=\sum_s\alpha_s b_s`$. The diagonal gain in that cell is
```math
w\left(\sum_s\alpha_s\|b_s\|_2^2-\|\bar b\|_2^2\right)
=w\sum_s\alpha_s\|b_s-\bar b\|_2^2 .
```
Expand the square and use the weighted mean. Add over coarse cells to get the exact gain. (2)

Equality requires identical conditional vectors on the positive weight subcells of each positive mass cell. Zero-mass cells contribute zero for every choice. One coupling has just one total matrix, so it cannot realize both matrices above. Summing the fine coupling after forgetting the atom still gives the first matrix. Taking fresh independent draws after forgetting changes the experiment. This distinction explains the refinement argument in [Section 22.6](../deep/Coupling.md). (2)

## 4. Estimate the cost before normalizing

The number of steps is
```math
J=\left\lceil\frac P\theta(30\log P+2\log N)\right\rceil=O(P^{12}).
```
The lower bound also applies at the midpoint, so $`d^2/8\le3\delta`$ for each step. The triangle inequality gives $`d(U,V)\le J\sqrt{24\delta}=O(P^{-28})`$. (2)

Each initial discrepancy is at most $`N\theta c_*\le P^{-30}`$. Passing to $`V`$ costs at most $`2P^2O(P^{-28})`$ on average. Therefore
```math
\epsilon\le6\theta P^{-80}+2P^{-30}+4P^2O(P^{-28})
=O(P^{-26}).
```
All constants here are independent of the permitted parameters. (2)

Normalizing over distinct indices costs at most $`2P\sqrt{\epsilon}=O(P^{-12})`$. Dividing by $`\theta/P\ge P^{-5}`$ gives $`O(P^{-7})`$, which tends to zero uniformly. With $`c_*=P^{-30}`$ the number of steps decreases but the bound $`N\theta P^{-30}`$ can grow exponentially, for instance at $`N=\lfloor e^{P^7}\rfloor`$ and $`\theta=1/2`$. The supplied bounds would permit large discrepancies. This only diagnoses a failure of the estimates. It gives no counterexample to the packing theorem. (2)

## 5. Recover a joint law from projections

For every $`n\ge0`$ subtract the unconditional moment of $`(X+tY)^n`$ from its conditional moment on $`A`$. All coefficients are finite and the resulting polynomial of degree at most $`n`$ vanishes at $`t=1/j`$ for every positive integer $`j`$. Hence it is identically zero. Equating coefficients proves equality of all mixed moments. (2)

For fixed real $`u,v`$ the two laws of $`W=uX+vY`$ have a common exponential moment bound at some positive rate, since conditioning costs at most a factor $`1/\Pr(A)`$. Their functions $`\mathbb E e^{zW}`$ are holomorphic in a common strip about the imaginary axis by dominated differentiation on smaller strips. Equality of the Taylor series at zero gives equality throughout the strip by the identity theorem. At $`z=i`$ this gives equality of the two joint characteristic functions for arbitrary $`u,v`$, hence equality of the laws. This is independence of $`A`$ and the pair. Two independent fair bits and the event of agreement give the coordinate counterexample. The two marginal laws remain fair while the conditional sum is always even. (2)

Write $`\pi`$ for lower restriction. The two flags $`\pi(X+Y/j)`$ and $`\pi X+\pi Y/j`$ are ordered and have equal normalized trace by the marginal hypotheses and linearity of trace on sums. In their own pair law the difference is nonnegative with mean zero. They agree, allowing one to compare the laws of the scalar projections of the original and image pairs. The proof above compares any two laws with these moments. A literal event coupling the two spaces is unnecessary. The restricted pair has exponential moments at a possibly smaller rate by Cauchy–Schwarz applied to its marginals. (1)

For example, packing still needs the arithmetic construction and propagation estimates to turn the close pair into a finiteness result. Even granting finiteness one must establish the comparison between analytic and algebraic ranks and the integral leading-coefficient comparison in [Chapter 13](../deep/Central.md). Award the mark for two precise dependencies, distinguishing the stage in which each is needed. (1)
