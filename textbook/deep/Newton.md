# 9. One global tensor from local estimates

## 9.1 A problem to attempt before reading on

Work on a unit segment with the matrix $`T=\operatorname{diag}(1,16)`$. In a tensor power of order $`n`$, the diagonal entries are indexed by binary words. A word of weight $`b`$ contributes $`16^b`$. The Euclidean length of the full diagonal is $`257^{n/2}`$. Its geometric value is $`n\ln2`$ by rank.

**First investigation.** Keep a subset of words so that the logarithm of the remaining rank divided by $`n`$ still tends to $`\ln2`$. How small can you make the exponential growth rate of the Euclidean length? Prove a lower bound as well as an upper bound. Then impose an extra requirement. The deleted part must have a strictly smaller exponential rank growth rate, with a gap fixed before $`n`$ grows. Can you approach the same answer?

**Second investigation.** Suppose two observers disagree about which coefficients to delete. Each can estimate the norm of the part that observer retains. You are allowed to invoke the global height estimate of Chapter 2 only on one array defined over one number field. What additional quantities must you control to use both observers' information?

Give yourself time to produce an unsuccessful construction. Record which of its estimates fails. In particular, draw a distinction between an array that is small in a norm and an array that is small in the geometric functional. At the end, return to the first investigation and check your answer against the theorem. The choice of sixteen will make that comparison exact.

## 9.2 What the matrix forces us to invent

Write $`H_2(u)=-u\ln u-(1-u)\ln(1-u)`$ for $`0\le u\le1`$, using $`0\ln0=0`$. We use natural logarithms. The number of words of weight $`b`$ is $`\binom nb`$. For $`u=b/n`$ the binomial expansion of $`(u+1-u)^n`$ shows that
```math
\binom nb\le \exp(nH_2(u)).
```
Indeed the $`b`$-th summand is at most one. This includes both endpoints by direct evaluation. The derivative $`H_2'(u)=\ln((1-u)/u)`$ shows that $`1/2`$ uniquely maximizes $`H_2`$, at value $`\ln2`$.

**Proposition 9.1.** Among sequences of retained sets with normalized log rank tending to $`\ln2`$, the least possible lower limit of normalized log Euclidean length is
```math
\tfrac12\ln2+\tfrac12\ln16=\ln(4\sqrt2).
```
It is achieved by retaining one middle layer. The same number is the infimum if one also requires a strict exponential rank gap for the entire deleted set.

**Proof.** Fix $`0<\eta<1/2`$. There are at most $`(n+1)e^{nH_2(1/2-\eta)}`$ words of weight below $`n(1/2-\eta)`$. This is exponentially smaller than the retained set. Thus at least half of the retained words eventually have coefficients at least $`16^{n(1/2-\eta)}`$. Squaring, adding and taking half the logarithm gives the asserted lower bound after $`\eta`$ decreases to zero.

A middle layer has at least $`2^n/(n+1)`$ elements since it is a largest binomial layer. Its entries are $`16^{\lfloor n/2\rfloor}`$. This gives equality in the limit. But the layer immediately next to it also has exponential rate $`\ln2`$, so deleting all other layers fails the strict-gap requirement.

For the stronger problem, retain all words of weight less than $`n(1/2+\eta)`$. The deleted rank is at most $`(n+1)e^{nH_2(1/2+\eta)}`$. The retained length is at most $`2^{n/2}16^{n(1/2+\eta)}`$. First keep $`\eta`$ fixed, then take the infimum over $`\eta`$. This proves the second assertion.

**The first design decision.** We grouped entries by a statistic $`b`$ because a large norm was concentrated in the upper tail and because the rank of that entire tail could be bounded separately. A general tensor has no preferred bit statistic. Give the second diagonal entry a formal parameter $`U`$, then set $`U=16`$. The old statistic is exactly the degree of a monomial. Our replacement for counting binary words will be the coefficient bound of Chapter 8.

## 9.3 Which coefficient should every place use?

Let $`K`$ be a number field. At a place $`v`$ over $`v_0`$ of $`\mathbb Q`$ use $`n_v=[K_v:\mathbb Q_{v_0}]/[K:\mathbb Q]`$, with $`|p|_v=p^{-1}`$ above $`p`$. At infinite places use the ordinary absolute value under an embedding. Use the maximum entry norm at finite places and the Frobenius norm at infinity. Fix $`\lambda>0`$. Write $`P`$ for the scale-$`\lambda`$ observation and $`\mathbb E_v`$ for expectation conditional on inducing $`v`$ on $`K`$. The probability of that condition is $`n_v`$.

We use the comparison system of Sections 2.10–2.12 under Input A, and Theorem 8.11. Let $`T(X)`$ be a nonzero integral polynomial tensor, meaning that all its coefficient entries lie in $`\mathcal O_K`$. Keep the same placement throughout and fix real weights $`t`$ on the variables $`X`$. Write $`C=H_t(T)`$.

**A tempting wrong order.** At each prime choose an exponent maximizing the corresponding local coefficient value and then sum the estimates. This supplies many arrays, but the height comparison accepts one. Even $`\operatorname{diag}(1,2U)`$ shows the obstruction. At weight zero the geometric mode has $`b/n`$ approaching $`1/2`$. At the prime two and scale one the terms being maximized are $`\binom nb 2^{-b}`$ before taking logs, so the proportion tends to $`1/3`$. There need not be a common maximizer.

**Find the direction of the desired inequality.** The target loss is $`C-P_t(T)`$. To bound it above by a coefficient loss, we need a large geometric term and only an upper bound on the local term of that coefficient. For each $`n`$ choose $`\alpha`$ attaining the geometric maximum in Theorem 8.11. Put
```math
A=[X^\alpha]T^{\otimes n},\qquad
 \bar\Pi(Y)=\frac{\Pi(Y)-t\cdot\alpha}{n},\qquad
 r_v(Y)=\frac{\lambda}{n}\ln\|Y\|_v .
```
Here $`Y`$ is a constant array in the power format. Bars always subtract the same shift, even on corrections. Zero has value $`-\infty`$. The coefficient estimate gives
```math
|\bar H(A)-C|\le e_n,\qquad \bar P(A)\le P_t(T)+e_n,\qquad
 e_n=\frac{W}{n}\ln\binom{nD+b}{b},
```
where $`D`$ bounds the degree, $`b`$ counts the variables, and $`W`$ is the width of the occupied set. The error tends to zero uniformly in the observations. Since every coefficient is integral, comparison on constants followed by the coefficient limit gives $`P_t(T)\le C`$ everywhere on the support.

**First success.** If all complex embeddings have $`\|T\|_F\le e^M`$ on the unit torus, the multivariable coefficient integral gives $`\|A\|_v\le e^{nM}`$ at infinity. For any finite set of finite places the preceding inequalities bound the sum of expected polynomial losses by the corresponding coefficient losses divided by $`n`$, plus an error tending to zero. All other constant losses are nonnegative. Apply the integral height comparison to $`A`$, pass to the limit for that finite set and take the supremum over sets. The result is a bound of $`\lambda M`$. Taking a finite set first avoids adding an error over infinitely many primes.

## 9.4 What a useful local description looks like

A unit torus can give an expensive bound. For a single variable, Cauchy's formula on the circle of radius $`e^\rho`$ improves the logarithmic estimate for coefficient $`\alpha`$ by $`-\rho\alpha`$. The same $`\alpha`$ is an admissible competitor at weight $`t+\rho`$, so
```math
H_{t+\rho}(T)\ \ge\ C-\rho\alpha/n-2e_n.
```
It follows that the price $`\lambda(M+H_{t+\rho}(T)-C)`$ suffices when $`M`$ bounds the log norm on that circle. This is why shifting a weight, rather than blindly increasing the radius, can improve the estimate. For $`T=X^\gamma T_0`$ the two changes cancel exactly.

Now suppose a useful local formula is $`T(X)=S(X,d)`$, introducing extra parameters $`U`$ before substituting $`d`$. After expanding the power, a single $`\alpha`$ leaves many extra exponents $`\beta`$. Improving the norm estimate on all of them can be impossible. Section 9.2 suggests removing those of low geometric value. One further problem intervenes.

**Cancellation can hide inside a group.** Let $`I`$ be an identity matrix of size $`q`$ and $`E`$ its first coordinate projection. The two coefficients $`I`$ and $`-I+E`$ sum to a rank-one matrix. A bound on their sum cannot certify a bound on either summand separately. Two such cancellations can conflict. For instance consider the four blocks
```math
\begin{pmatrix}I&-I\\-I&0\end{pmatrix}.
```
As a list of arrays, the top row and left column each sum to zero. The union of their entries, counted once, sums to $`-I`$. The intersection was critical to both estimates. Subtracting it by inclusion-exclusion would require an estimate we never had.

**Second design decision.** Ask for groups that can overlap only by containment. One way to obtain such a family is to order the extra variables and fix successive prefixes of their exponents. The earliest group that we decide to delete then contains every later deletion on that branch. We can use its estimate intact.

## 9.5 Formulating the height inequality

Let $`\mathcal B`$ be a finite set of places including all infinite ones. These are the places where we can offer alternative norm estimates. Choose the following data separately for each $`v\in\mathcal B`$. Temporarily omit the subscript $`v`$.

**Presentation.** Take $`S(X,U)`$ over $`K`$ with the same format as $`T`$, an ordered list of extra variables, and $`d\in K^{|U|}`$ with $`S(X,d)=T(X)`$. The extra list can be empty.

**Partial evaluations.** For each of finitely many states $`i`$, leave the first $`k_i`$ extra variables formal and substitute the remaining coordinates of $`d`$. Call the resulting polynomial $`S_i`$. Choose a mass $`m_i\ge0`$ and an added weight vector $`w_i`$ on all variables. Its components at evaluated variables are zero. Extend $`t`$ by zeros on $`U`$. Set
```math
C_i=H_{t+w_i}(S_i),\qquad s_v=\sum_i m_i .
```
A further substitution recovers $`T`$, so none of the states is zero. A state may leave no extra variable formal. The list of states may be empty.

**Norm bound.** Choose log radii $`\rho`$ satisfying the coordinatewise condition
```math
\lambda\rho\ \ge\ \lambda(0,\ln|d|_v)+\sum_i m_i w_i.
```
Interpret $`\ln0`$ as $`-\infty`$. At infinity require that $`\|S\|_F\le e^M`$ on the product of circles with those radii $`e^\rho`$. At a finite place require $`\|[(X,U)^e]S\|_v\le e^{M-\rho\cdot e}`$ for every exponent. The real number $`M`$ and all the data above may depend on $`v`$.

**Theorem 9.2 (height inequality with Newton cuts).** With the preceding data, put $`G_v=\lambda M_v+\sum_i m_{v,i}(C_{v,i}-C)`$. Then
```math
\sum_{v\notin\mathcal B}n_v\,\mathbb E_v[C-P_t(T)]
 \le\sum_{v\in\mathcal B}n_v G_v .
```
This is the simultaneous comparison manuscript's height theorem, conditional here on the comparison system. We will prove it from the stated inputs. No sign restriction is imposed on the individual $`G_v`$. The theorem constrains their weighted sum.

**Before the proof.** Predict the cut from the desired price. A surviving term with exponent $`e=(\alpha,\beta)`$ will cost at most $`\lambda M_v-\sum_i m_i w_i\cdot e/n`$. To make this at most $`G_v`$ up to a small tolerance, we would like $`-w_i\cdot e/n\le C_i-C+\delta`$ at each state. The opposite side is precisely where we must be able to delete a whole group. This derivation fixes the sign of the cut.

## 9.6 Cutting the exponent set

Fix a finite target set $`\mathcal T`$ outside $`\mathcal B`$ and fix $`\delta>0`$. We let $`n`$ grow while these choices stay fixed. At a place of $`\mathcal B`$, use the exponent range of the power of its presentation, including missing terms as zeros. Write
```math
D_e=d^\beta[X^\alpha U^\beta]S^{\otimes n},\qquad A=\sum_\beta D_e.
```
Powers with exponent zero contribute a factor one, including when a coordinate of $`d`$ is zero. All exponent counts are polynomial in $`n`$ because the degrees and numbers of variables were fixed in advance.

For state $`i`$ let $`\gamma`$ be a possible prefix of length $`k_i`$. If primes denote prefixes and $`Y_{i,\gamma}`$ denotes the sum over the corresponding group, substitution commutes with taking the other coefficients. Hence
```math
Y_{i,\gamma}=(d')^\gamma
 [X^\alpha (U')^\gamma]S_i^{\otimes n}.
```
Every nonzero scalar has geometric value zero. Applying the coefficient upper bound to this state yields
```math
\bar H(Y_{i,\gamma})\le C_i+w_i\cdot e/n+o(1).
```
The right side is constant within the group because the remaining components of $`w_i`$ vanish. The inequality holds also for a zero sum.

**Definition 9.3 (Newton cut).** Mark the group if
```math
C_i+w_i\cdot e/n\le C-\delta .
```
The normalized exponent vectors on the indicated side of the affine hyperplane are discarded. A mark concerns the sum over a group, including all cancellations in it.

**Lemma 9.4 (an exact cover).** Among the marked groups retain only distinct groups maximal for containment. They cover every discarded exponent exactly once.

**Proof.** Any two prefixes of one exponent agree up to the shorter length. Thus any two groups with a common element are nested. Choose a shortest marked prefix of a discarded exponent. It is unique as a word, even if several states give the same mark. Its group has no larger marked ancestor. Two distinct maximal groups cannot meet. Equivalently one may choose one shortest representative if a restricted exponent range makes a parent and child describe identical sets.

Let $`L_v`$ be the sum over the discarded exponents, using these intact groups. For a sum of at most $`J_n`$ arrays the penalty in $`\bar H`$ from Lemma 8.2 is at most $`W\ln J_n/n`$. Here $`J_n`$ grows at most polynomially. We have proved
```math
\bar H(L_v)\le C-\delta+o(1).
```
The $`o(1)`$ is uniform over groups since a fixed finite list of coefficient estimates suffices.

## 9.7 Charging the survivors

**Lemma 9.5.** At its own place each correction satisfies
```math
r_v(A-L_v)\le G_v+\delta s_v+o(1).
```

**Proof.** At infinity apply Cauchy's formula in every variable. Integrating the tensor-valued function on the torus against the corresponding exponential character extracts the coefficient multiplied by $`e^{\rho\cdot e}`$. The norm of the integral against normalized angular measure is bounded by the maximum of the integrand's norm. Frobenius norms multiply on products, so the coefficient norm is at most $`e^{nM-\rho\cdot e}`$. At a finite place every product contributing to this coefficient has the same upper bound, and the ultrametric inequality keeps it on summation.

For any nonzero surviving term,
```math
\begin{aligned}
 r_v(D_e)&\le\lambda M+\frac{\lambda}{n}
                  (\ln|d^\beta|_v-\rho\cdot e)\\
 &\le\lambda M-\sum_i m_i w_i\cdot e/n\\
 &\le\lambda M+\sum_i m_i(C_i-C+\delta).
\end{aligned}
```
The second step multiplies the coordinatewise radius condition by nonnegative exponents. If a coordinate of $`d`$ is zero, only exponent zero can survive with a nonzero term. Omit that coordinate. The last step reverses every failed cut and uses nonnegative masses. An archimedean triangle inequality on polynomially many terms adds only $`o(1)`$ after normalization. A finite place costs no additional factor. This proves the lemma.

**Why three kinds of control are needed.** We have a small geometric value of $`L_v`$ everywhere and a good norm for $`A-L_v`$ at $`v`$. To transfer the correction to a common array we also need a coarse bound on $`L_v`$ at other places. Take a positive integer $`D_0`$ clearing the entries of all the finitely many arrays
```math
d^\eta[X^\xi U^\eta]S
```
from the original presentations. Each monomial of a power expands into products of $`n`$ original arrays, so $`D_0^n L_v`$ is integral. If at a fixed place each original array has norm at most $`F\ge1`$ and there are at most $`J`$ monomials per presentation, then $`\|L_v\|\le(JF)^n`$. Each of the at most $`J^n`$ ordered choices enters at most once. Thus $`r_w(L_v)`$ is bounded above at every fixed $`w`$, uniformly in $`n`$.

## 9.8 Why approximation alone is insufficient

We want one array of the form
```math
B=A-\sum_{v\in\mathcal B}c_v L_v,
```
where $`c_v`$ is close to one at $`v`$ and close to zero at the other places under observation. Choosing the $`c_v`$ integral everywhere would make the global bound convenient. But a nonzero algebraic integer cannot be tiny at every infinite place. Its nonzero rational integer norm has absolute value at least one.

Ordinary weak approximation allows denominators without specifying where or how large they are. At a new denominator prime, multiplying $`L_v`$ by $`c_v`$ can consume all of the strict gap $`\delta`$. We need a denominator large enough at infinity for accurate approximation and small enough at each prime for the gap to survive.

**Lemma 9.6 (sharing a denominator).** For disjoint finite sets $`\mathcal B,\mathcal T`$ as above and any $`R,\lambda,\delta>0`$, there is a fixed finite set $`\mathcal P`$ of rational primes lying under no place of $`\mathcal B\cup\mathcal T`$ with the following property. For every sufficiently large $`n`$ one can choose an integer $`m>0`$ supported on $`\mathcal P`$ and $`c_v=z_v/m`$ with $`z_v\in\mathcal O_K`$, such that
```math
|c_v-\mathbf{1}_{v=w}|_w\le e^{-Rn}\quad(w\in\mathcal B\cup\mathcal T),
 \qquad \frac{\lambda}{n}\ln|1/m|_p\le\delta/2
 \quad(p\in\mathcal P).
```

**Proof.** Choose an integer $`C_0>0`$ with $`|C_0|_w\le e^{-R}`$ at all specified finite places by taking sufficiently high powers of the underlying primes. Use $`C_0=1`$ if there are none. For $`m`$ supported away from them, require
```math
z_v\equiv m\mathbf{1}_{v=w}
 \pmod{\mathfrak p_w^{\,n\operatorname{ord}_w(C_0)}}
```
at each specified finite $`w`$. Distinct prime ideals are comaximal, even for distinct places over the same rational prime. The Chinese remainder theorem gives a solution. Adding any element of $`C_0^n\mathcal O_K`$ preserves it.

Under the Minkowski embedding the ring of integers is a full lattice in the product of the archimedean completions. A bounded fundamental parallelepiped gives a constant $`A_K`$ such that every target is within $`A_K`$ of a point in any translate of that lattice in the maximum norm. Scaling by $`C_0^n/m`$ therefore gives simultaneous archimedean errors at most $`A_K C_0^n/m`$ for each $`c_v`$.

A single prime could make $`m`$ huge, but the allowed exponent there is capped. Instead take
```math
m=\prod_{p\in\mathcal P}
      p^{\lfloor n\delta/(2\lambda\ln p)\rfloor}.
```
Each prime now contributes at most the permitted amount. Also
```math
\frac{\ln m}{n}\ge\frac{|\mathcal P|\delta}{2\lambda}
                    -\frac1n\sum_{p\in\mathcal P}\ln p .
```
Choose the number of primes so the first term strictly exceeds $`R+\ln C_0`$. Fix those primes before increasing $`n`$. The archimedean error becomes smaller than $`e^{-Rn}`$, completing the proof.

**Exercise in choosing parameters.** If $`K=\mathbb Q`$, $`R=\ln2`$, the only specified finite prime is two, $`\lambda=1`$ and $`\delta=2\ln2`$, we may use $`C_0=2`$. The strict inequality above asks for more than two auxiliary primes. With $`\{3,5,7\}`$ the floor losses cost at most a factor $`105`$ in the denominator. Thus $`m\ge 2^{3n}/105`$ and even the crude covering constant one gives errors at most $`2^{-n}`$ once $`2^n\ge105`$. The prime set stays fixed. Letting it grow with $`n`$ would complicate the final summation of errors.

## 9.9 Paying for denominators in the global comparison

The integral comparison cannot yet be applied to $`B`$. We first establish exactly what it says for a constant nonzero array $`Y`$ over $`K`$ with denominators.

**Lemma 9.7.** On the support above each finite $`w`$ and globally in expectation, respectively,
```math
\begin{aligned}
 P(Y)&\le H(Y)+\lambda\ln\|Y\|_w,\\
 \sum_{w\nmid\infty}n_w\mathbb E_w[H(Y)-P(Y)]
   &\le\lambda\sum_{w\mid\infty}n_w\ln\|Y\|_w.
\end{aligned}
```

**Proof.** Let $`\mathfrak a`$ be the fractional ideal generated by the entries. Choose $`b\in\mathfrak a^{-1}`$ outside $`\mathfrak p_w\mathfrak a^{-1}`$. The latter inclusion is proper by invertibility of fractional ideals. Then $`bY`$ is integral and the smallest entry valuation at $`w`$ is zero. Thus $`|b|_w\|Y\|_w=1`$. Local domination for $`bY`$ and the scalar rule yield the first assertion.

For the second assertion take any nonzero common denominator $`b`$. In the global comparison for $`bY`$ the left side acquires $`-\lambda\sum_{w\nmid\infty}n_w\ln|b|_w`$ and the right side acquires $`\lambda\sum_{w\mid\infty}n_w\ln|b|_w`$. The product formula makes those additions equal. Only finitely many finite summands change. This justifies both convergence and cancellation.

After normalization the first inequality is $`\bar P(Y)\le\bar H(Y)+r_w(Y)`$. The shift $`t\cdot\alpha`$ cancels exactly. Notice that an array integral at $`w`$ alone already has nonnegative loss there.

## 9.10 A single array for all observers

**Proof of Theorem 9.2.** Enlarge the finite target set $`\mathcal T`$ to include every place over $`D_0`$ outside $`\mathcal B`$. This only increases the desired left side because the polynomial losses are nonnegative. Choose $`F_0`$ bounding every $`r_w(L_v)`$ for $`w\in\mathcal B\cup\mathcal T`$ by Section 9.7.

At each target $`w`$, a fixed nonzero polynomial entry of $`T`$ has scalar value
```math
b_w=\max_{\xi:a_\xi\ne0}
           \{\lambda\ln|a_\xi|_w-t\cdot\xi\}.
```
Extraction of the entry is integral, so $`b_w\le P_t(T)`$ for every observation over $`w`$. This gives a lower bound independent of the random functional. Choose $`R`$ large enough that
```math
F_0-\lambda R<G_w\quad(w\in\mathcal B),\qquad
 C+F_0-\lambda R<b_w\quad(w\in\mathcal T).
```
Apply Lemma 9.6 and form $`B`$ as in Section 9.8. All future errors are uniform on the finitely many conditional supports involved.

**First check that $`B`$ is geometrically large.** The geometric value of every nonzero scalar is zero, so each $`c_v L_v`$ has adjusted value at most $`C-\delta+o(1)`$. Use the ordinary sum estimate twice, first on $`B`$ and then on $`A=B+\sum_v c_vL_v`$. This gives
```math
\begin{aligned}
 \bar H(B)&\le\max\{\bar H(A),C-\delta\}+o(1),\\
 \bar H(A)&\le\max\{\bar H(B),C-\delta\}+o(1).
\end{aligned}
```
The second line excludes $`B=0`$ for large $`n`$. More quantitatively, bound the errors in the individual inputs and sum bounds by $`\epsilon`$ and suppose $`3\epsilon<\delta`$. In the reverse bound the correction can contribute at most $`C-\delta+2\epsilon<C-\epsilon\le\bar H(A)`$. Hence $`\bar H(B)\ge C-2\epsilon`$, and the forward bound yields $`\bar H(B)\le C+2\epsilon`$. Thus $`\bar H(B)=C+o(1)`$.

**Target places.** At $`w\in\mathcal T`$ every $`c_v`$ is exponentially small, so $`r_w(c_vL_v)\le F_0-\lambda R`$. Lemma 9.7 bounds the local adjusted value of each correction by $`C-\delta+F_0-\lambda R+o(1)<b_w`$ for large $`n`$. Therefore $`\bar P(B)\le P_t(T)+o(1)`$ by Section 9.3 and the ordinary sum estimate. The adjusted coefficient loss is at least the desired polynomial loss up to a vanishing error.

**Places of deformation.** At $`w\in\mathcal B`$ write
```math
B=(A-L_w)+\sum_{v\in\mathcal B}
          (\mathbf{1}_{v=w}-c_v)L_v .
```
Each error has normalized log norm below $`G_w`$. Lemma 9.5 and the norm triangle inequality give $`r_w(B)\le G_w+\delta s_w+o(1)`$.

**Auxiliary primes.** Over $`p\in\mathcal P`$ the original $`L_v`$ are integral because all places above $`D_0`$ were already excluded. The denominator of a correction costs at most $`\delta/2`$ in normalized log norm. Hence $`\bar P(c_vL_v)\le C-\delta/2+o(1)`$. Since $`\bar P(A)\le P_t(T)+o(1)\le C+o(1)`$, we get $`\bar P(B)\le C+o(1)`$. The total loss over these places is at least $`-o(1)`$. The set $`\mathcal P`$ is fixed for this choice of target set and margin.

**All remaining places.** The array $`B`$ is locally integral there. Its loss is nonnegative by Lemma 9.7. There is no small negative error to sum over infinitely many places.

**The final inequality.** Apply Lemma 9.7 globally to $`B`$ and divide by $`n`$. At each finite place of deformation the loss is at least $`-r_w(B)`$, so moving these terms to the other side adds at most their weighted log norms. The infinite places are already on that side. Keeping only the target losses and accounting for the auxiliary primes yields
```math
\sum_{w\in\mathcal T} n_w\mathbb E_w[C-P_t(T)]
 \le \sum_{w\in\mathcal B} n_w(G_w+\delta s_w)+o(1).
```
Send $`n`$ to infinity first, then $`\delta`$ to zero. Only now take the supremum over finite target sets. Every term on the left is nonnegative, so that supremum is the full sum. This proves Theorem 9.2.

**An audit of the quantifiers.** Changing the target set can change $`F_0`$, $`R`$ and the auxiliary primes. Shrinking the margin can also force many more auxiliary primes. Nothing in the proof chooses one corrected array that works to arbitrary accuracy at every place. For a given finite list and a given tolerance the same array works throughout that list. That is enough for the final inequality.

## 9.11 Returning to sixteen

Use $`K=\mathbb Q`$, $`\mathcal B=\{\infty\}`$, $`\lambda=1`$, $`T=\operatorname{diag}(1,16)`$ without $`X`$ variables and $`S(U)=\operatorname{diag}(1,U)`$, $`d=16`$. Then $`C=\ln2`$. Choose a single formal state of mass four, weight $`w=-\ln2`$, and radius one, so $`\rho=0=\ln16+4w`$. Its value is $`C_1=\ln3`$, the log norm bound is $`M=\tfrac12\ln2`$, and the theorem gives
```math
G_\infty=\tfrac12\ln2+4\ln(3/2)<\tfrac12\ln257.
```
The inequality follows by exponentiating twice, since $`2(3/2)^8<257`$. The estimate has improved without inserting the answer for any finite prime.

With $`\delta=\tfrac23\ln2-\ln(3/2)>0`$ the cut deletes precisely the terms with $`b/n\ge2/3`$. For six copies it deletes $`15+6+1=22`$ words. The retained rank is $`42`$. For large powers the cost of the deleted rank has an exponential gap. At six copies the small finite error cannot simply be dropped.

**Optimize the entire family.** Allow any finite list of formal states with masses $`m_i`$ and weights $`w_i`$. States evaluating the only variable have weight zero and contribute zero. The least possible log norm bound at radius $`e^\rho`$ is $`\tfrac12\ln(1+e^{2\rho})`$. Arithmetic–geometric mean gives
```math
C_i-C=\ln((1+e^{-w_i})/2)\ge-w_i/2 .
```
Using $`\rho\ge\ln16+\sum_i m_i w_i`$ in this direction yields
```math
G_\infty\ge\tfrac12\ln(1+e^{2\rho})+(\ln16-\rho)/2
       \ge\tfrac12\ln2+\tfrac12\ln16 .
```
The last step uses $`e^\rho+e^{-\rho}\ge2`$. Take $`\rho=0`$ and one state of mass $`m`$ with weight $`-\ln16/m`$. Differentiating $`\ln((1+e^u)/2)`$ at zero gives derivative $`1/2`$. The resulting prices converge to the lower bound as $`m`$ tends to infinity. For each fixed $`m`$ we first use the theorem with its own fixed data.

The infimum is exactly the answer to Proposition 9.1. Yet the actual total polynomial loss at scale one, computed by Smith factors, is only $`\ln(32/17)`$. The only contributing prime is two. Thus solving the best-price problem for this particular presentation does not give equality in the arithmetic height theorem. One must specify what was optimized before calling a bound sharp.

## 9.12 From a finite estimate to a first-order statement

**Corollary 9.8.** Suppose the Frobenius norm of $`T`$ on the unit torus is at most $`e^M`$ in every embedding. Then
```math
\sum_p\mathbb E_p\left[
 \lim_{\lambda\downarrow0}
 \frac{H_t(T)-(P_\lambda)_t(T)}{\lambda}\right]\le M .
```

**Proof.** Apply Theorem 9.2 with only infinite places of deformation, the original polynomial, no states and zero log radii. Their weights sum to one. The bound at scale $`\lambda`$ is $`\lambda M`$. On a fixed scale-one observation each coefficient value is convex in $`\lambda`$ by Section 8.8. The coefficient maximum at level $`n`$ is convex as a maximum of these functions after constant shifts and positive scaling. Its pointwise limit is convex, so the loss is concave and nonnegative. The secant argument of Theorem 8.8 and monotone convergence on the same laws give the result.

**A false extension.** A bound on a sum of local losses cannot identify them individually. For example $`\operatorname{diag}(1,2)`$ and $`\operatorname{diag}(1,3)`$ have the same rank and satisfy the common unit-torus bound with $`M=\tfrac12\ln10`$. Their nonzero losses are supported on different primes. A proof of an equality of global analytic and arithmetic volumes still needs a construction identifying the quantities and a reason for the remaining error to vanish. No output of this chapter alone supplies the central volume input of Chapter 5.

## 9.13 Reconstruction and Lean

**Closed-book problem.** Recover the proof with the norm inequality hidden. Derive the sign of every added weight from the cost of a surviving exponent. Give a two-by-two example showing why crossing groups can fail. Finally locate the exact step that would become invalid if the number of auxiliary primes were allowed to grow without control.

**Solution.** Start with $`r_v(D_e)\le\lambda M-\sum_i m_i w_i\cdot e/n`$. Each summand must be bounded above by $`m_i(C_i-C+\delta)`$, so we keep the side $`C_i+w_i\cdot e/n>C-\delta`$. The row and column in Section 9.4 give the crossing counterexample. If the number of auxiliary primes grows, a per-prime error of size $`1/n`$ at $`n`$ such primes can sum to one. The passage from pointwise control to the auxiliary total in Section 9.10 would need a new uniform estimate.

**Formal check of the grouping step.** A word is a list of labels. In [Newton.lean](../../lean/Newton.lean), `Top` means that there is no strictly shorter marked ancestor. The relation written with a less-than sign, plus and colon in the code is the list prefix relation. The [shortest-prefix argument](../../lean/Newton.lean#L19-L47) and [disjointness](../../lean/Newton.lean#L49-L55) imply the following exact statement for an arbitrary alphabet.

```lean
theorem uniqueCover (x : List α) (hit : ∃ v ∈ marks, v <+: x) :
    ∃ u, Top marks u ∧ u <+: x ∧
      ∀ v, Top marks v → v <+: x → v = u := by
  obtain ⟨u,hu,ux,lower⟩ := shortest marks x hit
  have top : Top marks u :=
    ⟨hu, fun v hv vu => lower v hv (vu.trans ux)⟩
  exact ⟨u,top,ux,fun v hv vx => disjoint marks x v u hv top vx ux⟩
```

**Formal check of the inequalities.** The [weighted sum proof](../../lean/Newton.lean#L81-L102) uses rational inputs with arbitrary finite lists of states. [Preservation](../../lean/Newton.lean#L104-L111) uses both sum estimates. In the [final calculation](../../lean/Newton.lean#L138-L152), `estimates` quantifies first over the margin and then over the allowed aggregate error. The proof removes the error before the margin. Here `bad` is the signed loss on finite deformation places, `finite` is the corresponding weighted norm bound, and `arch` is the archimedean part.

```lean
theorem finiteTarget (target budget k : Rat) (hk : 0 ≤ k)
    (estimates : ∀ δ : Rat, 0 < δ →
      ∀ err : Rat, 0 < err →
      ∃ observed bad aux rest arch finite : Rat,
        target ≤ observed+err ∧ -finite ≤ bad ∧ -err ≤ aux ∧
        0 ≤ rest ∧ observed+bad+aux+rest ≤ arch ∧
        arch+finite ≤ budget+δ*k+err) :
    target ≤ budget := by
  apply closeBound target budget k hk
  intro δ hd
  apply closeBound target (budget+δ*k) 3 (by grind)
  intro err he
  obtain ⟨o,b,a,r,i,f,go,fb,ab,nonneg,g,up⟩ := estimates δ hd err he
  have := ledger target o b a r i f err go fb ab nonneg g
  grind
```

The arithmetic construction in the proof above establishes the estimates for real quantities. The rational Lean theorem verifies their algebraic use. It has no formal model of the adelic probability laws or weak approximation.

**Sources.** Compare the [deformation data and Newton cuts](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L1222-L1423), [simultaneous approximation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L1424-L1481), [coefficient groups and corrections](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L1482-L1635) and [summation and first-order loss](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L1636-L1680) in the pinned manuscript. The extremal problem for the diagonal array and the optimization over its fixed presentation are exercises developed here. They are a way to rediscover the roles of the weights and the strict margin.
