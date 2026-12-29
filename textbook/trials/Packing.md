# Packing with only pair laws

**Closed-book examination, 30 marks.** Give the reader only this sheet after Chapters 20–25. Record all hypotheses used. A classical joint law of three arbitrary flags is unavailable. Ordinary real analysis, finite probability and uniqueness of the characteristic function may be used. Each problem is worth six marks.

## 1. Change the cost

Take $`1<p<\infty`$. Each flag has a finite absolute moment of order $`p`$. Assume that $`C(Y,X)=\mathbb E(Y-X)_+`$ is invariant under a common translation and satisfies a directed triangle inequality. Each expectation uses just the indicated pair. Starting from $`C`$, prove that
```math
d_p(X,Y)=\left(\mathbb E|X-Y|^p\right)^{1/p}
```
satisfies a triangle inequality. Justify your calculation for $`1<p<2`$ and for a zero length leg. State what can happen when a nonzero cut has zero mass.

## 2. Change the prior

Let $`\pi_i>0`$ sum to one, $`r=1-\theta`$ and $`0<\theta<1`$. For finite real scores $`x_0,x_1,\ldots,x_N`$ minimize
```math
r e^{(z-x_0)/r}+\theta\sum_{i=1}^N\pi_i e^{(x_i-z)/\theta}.
```
Call the logarithm of the minimum $`m(\theta)`$. Find the minimizer and both derivatives of $`m`$. Give a probabilistic interpretation of $`-m'`$ and compute its limit as $`\theta`$ decreases to zero when the maximum occurs at several indices. Under what condition is $`m`$ affine on an interval?

## 3. Couple before discarding information

An incoming law gives masses $`1/4,1/2,1/4`$ to atoms $`a,b,c`$. The conditional chance of endpoint 1 on these atoms is $`1,1/2,0`$ respectively. The other endpoint is 2. Two labels are drawn independently given the atom. Compute their joint matrix and the matrix produced by forgetting the atom before drawing. Derive an exact identity for the change of diagonal mass under an arbitrary refinement for any finite number of labels. Characterize equality, including zero-mass cells. Can one symmetric coupling on the fine space have both of these matrices as its total mass matrix?

## 4. Spend a smaller error budget

Here are alternative parameters for the last part of the proof. Take $`P`$ large,
```math
\begin{gathered}
P^{-4}\le\theta<1,\quad \log N\le P^7,\quad
M=P^2,\quad \delta=P^{-80},\\
c_*=P^{-30}/N^2,\qquad a\ge P^{-2}.
\end{gathered}
```
Use consecutive scales from $`c_*`$ to one of ratio $`e^{\theta/P}`$, shortening the last step as necessary. Assume the following conclusions of the variational argument.

- At each scale there is a contracted candidate. For each adjacent pair both candidates have excess at most $`3\delta`$ above the same lower bound for one objective. The objective at their midpoint is at most their mean value minus $`K d^2/8`$, where $`K\ge1`$ and $`d`$ is their distance.
- The first candidate $`U`$ has charge $`h(U)\le c_*`$. At scale one each discrepancy at $`U`$ is nonnegative and bounded by $`N\theta h(U)`$, even when tested against its own target.
- Passing from $`U`$ to the final candidate $`V`$ increases the average discrepancy by at most $`2M d(U,V)`$. The average formal error at $`V`$ is at most $`6\theta\delta`$. The mean squared prediction error equals the average formal error plus twice the average discrepancy.
- If the mean squared prediction error is $`\epsilon`$, the additive cost in the final minimum-distance estimate is at most $`2\sqrt{\epsilon/a}`$.

Bound the number of steps, $`d(U,V)`$, $`\epsilon`$ and the additive cost by powers of $`P`$. Is that cost $`o(\theta/P)`$ uniformly? Would the same estimates prove this if $`c_*`$ were replaced by $`P^{-30}`$ with no dependence on $`N`$? Explain the logical strength of a negative answer.

## 5. Test only a sequence of slopes

In a probability space $`A`$ has probability strictly between zero and one. Suppose $`\mathbb E \exp(\eta(|X|+|Y|))<\infty`$ for some $`\eta>0`$. For each positive integer $`j`$, the law of $`X+Y/j`$ given $`A`$ equals its unconditional law. Prove that $`A`$ is independent of the pair. Explain why knowing independence of each coordinate alone fails.

In the flag version, suppose the lower restriction of each of $`X,Y,X+Y/j`$ has the same normalized score law as its original. The restricted sum dominates the sum of the restrictions in flag order. Supply the extra argument needed before applying the probability result to the pair laws. Finally identify two inputs still needed to deduce strong BSD from a proof of packing.
