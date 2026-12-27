# Transfer examination

Complete each problem independently. Give proofs for general claims and exact counterexamples for negative answers. The objects in these questions are abstract. You may use elementary linear algebra, analysis, algebraic number theory and the basic properties of meromorphic functions.

## A. Recovering an unknown value

A laboratory stores a real score for each object. An object has a color and a nonnegative integer size. For any two finite lists with identical color multiplicities and identical total size, the sums of the scores agree. Repetition is allowed. These are the only restrictions.

The red objects have sizes $`2,5,11`$. The blue objects have sizes $`4,7`$. The green objects have sizes $`1,3,8`$. There is one object for each listed color and size. The scores for red size five, blue size four, green size one and green size three are respectively $`13,-4,8,14`$.

Determine the other four scores or prove they are ambiguous. Classify all possible assignments before the four measurements. Decide whether the recorded measurements are minimal. Produce explicit comparisons proving your answer without introducing any objects. If the scores are instead complex numbers of absolute value one, the operation is multiplication and every recorded value is one, how many assignments are possible?

## B. A large array

A word of length $`n`$ on three letters has weight equal to the product of its letter values. The values are $`1,2,32`$. You may keep any nonempty subset $`S_n`$ of the words, subject to $`\ln\#S_n/n\to\ln3`$. Determine the infimum of
```math
\liminf_{n\to\infty}\frac1n
       \ln\left(\sum_{w\in S_n}\operatorname{weight}(w)^2\right)^{1/2}.
```
Give an attaining sequence. If the discarded set must have cardinality at most $`e^{n(\ln3-\epsilon)}`$ eventually for some fixed $`\epsilon>0`$ chosen by you, determine the new infimum and whether it is attained.

## C. Reconstructing an arithmetic object

An injective endomorphism $`A`$ of $`\mathbb Z_3^4`$ has finite cokernel $`Q`$. You are told that the lengths of $`Q/3^jQ`$ for $`j=1,2,3,4,5`$ are $`3,5,6,7,7`$ respectively. Determine all elementary divisors and the valuation of the determinant. If only the first three measurements are supplied, give every possible determinant valuation. Explain what changes if the scalar field is extended to $`\mathbb Q_3`$ before measuring.

## D. A proposed uniqueness principle

For each nonnegative integer $`r`$, let $`U_r(z)`$ be a meromorphic function near zero, holomorphic on the positive real ray, with positive values on that ray. It has order $`r`$ at zero, tends to one as the real variable tends to positive infinity and takes positive rational values at positive integers. Products for two lists with equal sum of indices are identical as germs. Assume $`U_0=1`$.

Do these conditions determine the leading coefficient of $`U_1`$? Exhibit two systems or prove uniqueness. Now suppose that the quotient of any two candidate functions at index one is known to approach one at large integers and to take values in one fixed lattice $`b^{-1}\mathbb Z`$ on a progression of positive integers, with $`b>0`$ an integer. Does this force their leading coefficients to agree? State and prove a sufficient further analytic assumption if needed.

## E. Several local observers

For every sufficiently large positive integer $`n`$ construct a rational number $`c_n`$ with
```math
|c_n-1|\le2^{-n},\quad |c_n|_2\le2^{-n},
 \quad |c_n|_3\le3^{-n}.
```
At every other prime require $`|c_n|_p\le 2^n`$. All denominators must be supported on one fixed finite set of primes of your choice. Give explicit estimates, including the effect of integer rounding. Can a denominator supported on just one prime ever work for all large $`n`$?

Submit your reasoning before receiving any feedback.
