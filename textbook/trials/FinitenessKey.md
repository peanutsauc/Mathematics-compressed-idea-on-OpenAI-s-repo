# Finiteness examination · examiner’s key

Score the [candidate paper](Finiteness.md) before providing corrections. The questions vary the coefficients, height allocation and exponents from the book. Reproducing a worked example with the original parameters does not settle them.

## 1. Visible layers · 6 marks

Unbounded $`\ell`$-power orders give elements of order exactly $`\ell^n`$ for all $`n`$ by taking multiples. Each gives a chain down to a nonzero element of order $`\ell`$. There are finitely many possibilities at level one. Choose one with extensions to arbitrarily high levels. Inductively a chosen compatible prefix has finitely many possible immediate continuations because $`A[\ell^{u+1}]`$ is finite. At least one continuation has arbitrarily long extensions. The resulting sequence is a nonzero inverse-limit element. Thus vanishing forces bounded orders in the primary part, which is therefore contained in a finite layer.

The direct sum of cyclic groups of order $`p`$ over all primes $`p`$ is infinite. For any integer $`n>0`$ only the finitely many summands with $`p\mid n`$ contribute to $`A[n]`$. Every bonding map on a fixed primary part is zero, so every inverse limit vanishes. Award two marks for reducing infinitude to arbitrarily long chains, two for constructing compatible choices and two for the global example. Merely asserting that long chains are compatible misses the central step.

## 2. Selecting a family · 5 marks

With $`2^j`$ the words $`(2,0)`$ and $`(0,1)`$ collide. Use $`\xi_i=(\sum_j i_j3^j)\xi`$. For a nonzero signed difference divide out the smallest occupied power of three. The remaining integer is nonzero modulo three. The absolute coefficient is at most $`3^m-1`$. If a positive multiple $`t`$ kills this difference then $`M\le t(3^m-1)`$ by the definition of order. Thus $`\log t>\log M-m\log3>P^{12}/2`$ eventually. Each signed word occurs by placing its positive and negative parts in the two vertices. Award one mark each for the collision, construction, nonvanishing, period estimate and coverage.

## 3. A false Gaussian argument · 6 marks

There are three lines. Every pair of distinct lines is a basis, so the scores in each pair are opposites. The covariance of a putative sum of all three scores with itself is $`3-6=-3`$. This rules out any such joint model. Send zero and the plane to the empty and full sets. Send two lines to the first singleton and the third line to the second. The only positive excess occurs on the two merged distinct lines, where it is $`1/2`$. Give just one of them height $`1/2`$ and all other cuts zero. Comparable pairs satisfy equality and the remaining incomparable pairs have nonnegative height budget. Every admissible map must merge some pair of lines by counting, so zero positive lines cannot suffice and total height at least $`1/2`$ is forced. Award two marks for the covariance test, two for construction and verification, two for optimality.

## 4. The price of a growing block · 9 marks

Take $`N=\lfloor P^2\rfloor`$ and $`R=P^{s/2}`$. The two terms inside parentheses sum to at most $`5P^{-s/2}`$. Relative to the signal their cost is at most $`5 k^{3/2} P^{-s/2}=o(1)`$ exactly in the stated strict range. The endpoint error divided by the signal is $`O(\sqrt{k}/P)=o(1)`$. Therefore $`a_P(e)\ge1/(2Pk)`$ eventually for every word. This exceeds $`P^{-2}`$, contradicting the small word. Award four marks for the parameter choices and checking both errors, one for the final comparison.

At equality take $`\tau(R)=2/R`$. Then $`RP^{-s}+4/R\ge4P^{-s/2}`$ by the arithmetic-geometric mean inequality. Since $`k^{3/2}\ge P^{3/20}`$ the right side of the proposed lower bound is nonpositive for all $`R,N`$. Taking all measurements zero works. This counterexample concerns the printed hypothesis. A stronger tail bound could change the answer. Award two marks.

For the model issue use two words and measurements $`(1,0)`$ in the first model and $`(0,1)`$ in the second. Each has a small word and each word obeys the large lower estimate somewhere. Repeating types extends the example to more words. Award two marks.

## 5. Where the error belongs · 4 marks

Telescoping gives mean increase at least $`\eta-C/\sqrt N`$, hence at least $`\eta/2`$ once $`N\ge(2C/\eta)^2`$. A per-block estimate gives only $`\eta-C`$. If $`C\ge\eta`$ take $`x_j=j\eta`$ and $`y_j=0`$, and if $`C<\eta`$ the mean is necessarily positive. For the geometric version one needs the same witness throughout, a bounded distance from that witness to the target, endpoints at distance $`O(\sqrt N)`$ and a four-point inequality controlling the difference of the two endpoint pairings. Award one mark for the endpoint bound, two for the sharp criterion and one for the geometric explanation.

## Interpretation

A complete solution demonstrates transfer of these five arguments. It supplies no evidence that the candidate can construct the common arithmetic model or prove the strong formula for an arbitrary curve. For an oral follow-up ask the candidate to name the quantifiers lost if a different auxiliary object is chosen and explain why the final measurement does or does not change.
