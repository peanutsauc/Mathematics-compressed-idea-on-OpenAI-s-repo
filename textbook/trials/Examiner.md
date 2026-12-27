# Examiner notes and worked key

**Do not distribute this file during an attempt.** The two candidate sheets are separate instruments. Give only the raw contents of [FirstAttempt.md](FirstAttempt.md) for the research question. Do not supply a repository link, syllabus, earlier messages, chapter titles, suggestions or the second sheet until the first response has been recorded. Use [Transfer.md](Transfer.md) in a separate sitting. Supplying it first would cue several techniques.

## What this trial can measure

The first sheet asks for the full problem with a normalization convention and no suggested method. It cannot establish independent discovery merely because a participant asserts that they did not see a proof. Record prior exposure, resources, time, assistance, model version or participant identifier and whether the participant had access to the repository. For AI attempts use a fresh context with the question only. Prior training exposure remains unknown. A reader who has studied Chapters 5 and 10 can be tested on reconstruction, but prior exposure excludes a claim of unaided invention.

For a training comparison, freeze the submitted work and all assessor comments before supplying further material. An informative design separates a group with ordinary graduate prerequisites, a group also given the methods chapters without the elliptic deduction, and a group given the whole book. Keep the allowed time, tools and rubric comparable. Separate readers by prior exposure. The transfer problems here are a first diagnostic, not a validated benchmark. They are public, so they must not be advertised as permanently unseen test items.

## A controlled reading comparison

- **Baseline.** Give the first group only the problem. Do not provide the methods packet afterwards until their attempts have been collected.
- **Methods.** Give a different group the file [Tensor-Methods.pdf](Tensor-Methods.pdf) offline. It retains Chapters 1, 2, 8 and 9 and adds a solved problem in integral linear algebra and analysis. Close the packet before distributing the same problem as in the baseline group. Keep study time separate from proof time. If the packet stays available during the attempt, record this as a different condition.
- **Reconstruction.** A third group may study the complete book. Report performance as reconstruction when the solution route has been disclosed. Do not count the same person twice across the groups.

If assignment is possible, randomize within groups of comparable background. Set the time, available references, assessment criteria and stopping rule before any attempt. For a model, use an isolated context per condition, keep inference budgets and tool access fixed, and record what the model actually received. A closed-book methods trial requires retaining the learning across study and test. For a model with no such retention, keep the methods packet in context and report an open-book test explicitly. Starting an empty session after the reading would erase the intervention.

Remove participant and condition labels from submissions before review. Ask two readers to record their assessments independently, preserve disagreements and obtain specialist review for any claim of completeness. In particular record a new valid intermediate theorem even if no submission finishes the full problem. Withhold both the transfer sheet and the examiner key until the research attempts are frozen.

## Research question review

Review the submitted route on its own terms. An approach using none of the book's techniques is eligible for full credit. Ask the author to mark every imported result with its exact hypotheses and to identify where it is used. Verify sources independently, especially if an auxiliary theorem might already assume a desired conclusion.

Give each of the following six dimensions a separate grade from zero to three. Zero means absent or invalid. One means a testable conjectural step with a precise statement. Two means a correct conditional derivation from explicitly delimited obligations. Three means a justified deduction from checked prior results or a supplied proof, with all hypotheses discharged. Report the six entries separately. Do not use their sum as a proxy for a proof.

| Dimension | Evidence required |
| --- | --- |
| Finiteness | A valid argument for the entire group for every curve in the claimed domain. Verify that a finite order has not already been assumed. |
| Order | Both rank inequalities or an argument establishing exact analytic order. A parity result is insufficient. |
| Leading term | The correctly normalized Taylor coefficient for all ranks, including the factorial and the sign. |
| Arithmetic factors | All real components, regulator lattice, torsion, finite local factors and the order of the group. |
| Connections | Every passage between different constructions, including convergence, exceptional sets and any required integrality or inverse maps. |
| Independence | A dependency audit with no circular import or hidden restatement of the desired formula. |

Classify a justified special case by its actual domain. A complete solution of a special case is not evidence that missing steps hold for every curve. Mark a purported complete proof as **unverified pending specialist review**, even if the checklist is complete. The exercise has no official proof certificate. Do not substitute the final theorem of a research manuscript for a missing argument in the submission.

**Example of applying the rubric.** A script assumes finiteness, analytic rank equality and a relative leading-value comparison. It proves a nontrivial algebraic reduction to a fixed pair. Credit the reduction as a conditional result. Finiteness and order remain assumptions, and the absolute data still have to be proved. A successful Lean check of the reduction verifies just that implication.

## Transfer examination

Each problem has 20 points. A different correct proof receives the same credit. A score out of 100 measures performance on these problems only. It is independent of the research judgement.

### A. Unknown values

Write $`f(C,s)`$ for a score. Put $`a=f(R,5)-f(R,2)`$ and $`b=f(G,3)-f(G,1)`$. The change “red two to red five, green three to green one” preserves the two colors and adds one size unit. It has score change $`d=a-b`$.

For any object $`X`$ and any same-color reference $`Y`$, let $`h=s_X-s_Y`$. If $`h\ge0`$, compare $`X`$ plus $`h`$ copies of the pair $`(R2,G3)`$ with $`Y`$ plus $`h`$ copies of $`(R5,G1)`$. Both restrictions hold, so $`f(X)-f(Y)=hd`$. Reverse the roles if $`h<0`$. Thus all solutions are $`c_C+sd`$ with one intercept per color and one common slope. Conversely these scores obey every comparison. This construction works without a size-zero object or a size-one difference in any color.

The two green values force $`2d=6`$. Hence the missing values are $`R2=4`$, $`R11=31`$, $`B7=5`$ and $`G8=29`$. The three intercepts and slope give dimension four. Four independent scalar values are minimal, and the reconstruction proves independence. For phases the same list argument gives $`a_C q^s`$ with $`|q|=1`$. The two green data require $`q^2=1`$. For either sign choose $`a_R=q^{-5},a_B=q^{-4},a_G=q^{-1}`$. Both choices work and give distinct values at $`R2`$, hence exactly two assignments.

Award 6 points for the comparison construction, 4 for classification with converse, 4 for the scores, 2 for minimality and 4 for phases.

### B. A large array

Give each word probability $`3^{-n}`$. In base two the log of the weight is $`S_n`$, a sum of independent variables taking values $`0,1,5`$ equally often in the distribution, with mean two. For each fixed $`\eta>0`$, both tails beyond $`n(2\pm\eta)`$ have exponentially small probability. For the upper tail apply Markov's inequality to $`\exp(tS_n)`$ with $`t>0`$. The bound is
```math
\left[e^{-t(2+\eta)}(1+e^t+e^{5t})/3\right]^n.
```
The base is one at zero with derivative $`-\eta`$, hence is less than one for a small positive $`t`$. The lower tail follows by negating the variable.

An admissible retained set therefore has all but an exponentially small fraction of its words above $`n(2-\eta)`$. Its log length per copy has lower limit at least $`\frac12\ln3+2\ln2`$ by sending $`\eta`$ down to zero. Keeping the band $`|S_n-2n|\le n^{2/3}`$ attains this. The variance is linear in $`n`$, so Chebyshev gives probability tending to one, and the largest retained weight is at most $`2^{2n+n^{2/3}}`$.

With a fixed exponential gap on the discarded count, taking an upper cutoff $`n(2+\eta)`$ gives the same infimum by varying $`\eta`$. It is not attained. To prove strictness for each admissible sequence choose a small fixed $`x>0`$ and frequencies $`p=(1/3-x,1/3,1/3+x)`$. Let $`H(p)=-\sum p_i\ln p_i`$. Then $`H(p)=\ln3-O(x^2)`$ by Taylor expansion, and the mean log weight in base two is $`2+5x`$. Round the first two counts down and assign the rest to the third. Stirling's formula for the multinomial coefficient gives $`\exp(nH(p)+o(n))`$ words of this type. For $`x`$ small enough this exceeds the discarded count by an exponential factor, so almost all of the type survives. Its contribution alone forces a lower limit at least
```math
\tfrac12H(p)+(2+5x)\ln2>\tfrac12\ln3+2\ln2 .
```
The gain is linear in $`x`$ and the entropy penalty is quadratic. The choice of $`x`$ depends on the submitted sequence's gap.

Award 4 for tail control, 4 for the lower bound, 4 for attainment, 3 for the stronger infimum and 5 for proving nonattainment.

### C. The arithmetic object

Write the four exponents in increasing order. The successive differences of the observed lengths, starting with length zero, are $`3,2,1,1,0`$. The $`j`$-th difference counts exponents at least $`j`$, since a cyclic factor of length $`a`$ contributes $`\min(j,a)`$. Thus the exponents are $`0,1,2,4`$, and a Smith matrix is $`\operatorname{diag}(1,3,9,81)`$. The determinant has valuation seven. With only three observations the exponents are $`0,1,2,k`$ for arbitrary $`k\ge3`$. The valuations are all integers at least six, and diagonal matrices realize them. Over the field the map is invertible and its cokernel vanishes. The determinant still has a valuation if the given bases and valuation are retained, but arbitrary field basis changes can shift it. The lattice information is essential.

Award 6 for the length formula, 4 for the full reconstruction, 6 for all truncated possibilities with examples, 4 for scalar extension.

### D. Uniqueness

Let $`V(z)=z/(1+z)`$. The two systems $`V(z)^r`$ and $`(V(z)(1+2^{-z}))^r`$ satisfy the initial assumptions. Their first leading coefficients are one and two. They are examples of the abstract functions in this question.

For the strengthened assumptions instead use $`V(z)^r`$ and $`(V(z)\exp(g(z)))^r`$ where $`g(z)=e^{-z}\sin(\pi z)/z`$ with removable value $`\pi`$ at zero. These agree at every positive integer, so both quotients have denominator one. The leading coefficients at index one are one and $`e^\pi`$. The hypotheses still fail to determine the value. A sufficient extra assumption is that the quotient is a rational function of $`z`$ on one connected domain containing the progression tail and a punctured neighborhood of zero. On that progression, convergence and the fixed grid force exact equality eventually. Subtract one and clear the denominator. The resulting polynomial has infinitely many roots and is zero identically. This assumption is a sufficient one for the artificial problem. It is not asserted for elliptic Euler quotients.

Award 5 for the first pair, 7 for a counterexample surviving the stronger condition, 4 for valid additional hypotheses and 4 for their proof.

### E. Several observers

Use $`P=\{5,7,11,13\}`$. For each $`p`$ take the largest $`k_p`$ with $`p^{k_p}\le2^n`$. Put $`m=\prod p^{k_p}`$ and choose $`z`$ to be a nearest multiple of $`6^n`$ to $`m`$. Then $`m>16^n/5005`$ since $`5\cdot7\cdot11\cdot13=5005`$. Thus
```math
|z/m-1|\le6^n/(2m)<(5005/2)(6/16)^n\le2^{-n}
```
once $`(4/3)^n\ge5005/2`$. The two specified local bounds follow from divisibility of $`z`$ and the coprimality of $`m`$ to six. The other bounds follow from the caps on each individual denominator prime.

With one prime, the reduced denominator is at most $`2^n`$ since two and three cannot occur there. The positive numerator must be at least $`6^n`$, contradicting the real estimate. In fact the same argument rules out two primes.

Award 5 for selecting the denominator with per-prime control, 5 for rounding and the real estimate, 5 for all local inequalities and 5 for impossibility with one prime.

## Reporting

Record evidence for every grade, the first invalid inference if any, the strongest proved result, all unresolved inputs and any assistance received. A numerical answer, a word count or a formally correct implication with the main theorem among its hypotheses cannot certify discovery. No independent participant result is reported in this edition.
