# 52. An internal family from individual existence

## 52.1 The quantifiers behind the game

On an ordinary finite set one chooses the witness at each row and writes down a matrix. Here a menu $`I`$ is internally finite, possibly of infinite size from outside the model. An external assignment on its elements does not in general define a matrix to which transferred finite minimax applies. For example, in an interval $`[1,N]`$ with $`N`$ infinite the indicator of the standard positive integers cannot be internal. Its nonempty support would have a last member, contradicted by adding one. All the individual values of the indicator are perfectly legitimate bits.

There is a second complication. Some numbers used to evaluate a cut are supplied by an external answer predicate. Call the underlying structure with this predicate forgotten the **reduct**. A query $`Q`$ on legal data can be evaluated internally at a candidate point $`z`$, giving $`Q(z)`$. Weak correctness means that each allowed local list of queries and constraints has a common realizing point, matching the prescribed answers and satisfying those constraints. We use precisely this simultaneous form. Separate points for the different queries of one list would be insufficient.

For this chapter, a local list has log count bounded, when nonempty, by $`d^\beta`$ for some standard $`\beta<.00056`$, with the stipulated syntax and types. Our Final structure has countable saturation in the expanded language, so a countable set of requirements on a fixed tuple with every finite part realizable is realizable. We assume saturation of the reduct as well. The following argument reconstructs the [witness lemma](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L12929-L13090).

## 52.2 Selection lemma

**Theorem.** Let $`I`$ be local. A witness consists of internal data, including a local list of proposed query answers with a fixed exponent bound, subject to countably many reduct tests and correctness of all answers. Assume the following uniform existence theorem. In every relevant countably saturated elementary extension of the reduct with Weak answers agreeing on old queries, **each index of the extended menu** has a witness. Then Final admits one internal function on $`I`$ supplying successful witnesses everywhere.

We may take $`I`$ nonempty. Fix an ordinary finite prefix of the tests, including the format conditions. Call an internal subset good if one internal function passes that prefix there and all its proposed answers there are correct. A finite cover by good sets is enough, since one can take the first covering piece containing each index. We will force a finite cover by considering an index that avoids every good set if there is no such cover.

Suppose there is no finite cover. The complements of good sets have the finite intersection property. Extend them to an external ultrafilter $`\mathcal U`$ on the elements of $`I`$. We shall construct a model and a distinguished index $`\iota`$ in which a witness for $`\iota`$ leads to a good set belonging to $`\mathcal U`$.

## 52.3 Constructing the model

Use germs $`[a]`$ of **internal** functions on $`I`$, identifying functions that agree on a member of $`\mathcal U`$. Interpret relations pointwise modulo the filter. For a fixed formula of the reduct and internal representatives, its truth set on $`I`$ is internal. On the truth set of an existential formula we can select internal witnesses. Both facts transfer separately for each formula from finite sets in the original hierarchy. In particular finite lists of witnesses still belong to that hierarchy. Induction on formulas now proves the usual ultraproduct truth rule. The existential step uses the selection just described, while negation uses the ultrafilter property. Constants give an elementary embedding.

Here is a detail sometimes lost when using this construction. Take a finitely satisfiable countable type with parameters in the germ model. Choose representatives of its parameters. For every standard $`n`$, impose on one internal function $`a`$ the requirement that at each $`i`$ it solve the first $`n`$ formulas whenever they are jointly feasible there. Finitely many such requirements can be solved simultaneously. At each index solve the longest feasible prefix among the requested prefixes, allowing the empty one. Saturation of the original reduct gives a function meeting all the requirements. Each fixed prefix is feasible on a member of the filter by finite satisfiability in the germ model. Thus $`[a]`$ realizes the type.

## 52.4 Reconstructing answers

For a valid query $`[Q_i]`$ restrict to the internal large set where $`Q_i`$ is valid. Use locality on that list to find a common point $`z`$ and take the germ of the function $`i\mapsto Q_i(z)`$, extended arbitrarily elsewhere. Agreement with the old predicate makes this independent of both the point and the representative. Constant queries give the old answers.

To establish Weak correctness take a local list in the germ model. On a large internal set the representative lists have the specified bound and are valid. Concatenate them. If the two relevant exponents are $`\beta_1,\beta_2`$, the log count is bounded by
```math
d^{\beta_1}+d^{\beta_2}\le d^{\beta_3},
 \qquad \max(\beta_1,\beta_2)<\beta_3<.00056 .
```
This is where the strict room below the cutoff matters. A single realizing point for this concatenation gives a constant germ satisfying the constraints. Any position of the germ list is represented by a choice of position at each index where valid. The new answers just defined agree with evaluation at this same constant germ at every such position.

## 52.5 Returning a witness

Use individual existence at $`\iota=[i\mapsto i]`$. Represent the witness by an internal function $`w`$. The prefix of reduct tests passes on a large internal set. To include answer correctness, concatenate the proposed query lists there and obtain a common point $`z`$. The previous argument identifies every actual answer in the germ list with evaluation at the constant germ of $`z`$. Consequently the assertion
```math
\forall j\text{ in the proposed list of }w(i),\qquad
 a_{ij}=Q_{ij}(z)
```
holds on a further large internal set by the truth rule. This formula belongs to the reduct. On that set evaluation at $`z`$ equals the old answers. We have found a good member of the ultrafilter, a contradiction.

Patch the finite cover for each standard prefix. In Final impose on a single function all prefix requirements together with one expanded-language condition requiring agreement at every proposed position for every index. Every finite part holds by patching. Countable saturation gives the desired internal family. Notice the two uses of saturation with different languages. Moving the last use into the reduct would leave answer correctness unexpressed.

## 52.6 What the witness must encode

Apply the lemma with [tokens for the cuts](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L32245-L32346). The legal-array theorem is an input. It identifies legal arrays exactly with internal arrays of tokens satisfying the countable syntax checks. On one tape, intersection lengths test nesting by strictness. Indeed $`X\subseteq Y`$ precisely when $`|X|-|X\cap Y|=0`$. A quotient intersection is computed upstairs and the common lower length is subtracted. Include self-intersections, both costs, the tail tests, description bound and all flag comparisons. Test a residue inequality on representatives to every inverse standard power, using the largest violation in the array. Chapter 57 gives the justification for the probability tests.

Flag pairs still have Small log count. The largest individual query bill has Mid log count even at a varying token, so the total log count fits $`d^{.0004}`$. The [uniform recipe argument](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026/build/main.tex#L40403-L40459) uses internal tables, a fixed tie rule for presentations and actual proposed height and entropy answers for variable cuts. Invalid syntax receives dummy outputs and fails the validity tests. This permits finite prefixes to be evaluated without a prior decision of the entire countable type. An external realization functor must be constructed again in an extension. It is no part of the transferred table.

**Diagnostic.** Proving Chapter 51 only at each original row leaves a precise failure. The function $`i\mapsto i`$ need not be constant on any member of $`\mathcal U`$. The uniform theorem at this new index is an arithmetic input to the application, even though the selection proof itself is formal logic.
