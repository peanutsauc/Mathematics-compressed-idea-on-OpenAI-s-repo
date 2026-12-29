# From arithmetic degrees to independent scores

**Closed-book examination after Chapters 26–32.** Distribute this sheet alone. Allow 120 minutes. Each problem carries six marks. Treat any arithmetic hypotheses supplied in a question as assumptions. Indicate precisely where they are used. Use natural logarithms.

## 1. Imperfect support

Write $`d(x,y)^2=\|x\|^2+\|y\|^2-2\langle x,y\rangle`$. For $`i=1,2`$ suppose that $`b_i(X)\le\langle x_i,X\rangle+\epsilon_i`$ and $`b_i(x_i)\ge\|x_i\|^2-\eta_i`$ at all required tests, with nonnegative errors. The mixed difference
```math
b_1(x_1)-b_2(x_1)+b_2(x_2)-b_1(x_2)
```
is at most $`D d(x_1,x_2)`$ for $`D\ge0`$. Derive a stability bound with the positive quadratic root. Give an example where an error of order $`s^2`$ in the supporting inequalities permits displacement of order $`s`$. Explain which additional arithmetic input turns the mixed difference into a bound in terms of the local data.

## 2. Conditional probabilities and vanishing slice weights

For each $`r`$ one can form a common law for $`r`$ indicators of mean $`b`$, all with the same conditional mean $`a_r`$ on an event of probability $`\theta_r>0`$. Suppose distinct covariances are bounded above by $`\kappa/r`$ for fixed $`\kappa\ge0`$. Obtain a bound for $`|a_r-b|`$. Does it force convergence for $`\theta_r=r^{-1/2}`$? For $`\theta_r=r^{-1}`$? Give an explicit family showing failure in one regime. Explain the part played by a common law.

## 3. A choice of model

Consider the upward closure in the nonnegative quadrant of $`(0,3),(2,1),(3,0)`$. Determine all budgets $`b`$ such that $`b\ge ta+(1-t)c`$, with $`a,c`$ feasible and $`0<t<1`$, forces $`a=c=b`$. Starting from budget $`(2,1)`$, find a probability measure on these special budgets with the same mean. Show it improves the average of $`r(x,y)=e^{-x}+e^{-y}`$.

Suppose an energy comparison has yielded $`d_j=0`$ for every atom of positive weight. Explain why a zero weight is dangerous. Give the sequence of prior distance tests needed before comparing the score law of $`(x+y)+(x+z)`$ under a map fixing zero, preserving norms and contracting distances on a uniquely geodesic cone.

## 4. Design the grid and the tree

Replace the log grid by $`-m-j/m^2`$ for $`0\le j<L_m`$. Compare $`L_m=m^2`$ and $`L_m=m^3`$. Determine which choice guarantees invariance of limiting averages under all fixed shifts for bounded uniformly continuous tests. Give a counterexample for the other choice.

In a product of state cones and a real coordinate tracking bad leaves, suppose the variance at the minimizer is at most $`5`$. The mean cost is at most three and a scale is good when its cost is at most $`40`$. Give a sufficient integer number of equal-weight leaves to obtain error below $`1/50`$ in every state coordinate and bad weight below $`1/10`$. Derive your bound from the squared-distance inequality. Assume nonnegative costs and a positive normalized mean supported at arbitrarily small scales.

## 5. A balanced refinement with an error

Two fair readings taking four values each have the joint count matrix below on 32 equiprobable inputs.
```math
\begin{pmatrix}
5&1&1&1\\
1&5&1&1\\
1&1&5&1\\
1&1&1&5
\end{pmatrix}.
```
Round down to units of $`1/8`$ and give two different joint repairs preserving the margins. Compute the moved fraction for each proposed realization, specify a balanced refinement and calculate the resulting bound for the distance of the repaired flags through its flag.

Suppose a hypothetical replacement for the rare-change lemma gave only $`d(F[B],F[B'])\le C/(\log(1/\rho))^\gamma`$ at small positive disagreement probability $`\rho`$. For which $`\gamma>0`$ would the proof by replacing $`O(n)`$ bits one at a time with exponentially small errors still give the exact entropy inequality? Determine what the calculation establishes at the borderline.
