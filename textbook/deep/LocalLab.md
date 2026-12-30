# 67. A laboratory with two branches

## 67.1 Predict the answer before computing

Work in $`R=\mathbb F_3[y]/(y^2)`$, with separated coordinates $`B=R\oplus R`$ and common submodule $`L=\{(a,a):a\in R\}`$. Then $`B/L`$ is $`R`$ by subtraction. All lengths in this exercise are dimensions over $`\mathbb F_3`$. An input coordinate with threshold $`l_j`$ allows two independent elements of $`y^{l_j}R`$. The projected length $`g(M)`$ is therefore $`\sum_j(2-l_j)`$. This model isolates an index calculation. It does not model all the local station axioms, the limiting curve or the arithmetic realization.

On the first branch use the Pascal entries $`\binom ij`$ and on the second use $`\binom ij(1+y)^i`$. Take $`J=k=2`$. Try three experiments before reading on. Use $`(l_0,l_1)=(0,1)`$ with three output blocks, $`(0,2)`$ with only the first block and $`(0,0)`$ with two blocks. Which simultaneous projected images have larger dimension than the corresponding projected inputs? Find a coefficient that carries one new independent condition in each failure.

## 67.2 A hand calculation of three ranks

Let the two input columns be $`(a,b)`$ and $`(c,d)`$ where the pairs record the first and second branches. Apply the same inverse Pascal matrix on the two branches. It preserves the common submodule, so after subtraction it is an invertible operation on the projected output. By Chapter 61 the first three output differences are
```math
a-b,\qquad c-yb-(1+y)d,\qquad -2yd .
```
Indeed row two from column zero contains $`y^2=0`$, and the last expression uses $`y(1+y)=y`$. All later rows vanish because $`h-j\ge2`$. For $`r=0`$ the third row is absent.

**An exact ramp.** At $`(0,1)`$ we have $`c,d\in yR`$. The last row vanishes. The first row fills $`R`$ and the second fills $`yR`$ independently, by setting $`b=d=0`$ and varying $`a,c`$. Thus $`g(\mathbf GM)=3=g(M)`$. Even a third output block adds nothing. The number of distinct projected outputs is $`3^3=27`$.

**Removing the ramp.** At $`(0,2)`$ we have $`c=d=0`$. The first row still fills $`R`$. Holding $`a-b`$ fixed while varying the constant coefficient of $`b`$ varies $`-yb`$ freely in $`yR`$. Thus $`g(\mathbf GM)=3`$ but $`g(M)=2`$. Here $`r=0`$ and there was no edge condition to check. The excess comes from the jump of two across one step. Congruence of the two inputs in the first coordinate need not imply congruence after this first-block action.

**Removing the edge.** At $`(0,0)`$ the first two rows fill $`R^2`$. Fix $`b=0`$ and prescribe their values $`u,v`$ by choosing $`a=u`$ and $`c=v+(1+y)d`$. Then $`-2yd`$ still varies freely in $`yR`$ since two is nonzero in $`\mathbb F_3`$. The gain increases from four to five once we add the second block. The projected image has $`243`$ elements. Without the extra block its size is $`81`$. This time the sequence was a perfect ramp.

Changing the characteristic to two kills the exhibited third row. The edge estimate is sufficient uniformly in the characteristic. This example shows why one should not claim it is necessary for every fixed matrix.

## 67.3 Independent checks of the computation

The repository contains a script named `verify_intervals.py` in the chapter directory. It uses two methods for the worked cases. The first expands the **original** binomial entries in the monomial basis and computes the column rank of the projected map by elimination over a prime field. The second enumerates every input pair in the small ring and counts distinct projected outputs. Neither needs the triangular row calculation.

More generally, in $`\mathbb F_p[y]/(y^k)`$ glue the branches by equality modulo $`y^m`$, $`1\le m\le k`$. A basis input $`y^d`$ in coordinate $`j`$ of the second branch contributes to the difference in output row $`i`$ and degree $`u`$ the coefficient
```math
-\binom ij\binom i{u-d}\quad(d\le u<m)
```
and zero for $`u<d`$. On the first branch it contributes $`\binom ij`$ at $`u=d`$ only. This describes every column of the independent rank test. The input gain is $`\sum_j(m-l_j)_+`$. Moving one threshold by one changes the input space by at most two dimensions. For nested inputs the two image ranks thus change by amounts in $`[0,2]`$, so their difference changes by at most two in absolute value. The triangular proof and comparison to an exact path yield
```math
0\le g(\mathbf GM)-g(M)\le 2\min_x\sum_j|x_j-l_j|.
```
The minimum is over the admissible paths for the given output count. This tests the total-displacement proof of Chapter 64 independently of any limiting argument.

The script also checks the two optimizers against exhaustive enumeration of all paths on small tables. For $`1\le J\le6`$, $`1\le k\le\min(J,5)`$ it compares every nondecreasing threshold list both with and without the edge condition. It checks the difference identity by repeated adjacent subtraction, including rows above the diagonal. Finite verification supplements the general proofs and cannot replace the hypotheses on the towers.

## 67.4 Rebuild the mixed window argument on two lines

Take $`Y=\mathbb Q_p(1,0)`$ and $`U=\mathbb Q_p(1,p^s)`$ with $`s\ge0`$. Use $`F=\mathbb Z_p^2`$ and enlarge it to $`G=\mathbb Z_p\oplus p^{-g}\mathbb Z_p`$ with integer $`g\ge0`$. On a bar of length $`h`$ the old intersection has length $`\min(s,h)`$, because the second coordinate must vanish modulo $`p^h`$. In the new basis the slope coordinate is $`p^{s+g}`$, so the new excess is $`\min(s+g,h)`$. The actual lines intersect trivially. The lattice on $`U`$ does not grow because its first coordinate already constrains the parameter. Its projection to the quotient by $`Y`$ gains $`g`$. Hence $`D(U)=-g`$.

With $`s=1,g=2,h=1`$ both excesses on the same short bar are one, so their difference cannot recover the defect. Enlarging the new window to $`h+g=3`$ gives $`3-1=2`$ in the reverse inequality of Chapter 62. The mixed window in that argument was doing measurable work.

## 67.5 What should now be reproducible?

Close the book. Derive the factor $`26000`$ without assuming bounded individual costs, recover the post-slice law of a permuted pair and explain why transforming a full module does not automatically transform a subquotient. Next, derive the local estimate first with the uniform allowance and then with the minimum average displacement. The [examination](../trials/Intervals.md) changes the distributions, dimensions, characteristic and endpoint constraints. Use the [worked key](../trials/IntervalsKey.md) only after committing to solutions.

The claims in Section 43.1 can now be traced to earlier inputs. To continue backward, isolate the primitive station height bound supplying $`C_0`$, the construction of the common legal presentations and the geometric extraction giving one witness in each extension. In the leading-coefficient direction, the central volume comparison and the integral and analytic identifications remain separate tasks. Nothing in the finite ranks or Lean files establishes those inputs.
