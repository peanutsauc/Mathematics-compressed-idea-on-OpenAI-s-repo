# Finiteness examination

Use a blank sheet or a fresh model context. Keep the first submission. Give proofs, counterexamples and a list of imported theorems. A candidate may use elementary linear algebra, probability, the structure theorem for finitely generated abelian groups and the hypotheses printed below. There are 30 marks.

## 1. Visible layers

Let $`A`$ be a torsion abelian group with every $`A[n]`$ finite. Fix a prime $`\ell`$. Consider the inverse limit of $`A[\ell^u]`$ under multiplication by $`\ell`$. Prove that if it is zero then $`A[\ell^\infty]`$ is finite. Does vanishing at every prime imply $`A`$ finite? Give a proof or counterexample.

## 2. Selecting a family

Let $`\xi`$ have order $`M`$ with $`\log M\sim P^{12}`$. Construct a family indexed by $`\{0,1,2\}^{m}`$, $`m=\lfloor P^{11}\rfloor`$, all of whose distinct pairwise differences have period greater than $`\exp(P^{12}/2)`$ for large $`P`$. Investigate the proposed coefficients $`2^j`$. Does your construction address every signed word with digits in $`\{-2,-1,0,1,2\}`$?

## 3. A false Gaussian argument

In $`V=\mathbb F_2^2`$ each line $`L`$ gives a flag $`D_L`$ with score one on $`L`$ and minus one on a complement. For each pair choose a common adapted basis and sample one of the two indices uniformly. An argument replaces all these variables at once with centered Gaussians preserving all pair covariances. Decide whether it works. Then construct a non-injective order- and normalized-length-preserving map from this lattice to the power set of a two-element set. Assign the fewest possible lines positive height so that all other cuts have height zero and
```math
\lambda(\rho A\wedge\rho B)-\lambda(A\wedge B)
\le h(A)+h(B)-h(A\wedge B)-h(A\vee B).
```
What is the minimum sum of heights? Length on the right-hand lattice is half the cardinality.

## 4. The price of a growing block

For each sufficiently large $`P`$ let $`\mathcal M`$ be one fixed model, $`k=\lceil P^{1/10}\rceil`$ and $`a_P(e)`$ one real measurement per nonzero word. One word satisfies $`|a_P(e)|\le P^{-2}`$. For every nonzero word and all $`1\le N\le P^2`$, $`R>0`$, assume
```math
P\sqrt{k}\,a_P(e)\ge
k^{-1/2}-2N^{-1/2}-k(RP^{-s}+2\tau(R)),
\qquad 0\le\tau(R)\le 2/R .
```
Show these statements are incompatible when $`s>3/10`$. Decide whether the displayed hypotheses alone still contradict one another at equality. What if the lower estimate for each word were proved in a model chosen specifically for that word, and the small word could vary with the model?

## 5. Where the error belongs

For scalar endpoint readings $`x_j`$ suppose $`x_j-x_{j-1}\ge\eta`$ at every block and $`|(x_N-x_0)-(y_N-y_0)|\le C\sqrt N`$ for constants $`C,\eta>0`$. Prove a positive lower bound for the mean change of $`y`$ for all sufficiently large $`N`$. Replace the second assumption by a per-block error at most $`C`$. Can a zero mean change persist? Give the sharp criterion in terms of $`C,\eta`$. Explain which geometric data would permit paying the endpoint error once in a flag argument.
