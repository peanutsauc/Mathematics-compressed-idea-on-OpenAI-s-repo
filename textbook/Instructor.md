# Instructor guide · Reading a theorem under pressure

Use this after [the seminar](Book.md#02-a-route-through-eight-seminars). Keep the key out of a practice prompt. A correct number can conceal a false theorem. The purpose of the second round is to expose that difference.

## One example of the method

**Problem.** A class computes 54 as the determinant of a three-by-three matrix with diagonal entries four and all off-diagonal entries one. A student concludes that the associated Euler characteristic is 54 by the forest theorem. How much of the argument survives scrutiny?

**Assessment.** The eigenvalues are 6, 3, 3 because the matrix is $`3I+J`$ with $`J`$ the all-ones matrix. The determinant is correct. All three edges have positive energy. The graph has a cycle and the cited theorem cannot identify the Euler characteristic. A proof of equality would need a further result or a separate computation. Claiming that the Euler characteristic differs from 54 would also exceed the evidence.

**Repair.** Set entries 13 and 31 to zero, keeping the diagonal fixed. In this new instance the graph is a path. The empty matching gives 64. The two one-edge matchings subtract four each. The formula now identifies the Euler characteristic as 56 under the remaining hypotheses of C1. This calculation proves nothing about the value before the edit.

This is a useful oral exam because both 54 and 56 are correct answers to different questions. Ask the learner to formulate those questions before you give feedback.

## Run one seminar

1. **Recall, 10 minutes.** Present the statement without its proof. Ask for the allowed maps, universal quantifiers and shared choices. Identify any imported existence claim.
2. **Construction, 20 minutes.** Compute the smallest nontrivial example in two ways. Ask which data agree and which quantities the two calculations determine.
3. **Proof, 30 minutes.** Have the learner reconstruct one local implication. Mark the first use of each assumption. Compare with the exact lines under **Reading**.
4. **Transfer, 20 minutes.** Change a hypothesis using the table below. Accept an explicit model showing that the proposed deduction fails. Check whether the model lives in the category of the original claim.
5. **Revision, 10 minutes.** Save the first answer, the first invalid inference and a corrected statement. Return to the failed step one meeting later with a different example.

For an AI system, use one conversation for instruction and a clean conversation for each assessment. Supply definitions needed to make the problem self-contained. For source comparison, give the selected passage and label this an open-book trial. Preserve the exact prompt, response, model version if known, seed and available tools. Ask for a concise written mathematical justification that another reader can check.

## Changed-hypothesis questions

Give the middle column to the learner after the generated calculation. The right column is for review. The section references in the first column locate the model and its limits.

| Lesson | Ask aloud | Evidence to look for |
| --- | --- | --- |
| 1.2–1.3 | Move the third site onto the segment between the other two. What happens to the two costs? Does agreement of two cost functions on blocks imply agreement on their direct sum? | With extreme distance $`d`$, one bit costs $`d`$ and the three pair bits cost $`2d`$ in bit units. Section 1.3 gives $`\log 10`$ versus $`\log 9`$. |
| 2.1–2.2 | Take Smith factors 1 and $`p^k`$. Exchange the limits $`k\to\infty`$ and $`\lambda\downarrow0`$. | The loss is $`\log 2-\log(1+p^{-k\lambda})`$. Taking the depth limit first gives $`\log 2`$. Taking the scale limit first gives zero. No uniformity in depth is available. |
| 3.1–3.2 | You may now sample only equal offsets. Can you recover a labeled joint law even with both marginals supplied? | The diagonal probe sees a sum. The two oriented triples of K.9 have equal marginals and equal sum distributions. Their mixed cubic moments differ. These are examples in the probability model. |
| 4.1–4.3 | Keep the dimensions of the targets but rotate one kernel. Does the original rectangle count survive? | Inclusion–exclusion still works for subspaces. The intersection dimension need not stay fixed. Give two equal lines and then two transverse lines as kernels. |
| 5.2–5.3 | Suppose two frequencies give identical cosines at every integer shift. Would an arbitrarily long list of those samples separate them? | Frequencies $`2`$ and $`2+2\pi`$ agree at every integer. For this pair the shift $`1/2`$ gives opposite, nonzero values. Distinguish finite resolution from loss through sampling. |
| 6.2–6.3 | Suppose a cone has zero Euler characteristic. Can one conclude that the comparison is a quasi-isomorphism? | Take the map from zero to the complex $`k\xrightarrow{0}k`$ in degrees 0 and 1. The cone has two nonzero cohomology groups whose dimensions cancel in the alternating sum. |
| 7.1–7.3 | Suppose the expected matrix has full rank. Can every draw still have rank one? What remains after proving that a successful minor exists? | For $`d>1`$ draw $`d e_i e_i^\top`$ uniformly over the coordinates. The mean is $`I_d`$. Even a positive real minor leaves alignment, arithmetic returns, rationality and independence to be proved. |
| 8.1–8.3 | You know the order and modulus of the first nonzero coefficient. Replace positivity on a real ray by nonvanishing. Is the coefficient determined? | Multiply a solution by a unit complex constant. Order and logarithmic potential are unchanged. Positivity is the missing normalization. |

## Give feedback that identifies the failure

Record three separate scores. For each row the exact array earns 0 or 1 by the practice program. Review the original justification and the changed-hypothesis response by hand on the following scales.

| Points | Justification | Transfer |
| --- | --- | --- |
| 0 | Missing, circular or reaches a false conclusion. | Repeats the earlier conclusion without addressing the change. |
| 1 | Names a relevant method but omits the decisive equality or hypothesis. | Notices the changed condition but offers no evidence for its effect. |
| 2 | Gives a checkable calculation and limits the conclusion to what it proves. | Gives a correct proof or counterexample and explains which inference survives. |

Report three totals out of 8, 16 and 16 respectively. For example, the answer “54, so the Euler characteristic is 54” earns the determinant point and zero for justification. If the learner diagnoses the cycle only after the hint, retain both attempts and label the second as assisted. A number alone is insufficient evidence of proof competence. These are classroom criteria. No empirical validation of a model or benchmark is implied.

## Check the distributed sample

The [sample questions](questions.jsonl) use seed 17. The command `python practice.py key 17` prints the worked answers as JSON lines. These independent calculations illustrate spot checks.

| Item | Check |
| --- | --- |
| 1 | The triangle perimeter is 84. Three bits multiply the half and full perimeters by three, giving 126 and 252. |
| 2 | The sum of weights is $`1/25+1/625=26/625`$. Its half has reciprocal $`625/13`$. |
| 3 | The mixed moments are 5 and 3. Multiply their difference by $`25-1`$ to obtain 48. |
| 4 | There are $`15+12-10=17`$ visible coefficients among 30, leaving 13 free. |
| 5 | The path gives $`392-112-28=252`$. Closing the cycle adds $`-8+16`$. The theorem's forest condition fails. |
| 6 | The determinant is $`24-1=23`$. The two indices are 8 and 3. The new determinant is $`23\cdot24=552`$. |
| 7 | Seven zeros cost at least $`7/8`$. Dividing $`9/107`$ by that cost gives $`72/749`$. |
| 8 | The orders cancel. The leading unit is $`(9/8)(4/3)=3/2`$. |

## When another manuscript arrives

Start with one theorem and record its revision and exact statement. In each row of a proof outline record an implication, the source for its hypotheses, the proof step that uses them and a test case. Mark the row as proved here, imported or conjectural. Compare these rows with the previous revision before rewriting a lesson.

For the next reading group, have one student follow a result forward to its first use in a proof. Have another trace the final theorem backward to its first imported input. They should meet at a statement whose objects, arrows and quantifiers agree. An unmatched statement is a concrete reading question. The [release checker](../preprints/bsd/updates.py) helps find revised sources, while the mathematical comparison requires reading the relevant sections.
