# Arithmetic squares · closed-book examination

Allow three hours. Total 60 marks. Distribute this file alone. A human reader may use blank paper. For a language model, use a fresh session with no retrieval or tools and retain the first answer before grading. All objects have finite additive length. Write $`D(X,Y)=|X|-|X\cap Y|`$ and $`\Delta(X,Y)=D(X,Y)+D(Y,X)`$. Strict length means that an object of length zero is zero. A cut is a subobject. State any additional facts you need.

## 1. A missing normalization · 7 marks

On a space of dimension $`i`$, divide dimensions by $`i`$. Mark a fixed two-dimensional subspace $`P_i`$ and a complementary summand $`Q_i`$. Use the preliminary degree
```math
d_i(X)=3\dim(X\cap P_i)-\dim(\pi_{Q_i}X)/i.
```
Here $`i\ge2`$. Identify sequences of cuts when their normalized symmetric discrepancy tends to zero. For a class of limiting length $`r`$, compute the supremal limiting degree over its representatives and the degree after subtracting the supremum at zero. Give an explicit constant $`c`$ such that $`d_i(A_i)-d_i(X)\ge c|A_i/X|`$ for the whole space $`A_i`$. Explain why arbitrary representatives would give an ill-defined degree.

## 2. How many widths suffice? · 7 marks

An unknown list of nonnegative integer delays has no entry greater than five. Its profile is $`f(w)=\sum_i(w-d_i)_+`$. The measurements at integer widths zero through six are
```math
0,\ 1,\ 2,\ 5,\ 8,\ 12,\ 18 .
```
Recover the list and give a general uniqueness proof. With the last measurement withheld, what can still be inferred? Give a uniform tolerance on the seven observations that guarantees exact recovery after rounding the inferred multiplicities. Justify the tolerance.

## 3. Optimizers that almost agree · 7 marks

Assume $`d`$ is supermodular on cuts, length is modular, and $`P,T`$ fall short of the maxima of $`d(X)+s|X|`$ and $`d(X)+t|X|`$ by $`a,b`$ respectively, with $`s<t`$. Bound $`D(P,T)`$ sharply. Give an example attaining your bound with $`a,b>0`$. If all degrees change by at most $`\eta`$, bound the original shortfall of an exact new maximizer at a fixed parameter.

## 4. A quotient of kernels · 7 marks

Let $`A\le B`$ be spaces and $`f:B\to S`$ a linear map. Fix a subspace $`U\le S`$ containing $`f(A)`$. Relate the kernel of $`B/A\to S/U`$ to $`\ker f/(\ker f\cap A)`$ by an exact sequence. Identify the weakest condition for the obvious inclusion to be equality. Give a concrete failure when the output target is reduced too far. Explain the use of this test on sections of a denominator that reaches its final line at $`s`$, when the slot length is $`\mu`$.

## 5. Two periods without a density · 7 marks

Let $`F(x,y)`$ be nonnegative for $`x<y`$, additive under finite subdivision and bounded above by $`9(y-x)`$. Assume every interval of length $`\log 3`$ has mass $`2\log3`$, and every interval of length $`\log5`$ has mass $`2\log5`$. Determine $`F`$. Prove every step without assuming the existence of a density. Give a nonconstant example satisfying just the first period requirement, retaining the same upper bound.

## 6. Area on an uneven mesh · 9 marks

For $`0=s_0<s_1<\cdots<s_n=R<W`$, set $`\delta_i=s_i-s_{i-1}`$, $`h=\max_i\delta_i`$. Let $`0=z_0\le\cdots\le z_n=M`$. Suppose
```math
\sum_{i=1}^n(W-s_i)(z_i-z_{i-1})\le WM-C+E .
```
Deduce the best general bound of the form $`\sum_i\delta_i z_i\le RM-C+E+KhM`$ with a universal constant $`K`$. Prove sharpness. If the $`z_i`$ are lengths of sums of pairs of cuts whose two separate areas are each at least $`RM-C-E`$, bound the integrated discrepancy and the absolute difference of the separate areas on every initial interval. Explain why control on just the last pair is insufficient.

## 7. A changed polynomial experiment · 9 marks

Over $`\mathbb F_2[x]`$ let $`V[w]`$ be polynomials of degree below $`w`$, zero for $`w\le0`$. In $`V[w]^2`$ impose $`x^2\mid f`$ and $`(x+1)^3\mid f+g`$. Compute the section dimension at every width. Evaluate both entries modulo $`H=x^2+x+1`$. Find the kernel dimension, the delay list of the original profile and the first width of surjectivity. Repeat the kernel and surjectivity calculations with $`H=x^2`$. Give an explicit solution witnessing failure of naive division.

## 8. A balanced refinement · 7 marks

A pair of readings of 16 equally likely inputs has row counts $`(8,8)`$ and column counts $`(8,4,4)`$, with joint table
```math
\begin{pmatrix}5&2&1\\3&2&3\end{pmatrix}.
```
Build cells of four inputs by discarding only the remainders in each cell, then permuting the discarded second labels alone. Keep both marginals. Is the second reading balanced? Explain which extra hypothesis would be needed to treat it as a coordinate prefix of a uniform binary refinement. Independently, take a fair bit $`Y`$ flipped to $`Z`$ by a trigger on other independent bits of probability $`1/8`$. Derive both conditional entropies with natural logarithms and the distance bound given $`d(F[Y],F[Z])\le\sqrt{H(Y\mid Z)}+\sqrt{H(Z\mid Y)}`$.
