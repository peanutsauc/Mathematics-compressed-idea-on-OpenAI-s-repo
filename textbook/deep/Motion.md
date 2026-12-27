# 8. Moving tensors and reading coefficients

## 8.1 The cost of moving two ends together

A wire of dimension $`q\ge2`$ joins $`0`$ to $`1`$ on the real line. Translate both ends by $`10`$. The initial and final lengths are one. So is the length halfway through. Now take the midpoint of the first coordinate, holding the second fixed, and bound the result by the two endpoint values. Repeat for the other coordinate. The four lengths entering this argument are
```math
\begin{pmatrix}1&11\\9&1\end{pmatrix}.
```
Their average is $`11/2`$. The desired bound is one. Separate convexity has introduced a trip from $`0`$ to $`11`$ and another from $`10`$ back to $`1`$. Increasing the translation makes the error arbitrarily large. How can a proof discard precisely the two mixed journeys?

The answer uses the two ways of inserting and deleting an index in an exterior power. They will give two computations of the same array, one cheap at each unwanted corner. We will turn those computations into a contraction of the error. In the second half of the chapter, moving every position together with a change of scale lets us read a tensor over a rational function field from its polynomial coefficients.

**Reading order and inputs.** Read Sections 1.1, 1.7 and 2.8 first. We use natural logarithms. Sections 8.2 through 8.7 assume only the tensor functional axioms. Section 8.8 uses the simultaneous comparison obtained in Chapter 2 under Input A. For the extension at a finite place we need no comparison laws. They return when passing to the geometric functional. Sections 8.16–8.18 describe the formal proofs and the sources.

**Theorem 8.1 (joint convexity).** Fix a nonzero array $`T`$ and a tensor functional $`\Pi`$. List the leg positions as $`\mathbf x=(x_1,\ldots,x_m)`$ in $`(\mathbb R^2)^m`$. For arbitrary placements $`\mathbf x,\mathbf y`$ and $`0\le t\le1`$,
```math
\Pi(T;(1-t)\mathbf x+t\mathbf y)
 \le (1-t)\Pi(T;\mathbf x)+t\Pi(T;\mathbf y).
```
Moreover simultaneous translation of all positions leaves the value unchanged. Different legs may pass through one another and share positions during the motion.

## 8.2 Three inequalities from the axioms

A scalar $`c`$ has value $`-\nu(c)`$ for the given additive nonarchimedean valuation, which may be trivial. Write $`\nu(0)=+\infty`$. A map applied at a single site is integral when each entry has nonnegative valuation. Such maps cannot increase $`\Pi`$. Products add values. Direct sums at a finite nonempty set $`S`$ have value
```math
s_w(a_1,\ldots,a_M)=w\ln\sum_j \exp(a_j/w),\qquad w=W(S)>0,
```
where $`a_j`$ are the summand values. For $`w=0`$ use the maximum. The width $`W`$ is half the convex hull perimeter, with a segment counted twice. We use $`-\infty`$ for zero arrays. At a shared site the local space is the tensor product of the legs present there. Empty sites carry a unit factor.

**Lemma 8.2 (addition).** If $`T_1,\ldots,T_M`$ have identical shapes and positions in $`S`$, then
```math
\Pi\left(\sum_j T_j\right)\le\max_j\Pi(T_j)+W(S)\ln M.
```
Indeed, form the direct sum with a separate block label at every site. The map sending each copy of a basis to the same basis forgets that label. All entries are zero or one. After applying these maps at all sites the result is ordinary addition. Bound each exponential by the largest exponential. The maximum convention also proves the assertion at one point.

**Lemma 8.3 (transport).** Moving a dimension-$`q`$ leg from $`x`$ to $`y`$ changes the value by at most $`\|x-y\|\ln q`$ in absolute value.

**Proof.** For distinct sites, the shared index $`D_{xy}(q)=\sum_a e_a\otimes e_a`$ is the direct sum of $`q`$ unit scalars on the two sites. Its value is $`\|x-y\|\ln q`$. Multiply by this wire and contract the old leg with its near end using $`e_i\otimes e_a\mapsto\delta_{ia}`$. At the far end the same index survives. Reverse the construction to get the other inequality. At coincident sites nothing moves. In particular, a wire whose ends coincide is just a nonzero vector with integral coordinates containing a one and has value zero. It can be created from or restricted to the unit by integral maps.

Move the legs in succession to get
```math
|\Pi(T;\mathbf x)-\Pi(T;\mathbf y)|
 \le\sum_i \|x_i-y_i\|\ln q_i .
```
This establishes continuity. The triangle inequality alone gives no averaging inequality in the velocities.

**Lemma 8.4 (entry bounds).** Suppose $`T`$ has $`b`$ nonzero entries and $`a`$ is the largest scalar value of those entries. Then
```math
a\le\Pi(T)\le a+W(S)\ln b .
```
To extract one entry, project at each site to the prescribed coordinate. To reconstruct $`T`$, sum the $`b`$ entries times their basis tensors and apply Lemma 8.2. The basis tensors have value zero by integral inclusion and projection. The upper and lower bounds are unchanged by translating every site because the width is unchanged.

## 8.3 Turning geometry into a four-corner inequality

It suffices to establish the midpoint case. Repeated bisection covers dyadic fractions and Lemma 8.3 gives all other parameters. Induct on the number of moving legs, allowing any number of stationary legs and all arrays at once. With none moving there is equality. Legs of dimension one can be ignored by transport.

Select one moving leg of dimension $`q\ge2`$. Its endpoints $`x_0,x_1`$ have distance $`d>0`$. All remaining legs move from configuration $`Y_0`$ to $`Y_1`$. Write $`x_t`$ and $`Y_t`$ for linear interpolation. Use
```math
N(t,s)=\Pi(T;x_t,Y_s),\quad N_{ij}=N(i,j),\quad m=N(1/2,1/2).
```
Put
```math
\begin{aligned}
 D&=N_{00}+N_{11}, & C&=N_{01}+N_{10}, & \Delta&=C-D,\\
 r_i&=(N_{i0}+N_{i1})/2, && c=r_0-r_1 .
\end{aligned}
```
Here $`C`$ is the cross sum. The number $`c`$ is a difference of row averages. Its role is to balance two bounds at the midpoint. Transport at $`Y_0`$ and $`Y_1`$ gives $`|c|\le d\ln q`$. The outer induction gives $`N(i,1/2)\le r_i`$.

We will prove a family of assertions, each uniform in the array, the placements and the choice of distinguished moving leg. For $`k=2,4,8,\ldots`$ let the assertion be
```math
\mathcal A_k:\qquad 2k m\le (k-1)D+C,
 \qquad\text{equivalently}\qquad
 m\le D/2+\Delta/(2k).
```
At $`k=2`$ the right side is the average of all four values. Doubling $`k`$ halves the coefficient of the excess. The proof of the initial assertion will itself require work. We cannot use joint convexity for the distinguished leg before proving even the one-leg case.

**The target for a better computation.** The definitions give
```math
r_1+c/2=r_0-c/2=(D+C)/4,\qquad
 N_{11}+c=N_{01}-\Delta/2,\quad
 N_{00}-c=N_{10}-\Delta/2 .
```
Thus a computation starting from row one and paying $`c`$ at the opposite end would supply the desired replacement at $`01`$. A computation starting from row zero and paying $`-c`$ would supply it at $`10`$. Negative adjustments make sense if we replace an auxiliary wire by a smaller wire and subtract the original cost.

## 8.4 Exterior algebra with the signs visible

Take $`n`$ tensor copies, grouping corresponding legs together. The selected dimension is now $`Q=q^n`$. Fix the basis $`e_1,\ldots,e_Q`$ of a vector space $`V`$. For $`A\subseteq\{1,\ldots,Q\}`$ let $`e_A`$ be the wedge of its basis vectors in increasing order. Write $`b_i(A)=\#\{a\in A:a<i\}`$.

**Definition 8.5.** Exterior multiplication $`L_i`$ by $`e_i`$ inserts $`i`$ if absent. Contraction $`D_i`$ by the dual coordinate deletes $`i`$ if present. Both operations carry the sign $`(-1)^{b_i(A)}`$ when performed on $`e_A`$, and give zero when the operation is unavailable. They raise and lower degree by one.

**Lemma 8.6 (the mixed anticommutator).** In every degree,
```math
D_j L_i+L_i D_j=\delta_{ij}\operatorname{Id}.
```

**Proof.** For $`i=j`$ exactly one order can be performed. The second operation undoes the first and has the same sign because the number of smaller indices has not changed. The signs multiply to one.

For $`i\ne j`$ both orders vanish unless $`i`$ is absent and $`j`$ is present. In the remaining case they arrive at the same subset. The sign exponent for inserting first is
```math
b_i(A)+b_j(A)+\mathbf{1}_{i<j}.
```
Deleting first instead gives $`b_j(A)+b_i(A)-\mathbf{1}_{j<i}`$. The exponents differ by one. Cancellation is an identity over the integers and therefore also holds in characteristic two. In particular we never divide by a factorial to construct exterior projections.

**A sign check.** Let $`A=\{1,3\}`$, $`i=2`$ and $`j=3`$. Inserting first gives $`-e_{\{1,2,3\}}`$ and deletion then gives $`-e_{\{1,2\}}`$. Deleting first gives $`-e_{\{1\}}`$ and insertion gives $`+e_{\{1,2\}}`$. Both terms are needed. If we use unsigned subset operations over the rationals, the two answers add to twice the final vector.

**Why this algebra fits the geometry.** We need an identity on an index of dimension $`Q`$ that is a sum of two terms factoring through adjacent degrees. Lemma 8.6 achieves precisely that, with matrices whose entries belong to $`\{0,1,-1\}`$. Thus all operations remain legal at every finite place. The sizes of the intermediate spaces can change while the identity still recovers the original index.

## 8.5 Balancing the two new wire sizes

Choose $`1\le l\le Q-1`$ and put
```math
R=\binom Ql,\quad R_+=\binom Q{l+1},\quad R_-=\binom Q{l-1}.
```
The auxiliary wire will have dimension $`R`$. The two computations will use the nearby dimensions $`R_+`$ or $`R_-`$ on part of the path. The ratios, not the dimensions separately, are the manageable quantities.

**Lemma 8.7 (a uniform rounding bound).** For every $`n\ge1`$ one can choose $`l`$ so that
```math
|d\ln(R_+/R)-nc|\le d\ln 8,\qquad
 |d\ln(R_-/R)+nc|\le d\ln 8.
```

**Proof.** Suppose $`c\ge0`$ and set $`z=\exp(nc/d)`$. Transport gives $`1\le z\le Q`$. Choose
```math
B=Q/(1+z),\qquad l=\max(1,\lfloor B\rfloor).
```
Since $`Q/(1+Q)\le B\le Q/2`$ and $`Q\ge2`$, we have $`B/2\le l\le2B`$ and $`1\le l\le Q/2`$. For $`B\ge1`$ the lower bound follows from $`\lfloor B\rfloor\ge B/2`$, and for $`B<1`$ the upper bound follows from $`B\ge2/3`$. Thus
```math
\begin{aligned}
 \frac{1+z}{8}&\le\frac{Q-l}{l+1}=\frac{R_+}{R}
                       \le 2(1+z),\\
 \frac1{2(1+z)}&\le\frac{l}{Q-l+1}=\frac{R_-}{R}
                       \le\frac4{1+z}.
\end{aligned}
```
For instance, the first lower bound uses $`Q-l\ge Q/2`$ and $`l+1\le2l\le4B`$. The two ratios lie within factors of eight of $`z`$ and $`1/z`$ respectively. Take logarithms. If $`c<0`$, apply the construction to $`-c`$ and replace $`l`$ by $`Q-l`$. The binomial symmetry interchanges the two ratios.

**Endpoint check.** At $`c=d\ln q`$ one has $`z=Q`$ and $`l=1`$. The ratios are $`(Q-1)/2`$ and $`1/Q`$. The first is not exactly $`Q`$. Its logarithmic error stays bounded even at $`Q=2`$. A proof based only on asymptotics far from the boundary of the binomial distribution would miss this case.

## 8.6 Two ways to compute each summand

Write $`V_{v,\alpha}`$ for the entries of the grouped tensor power, using $`v`$ for the distinguished input and $`\alpha`$ for all other indices. Place the two ends of an $`R`$-wire permanently at $`x_0,x_1`$ and label them by degree-$`l`$ subsets $`A,B`$. The distinguished output $`u`$ moves with $`x_t`$. Define two arrays by
```math
\begin{aligned}
 (T_+)_{A,B,u,\alpha}&=\sum_v (D_vL_u)_{BA}\,V_{v,\alpha},\\
 (T_-)_{A,B,u,\alpha}&=\sum_v (L_uD_v)_{BA}\,V_{v,\alpha}.
\end{aligned}
```
Lemma 8.6 identifies their ordinary sum with the original tensor power times the $`R`$-wire. For a nonzero summand define its adjusted value
```math
M_\pm(t,s)=\Pi(T_\pm;x_0,x_1,x_t,Y_s)-d\ln R .
```
We subtract the same constant at every placement. Suppress a zero summand. The two arrays cannot both vanish. Lemma 8.2 gives
```math
nN(t,s)\le\max_\pm M_\pm(t,s)+W(S_{t,s})\ln2
```
where $`S_{t,s}`$ contains exactly the occupied positions including the fixed endpoints. Their number and geometry are independent of $`n`$. The cost $`d\ln R`$ can be enormous. We have subtracted it exactly before taking a limit.

**First computation.** Start from the old tensor power at $`x_t,Y_s`$ and use two wires of dimension $`R`$, one on either side of $`x_t`$. At $`x_t`$ we now have the indices $`A,B,v`$. A single map with the entries in the definition of $`T_\pm`$ produces $`u`$. It is integral. The cost of the two wires is $`(td+(1-t)d)\ln R`$. Hence
```math
M_\pm(t,s)\le nN(t,s).
```

**Second computation.** For $`T_+`$ put the old distinguished leg at $`x_1`$. Between $`x_0`$ and $`x_t`$ send a degree-$`l`$ index. Between $`x_t`$ and $`x_1`$ use a degree-$`(l+1)`$ index $`J`$. Use the two matrices in
```math
(D_v L_u)_{BA}=\sum_{|J|=l+1}(D_v)_{BJ}(L_u)_{JA}.
```
At $`x_t`$ the two wire labels produce $`u`$ with coefficient $`(L_u)_{JA}`$. At $`x_1`$ the old leg $`v`$ and the wire label $`J`$ produce $`B`$. The untouched left endpoint supplies $`A`$.

For $`T_-`$ put the old leg at $`x_0`$. Now use
```math
(L_u D_v)_{BA}=\sum_{|J|=l-1}(L_u)_{BJ}(D_v)_{JA}.
```
At $`x_0`$ the inputs $`v,J`$ produce $`A`$ with coefficient $`(D_v)_{JA}`$. This is the transposed use of the matrix of $`D_v`$. At $`x_t`$ the labels $`J,B`$ produce $`u`$. The right endpoint supplies $`B`$. Nothing is inverted.

**The two routes.** The entries in the middle two columns are wire dimensions. The last column gives the cost after subtracting $`d\ln R`$ and before using the rounding bound.
```math
\begin{array}{c|cc|c}
  & [x_0,x_t] & [x_t,x_1] & \text{adjustment}\\ \hline
 T_+ & R & R_+ & (1-t)d\ln(R_+/R)\\
 T_- & R_- & R & td\ln(R_-/R)
\end{array}
```
If a subsegment has length zero, its shared index is created at that site at cost zero. Each map can be tensored with the identity on any other legs present there. These observations cover the four corners themselves, including accidental collisions of other sites.

Putting $`B_0=d\ln8`$, Lemma 8.7 gives
```math
\begin{aligned}
 M_+(t,s)&\le nN(1,s)+(1-t)nc+B_0,\\
 M_-(t,s)&\le nN(0,s)-tnc+B_0 .
\end{aligned}
```
Unlike the first computation, these bounds start at an endpoint. Their different dependence on the position is the reason for constructing two routes.

## 8.7 The two inductions and their order

**Initial estimate.** At the joint midpoint use the second computation and the outer induction on the other legs. Since $`r_1+c/2=r_0-c/2`$, both adjusted values are at most $`n(D+C)/4+B_0`$. With $`B_1=W(S_{1/2,1/2})\ln2`$ we obtain
```math
nm\le n(D+C)/4+B_0+B_1 .
```
Divide by $`n`$ and let $`n`$ tend to infinity. This proves $`\mathcal A_2`$ for all arrays with the given number of moving legs. When only one leg moves the two configurations of the remaining legs agree. The outer induction in that case was just equality.

**Doubling step.** Suppose $`\mathcal A_k`$ holds uniformly at this number of moving legs. For each $`n`$ choose a summand attaining the larger adjusted value at the midpoint. Call its adjusted diagonal sum, cross sum and midpoint $`D',C',m'`$. The choice can change with $`n`$. The output leg $`u`$ still moves, each group of corresponding copies is one leg, and both added wire endpoints stay fixed. The inner induction therefore applies to the chosen summand. Subtraction of $`d\ln R`$ preserves the inequality since the weights sum to one.

The first computation bounds $`D'`$ by $`nD`$ and each cross entry by its old value times $`n`$. For the plus summand replace the bound at $`01`$ by $`n(N_{11}+c)+B_0`$. For the minus summand replace the bound at $`10`$ by $`n(N_{00}-c)+B_0`$. Section 8.3 shows that either replacement gives
```math
D'\le nD,\qquad 2C'\le n(C+D)+2B_0,\qquad nm\le m'+B_1 .
```
These inequalities hold for either sign of $`\Delta`$. When $`\Delta<0`$ the replacement can be weaker. An induction applying only to arrays with $`\Delta>0`$ could not be invoked on an arbitrary child.

**Keeping the error terms.** Define $`S_k=(k-1)D+C-2km`$. The induction hypothesis says $`S_k'\ge0`$. Using the last three inequalities yields
```math
\begin{aligned}
 0\le 2S_k'
 &\le 2(k-1)nD+n(C+D)+2B_0-4k(nm-B_1)\\
 &= n S_{2k}+2B_0+4k B_1 .
\end{aligned}
```
For this fixed $`k`$ the inequality holds for every $`n`$. Thus $`S_{2k}\ge0`$. This is the full doubling step. The factor $`4k B_1`$ explains the order of limits. First remove the error at each fixed step. Only then send $`k`$ through powers of two to infinity. We obtain $`2m\le D`$ and complete the outer induction. Bisection and continuity give joint convexity.

**Translation.** Restrict the value to a line of common translations. It is convex on the entire real line and bounded above by Lemma 8.4. Any two unequal values give a nonzero secant slope, hence arbitrarily large values along one of the two directions by the monotonicity of secant slopes. It is constant. This completes Theorem 8.1.

**Return to the translating wire.** In units of $`\ln q`$ the four values have $`D=2`$, $`C=20`$, $`c=1`$. The two replacements read $`11\mapsto2`$ and $`9\mapsto0`$. Only one applies per branch. The midpoint bound after the successive steps is $`1+9/k`$ for $`k=2,4,8,\ldots`$. Its limit is the common length one. We have derived translation invariance without assuming it as an axiom.

## 8.8 First-order losses over all primes

Now use the output of Section 2.12. There is a homogeneous geometric functional $`H`$ and, for each prime $`p`$, a fixed probability law on pairs $`(v,P_1)`$. For each observation use the same $`P_1`$ at every scale and define
```math
P_\lambda(T;\mathbf x)=\lambda P_1(T;\mathbf x/\lambda),\qquad
 L(\lambda)=H(T;\mathbf x)-P_\lambda(T;\mathbf x).
```
For nonzero integral $`T`$ the comparison gives $`L(\lambda)\ge0`$ on the support and $`\sum_p\mathbb E_p L(\lambda)\le\lambda h_\infty(T)`$. The input concerns expectations. The next conclusion controls the rate at individual observations almost surely.

**Theorem 8.8 (first-order loss).** For each such observation $`L`$ is concave and nondecreasing on the positive axis. The ratio $`L(\lambda)/\lambda`$ is nonincreasing. For every fixed nonzero integral placed tensor,
```math
D_T=\lim_{\lambda\downarrow0}L(\lambda)/\lambda,\qquad
 \sum_p\mathbb E_p D_T\le h_\infty(T).
```
The limit may initially be interpreted in $`[0,+\infty]`$. It is finite almost surely at each prime.

**Proof.** Let $`\lambda=a\lambda_1+(1-a)\lambda_2`$ with $`0<a<1`$ and both scales positive. The identity
```math
\frac{\mathbf x}{\lambda}
 =\frac{a\lambda_1}{\lambda}\frac{\mathbf x}{\lambda_1}
 +\frac{(1-a)\lambda_2}{\lambda}\frac{\mathbf x}{\lambda_2}
```
is a convex combination of entire configurations. Apply Theorem 8.1 and multiply by $`\lambda`$. This is the perspective construction of convex analysis. It makes $`P_\lambda`$ convex in scale, so $`L`$ is concave. A negative secant slope would force $`L`$ eventually below zero. For $`0<\epsilon<u<v`$, concavity gives
```math
L(u)\ge\frac{v-u}{v-\epsilon}L(\epsilon)
       +\frac{u-\epsilon}{v-\epsilon}L(v)
       \ge\frac{u-\epsilon}{v-\epsilon}L(v).
```
Send $`\epsilon`$ down to zero and divide by $`u`$. No continuity at zero has been assumed.

Along $`\lambda=1/j`$ the quotients increase to their supremum over all positive scales. Apply monotone convergence first on each probability space and then for counting measure on the primes. The bound on the expected sum gives the assertion. The common laws were essential in treating the quotients as a monotone sequence of functions on the same spaces.

**A qualification about zero.** A nonnegative concave function can be identically one. Its quotient by $`\lambda`$ goes to infinity at zero. The finite height bound is what makes the slope finite almost surely here. On those observations we have $`0\le L(\lambda)\le\lambda D_T`$, so $`P_\lambda(T;\mathbf x)\to H(T;\mathbf x)`$.

**Corollary 8.9 (one observation for all placements).** At each fixed prime, almost every scale-one observation has $`P_\lambda\to H`$ on every nonzero array over $`\overline{\mathbb Q}`$ at every real placement.

**Proof.** First use countability of algebraic integers, finite shapes and rational coordinates. Intersect the full-measure events of finite slope for this countable family. For each array the estimate of Lemma 8.3 has the same Lipschitz constant for all scales, since the dilation of space cancels the external multiplier. Approximating a real placement by rational ones bounds the difference to $`H`$ by two transport errors plus a quantity tending to zero. Let the transport errors tend to zero. For a nonintegral array choose a positive integer $`a`$ clearing its denominators. Then $`P_\lambda(aT)=P_\lambda(T)+\lambda\ln|a|_v`$ and $`H(aT)=H(T)`$. This proves the claim.

The conclusion extends convergence to every placement. The proof did not establish simultaneous finite slopes at all real placements. Dividing a fixed transport error by $`\lambda`$ would destroy the uniform estimate used above.

## 8.9 How much rank is lost modulo a prime?

Take a nonzero integer matrix $`A`$ of rational rank $`r`$ on a unit segment. Let $`d_1,\ldots,d_r`$ be its positive Smith factors, $`g`$ their product, and $`r_p`$ its rank modulo $`p`$. Section 2.13 gives a deterministic slope
```math
D_{A,p}=\frac{\ln p}{r}\sum_i v_p(d_i).
```
For $`j\ge1`$ let $`b_{p,j}`$ count the factors divisible by $`p^j`$. Then
```math
\frac{rD_{A,p}}{\ln p}=\sum_{j\ge1}b_{p,j},\qquad
 b_{p,1}=r-r_p .
```
The first identity counts each factor once for each layer of divisibility. The second holds because the integral changes of basis remain invertible modulo $`p`$. Thus
```math
\sum_p (r-r_p)\ln p\le\ln g
 \le r\ln(\|A\|_F/\sqrt r)\le r h_\infty(A).
```
Here the stronger middle bound uses the product of singular values from Section 2.6. Every nonzero maximal minor has magnitude at least $`g`$, the Euclidean norm of the maximal minors equals the product of the $`r`$ positive singular values, and their geometric mean is at most their root mean square. Theorem 8.8 alone gives the weaker rightmost budget without needing Smith reduction on arbitrary tensors.

**A diagnostic pair.** Compare $`\operatorname{diag}(1,6)`$ and $`\operatorname{diag}(1,12)`$. The rational ranks agree. The ranks after reduction agree at every prime. The sums of the first-order losses differ by $`\ln2/2`$ because the second matrix has one extra layer at two. The first inequality above is an equality precisely when every Smith factor is squarefree. Distinct factors may share a prime.

**A link to Chapter 3.** For a full-rank square block $`B`$ the maximal minor is its determinant. At $`p`$, $`rD_{B,p}/\ln p=v_p(\det B)`$ measures exactly the pole order of the reciprocal coordinate of Lemma 3.1 over $`\mathbb Z_{(p)}`$. Here is a local example. Use the differential $`(0\mid B)`$ on $`r+2`$ inputs with $`B=\operatorname{diag}(1,p^a)`$ and $`r=2`$, $`a\ge1`$. The special kernel has dimension three for every $`a`$, while the pole order is $`a`$. The dimension jump sees the first layer. The slope sees all layers. This calculation explains what a determinant comparison must control. It does not prove the global divisibility input of Section 3.3.

## 8.10 A valuation on a parameter is not yet a tensor value

We would like to vary a coefficient by an amount with prescribed additive valuation $`t`$. Even the algebraic closure at a finite place supplies only a countable subgroup of the real line. Introduce formal parameters $`U_1,\ldots,U_b`$ instead. For a multi-index $`e`$ use $`U^e=\prod_j U_j^{e_j}`$.

**Definition 8.10 (weighted Gauss valuation).** Over a valued field $`(K,\nu)`$ put
```math
\nu_t\left(\sum_e a_e U^e\right)
 =\min_{e:a_e\ne0}\big(\nu(a_e)+t\cdot e\big),\qquad t\in\mathbb R^b.
```
Use $`+\infty`$ for zero. Extend to fractions by subtracting the denominator valuation.

**Why this works.** The inequality for a sum follows coefficient by coefficient. For nonzero polynomials $`f,g`$ let $`e_0,h_0`$ be the lexicographically first minimizing exponents in the two factors. In the coefficient of $`U^{e_0+h_0}`$ there is exactly one minimizing pair. Any other minimizing pair with that sum would have a larger exponent in one factor and a smaller one in the other, contradicting the first choice. The unique term of strictly least valuation cannot cancel. Every term at every exponent has weighted valuation at least $`\nu_t(f)+\nu_t(g)`$. Equality follows. Multiplicativity makes the fraction formula independent of presentation by cross multiplication.

**The first trap.** With the trivial valuation, give $`U`$ weight zero and set
```math
T(U)=\begin{pmatrix}1&0\\0&U\end{pmatrix}
```
on a unit segment. Each coefficient matrix has rank one and value zero. In the extended field the direct-sum law forces the value of $`T`$ to be $`\ln2`$. Taking the largest value of a single coefficient has failed already for a diagonal matrix. Tensor powers will recover the missing multiplicity.

**Theorem 8.11 (coefficient extraction).** Work over $`K=\overline{\mathbb Q}`$. Let $`\Pi`$ be a local tensor functional at a finite place of positive scale, or the $`H`$ of Section 8.8. For any real weights $`t`$ there is an extension $`\Pi_t`$ with valuation $`\nu_t`$ agreeing on constant arrays. For a nonzero polynomial tensor of total degree at most $`D`$ on sites $`S`$ put
```math
\begin{aligned}
 A_{n,e}&=[U^e]T(U)^{\otimes n},\qquad
 E_n=\{e:A_{n,e}\ne0\},\\
 M_n&=\#E_n,\qquad
 f_n(t)=\frac1n\max_{e\in E_n}\big(\Pi(A_{n,e})-t\cdot e\big).
\end{aligned}
```
For every integer $`n\ge1`$,
```math
\left|\Pi_t(T)-f_n(t)\right|
 \le \frac{W(S)}n\ln M_n
 \le \frac{W(S)}n\ln\binom{nD+b}{b}.
```
Consequently $`\Pi_t(T)=\lim_n f_n(t)`$. This requirement determines the extension uniquely among those satisfying the coefficient formula. Its value on a nonzero polynomial tensor is jointly convex in positions and weights.

The same variables occur in all copies. For example the coefficient of $`U`$ in $`(A+UB)^{\otimes2}`$ is $`A\otimes B+B\otimes A`$. Treating the two copies as functions of separate variables would remove the sum responsible for the effect. The proof below keeps only exponents actually present in each power. This gives the first, sometimes sharper, error bound.

## 8.11 Generic evaluation by a single sequence

Begin at a finite place with $`t=0`$. Let $`\mathcal O`$ be the valuation ring, $`\mathfrak m`$ its maximal ideal and $`\kappa=\mathcal O/\mathfrak m`$. The residue field is infinite. Indeed every monic residue polynomial lifts to a monic integral polynomial. Its roots in the algebraically closed field have nonnegative valuation, since at a root of negative valuation the leading term would have uniquely least valuation. Reduction therefore splits the residue polynomial. No finite field is algebraically closed.

**Lemma 8.12.** There is a sequence $`u_j\in\mathcal O^b`$ such that every fixed nonzero polynomial $`f`$ over $`K`$ satisfies $`\nu(f(u_j))=\nu_0(f)`$ eventually. The residues of every infinite subsequence are Zariski dense in $`\kappa^b`$.

**Proof.** Enumerate the nonzero polynomials over the countable field $`K`$. Divide each by a coefficient of smallest valuation, obtaining an integral polynomial with nonzero reduction. At stage $`j`$ choose residues avoiding the zeros of the product of the first $`j`$ reductions and lift them to $`\mathcal O^b`$. The product is nonzero, and a nonzero polynomial cannot vanish everywhere on an infinite field. To verify the last fact, regard it as a univariate polynomial with polynomial coefficients, specialize the other variables where a nonzero coefficient stays nonzero by induction, and avoid the finitely many roots.

For each polynomial the normalized evaluation is eventually a unit. Every nonzero residue polynomial lifts to one of the polynomials in our list with minimum coefficient valuation zero. Its zero set therefore contains only finitely many chosen terms. No infinite subsequence can lie in a proper algebraic subset.

For a nonzero array $`T`$, discard the initial terms at which a chosen nonzero entry vanishes. Lemma 8.4 and eventual constancy of the entry valuations bound $`\Pi(T(u_j))`$ in a compact real interval. Fix any convergent subsequence and call its limit $`B`$. The subsequence may at this point depend on the tensor and its placement. We will prove that every cluster value is the same. This avoids having to enumerate real placements.

## 8.12 Interpolation without paying for small denominators

Fix $`n`$. The ordinary sum bound on
```math
T(u_j)^{\otimes n}=\sum_{e\in E_n} u_j^e A_{n,e}
```
gives $`nB\le n f_n(0)+W(S)\ln M_n`$, since all monomial scalars are integral. The converse is subtler. A field interpolation formula can contain arbitrarily expensive inverse denominators. We need an integral interpolation formula.

**Lemma 8.13 (choosing the evaluation matrix).** From any tail of the convergent subsequence we can take $`M_n`$ tuples $`w_1,\ldots,w_{M_n}`$ such that $`V=(w_i^e)_{1\le i\le M_n,\ e\in E_n}`$, with rows indexed by the chosen tuples and columns by $`E_n`$, has unit determinant.

**Proof.** Over the residue field consider the space spanned by the distinct monomials $`U^e`$ for $`e\in E_n`$. It has dimension $`M_n`$. If evaluations at the available residues did not span its dual, a nonzero polynomial in that space would vanish at every one of them. This contradicts Lemma 8.12. Choose a basis of evaluations. The determinant is nonzero after reduction, hence is a unit in $`\mathcal O`$. The adjugate formula makes the inverse integral.

**Small example.** For the monomials $`1,U`$, evaluation at $`0,p`$ gives determinant $`p`$ at the $`p`$-adic place. Recovering the linear coefficient would require division by $`p`$. The residues coincide. Evaluation at $`0,1`$ has determinant one. For a larger set of monomials even distinct residues need not suffice, which is why we used independence of the evaluation functionals.

Take $`\epsilon>0`$ and choose the tail so that every available tensor value is at most $`B+\epsilon`$. Apply the inverse matrix to the evaluated tensor powers, entry by entry. Each coefficient has an expression
```math
A_{n,e}=\sum_i (V^{-1})_{ei}\,T(w_i)^{\otimes n}.
```
The coefficients are integral. Lemma 8.2 gives
```math
n f_n(0)\le n(B+\epsilon)+W(S)\ln M_n.
```
Let $`\epsilon`$ decrease to zero. Together the bounds prove the estimate in Theorem 8.11 at $`t=0`$ for every cluster value $`B`$.

**Why the whole sequence converges.** Every exponent has total degree at most $`nD`$. Counting weak compositions after adding a slack variable gives $`M_n\le\binom{nD+b}{b}`$. For fixed $`b,D`$, the logarithm of this bound divided by $`n`$ tends to zero. Two cluster values are at distance at most $`2W(S)\ln M_n/n`$ for every $`n`$, hence equal. A bounded sequence with only one cluster value converges. For $`b=0`$ or $`D=0`$ there is only one coefficient and the error is zero.

**Building the functional.** For a polynomial array define the extended value by the limit on the original sequence. Assign $`-\infty`$ to the zero array. For an array $`T/g`$ use a nonzero common polynomial denominator. The evaluated values are eventually defined and equal to $`\Pi(T(u_j))+\nu(g(u_j))`$, so the limit exists, agrees with this fraction rule and is independent of presentation. For any one product or direct sum the corresponding finite identities hold on a common tail and pass to the limit. A map integral for $`\nu_0`$ is integral at all sufficiently late evaluations by Lemma 8.12 applied to finitely many numerators and denominators. Monotonicity therefore passes as well. Constants never changed.

This argument used countability only to choose the sequence of generic evaluations. The limit for each individual object was forced by the estimates. The result is a single functional on every placement.

## 8.13 Real weights and geometric limits

**Step one.** Suppose $`t_j=\nu(a_j)`$ with $`a_j\ne0`$. Substitute $`U_j\mapsto a_j U_j`$ and use weight zero. Each coefficient of multi-degree $`e`$ is multiplied by $`a^e`$, so its value changes by $`-t\cdot e`$. The support $`E_n`$ is unchanged. This proves Theorem 8.11 for weights in the value group.

**Step two.** At scale $`\lambda>0`$ over a finite prime $`p`$, the value group contains $`\lambda\ln(p)\mathbb Q`$ by taking integral powers and roots of $`p`$. It is dense. For a local functional keep the functional fixed and approximate $`t`$ by available weights $`t^{(j)}`$. For $`H`$, first fix a prime and one observation supplied by Corollary 8.9. Let $`\Pi_j=P_{1/j}`$ at that observation and approximate $`t`$ by weights available at scale $`1/j`$. The observation is common to every array. The base valuations converge on every nonzero scalar to the trivial valuation.

In either case the approximating functionals $`\Pi_j`$ converge pointwise on constant tensors to $`\Pi`$. Write $`B_j`$ for the extended value on a fixed polynomial $`T`$ using weights $`t^{(j)}`$. For each fixed $`n`$ there are only finitely many nonzero coefficients of this power, so the corresponding maxima converge. Hence
```math
\limsup_{j\to\infty}|B_j-f_n(t)|
 \le W(S)\ln M_n/n.
```
First make the right side small by choosing $`n`$. Then take two sufficiently late indices $`j,j'`$ and compare both values with the same $`f_n(t)`$. This proves the Cauchy property. The limit satisfies the claimed bound. For a scalar polynomial the minimum of finitely many convergent weighted valuations converges, so clearing denominators gives convergence on arrays of fractions.

**Step three, the boundary of integrality.** An entry with limiting valuation zero could have negative valuation throughout the approximating sequence. Directly asserting that integral maps remain integral would be invalid. Let $`A`$ be a nonzero local linear map integral in the limit and let $`a_j`$ be an entry of smallest approximating Gauss valuation. The matrix $`A/a_j`$ is integral in approximation $`j`$. Thus, writing $`\widehat\Pi_j`$ for its extended functional,
```math
\widehat\Pi_j(AT)\le\widehat\Pi_j(T)-\nu_{t^{(j)}}^{(j)}(a_j).
```
The minimum valuation converges to a nonnegative number because there are finitely many entries. Taking limits proves monotonicity. A zero output already satisfies the assertion. The product, scalar and sum rules pass by continuity as before.

**Consequences.** The coefficient formula determines all polynomial values and therefore all fraction values. Enlarging the finite variable set introduces only zero coordinates in the new exponent slots, so the extensions agree on overlaps. Each $`f_n`$ is a finite maximum of jointly convex functions of positions and weights by Theorem 8.1 and the linear weight term. Pass to the pointwise limit to obtain joint convexity for polynomial arrays. This argument does not give convexity in the weights for arbitrary fractions. For example the scalar $`1/(1+U)`$ has value $`\min(0,t)`$ at trivial base valuation. For fixed weights and positions, the coefficient formula is a pointwise limit of measurable functions of $`\Pi`$ in the evaluation topology. Denominator clearing gives measurability for fractions too. This completes Theorem 8.11.

## 8.14 Which coefficients carry the value?

For the diagonal array of Section 8.10 let $`F(t)=\Pi_t(T)`$. The direct-sum rule forces $`F(t)=\ln(1+e^{-t})`$. A basis vector of the tensor power is a binary word of length $`n`$. The corresponding diagonal entry is $`U^k`$ where $`k`$ is its number of ones. Thus $`A_{n,k}`$ is a diagonal projection with exactly $`\binom nk`$ ones. Its value on the unit segment is $`\ln\binom nk`$ by removing zero rows and columns with integral maps. This gives the explicit approximation
```math
f_n(t)=\max_{0\le k\le n}\frac{\ln\binom nk-kt}{n}.
```
The binomial theorem gives a second proof of the error bound in this case. Bound the sum $`(1+e^{-t})^n`$ between its largest term and $`n+1`$ times that term. At $`t=0`$, $`f_1=0`$, $`f_4=\ln(6)/4`$ and $`f_{16}=\ln(12870)/16`$. Their common target is $`\ln2`$.

![Coefficient maxima for one, four and sixteen copies compared with the exact value](Coefficient-envelopes.svg)

**Figure 8.1.** Each straight segment corresponds to one winning exponent. At one copy the approximation misses all the value at the origin. At sixteen copies the maximizing coefficient there has rank 12,870. The limit retains contributions from many binary words with the same exponent.

**Finding the winning exponent.** The ratio of two successive terms of the binomial sum is $`(n-k)e^{-t}/(k+1)`$. Put $`p=1/(1+e^t)`$. The ratio is at least one exactly when $`k+1\le(n+1)p`$. Thus $`\lfloor(n+1)p\rfloor`$ is a maximizing index, with the preceding index also maximizing when $`(n+1)p`$ is an integer. In particular $`k/n\to p=-F'(t)`$. For example at $`t=\ln 3`$ and $`n=7`$ there are two maximizers, one and two. Their normalized indices lie on opposite sides of $`1/4`$.

**Proposition 8.14 (recovering the slope).** Fix the placement of any nonzero polynomial tensor in Theorem 8.11. Let $`F(t)=\Pi_t(T)`$ and choose any maximizing $`e_n`$ in the formula for $`f_n(t)`$. At every point of differentiability of $`F`$,
```math
e_n/n\longrightarrow-\nabla F(t).
```
At a point of nondifferentiability every cluster point of $`-e_n/n`$ is a subgradient of $`F`$ at $`t`$. A subgradient $`v`$ means $`F(s)\ge F(t)+v\cdot(s-t)`$ for every $`s`$.

**Proof.** The vectors $`v_n=-e_n/n`$ lie in the compact set $`\{v:v_i\le0,\ \sum_i |v_i|\le D\}`$. For each $`s`$ the affine branch realizing the maximum at $`t`$ gives
```math
f_n(s)\ge f_n(t)+v_n\cdot(s-t).
```
Along a convergent subsequence the limit inequality holds for every $`s`$. For differentiable $`F`$, substitute $`s=t\pm hu`$, divide by $`h>0`$ and send $`h`$ to zero to see that the subgradient paired with every $`u`$ equals the directional derivative. Thus the only cluster point is the gradient.

**Quantitative version.** Put $`\epsilon_n=W(S)\ln M_n/n`$. If $`\nabla F`$ is Lipschitz with constant $`L>0`$ in a ball of radius $`r`$ about $`t`$, then for every $`0<h<r`$ and unit vector $`u`$,
```math
|(v_n-\nabla F(t))\cdot u|
 \le Lh/2+2\epsilon_n/h .
```
Indeed integrate the derivative along the two segments from $`t`$ to $`t\pm hu`$ to bound the Taylor error by $`Lh^2/2`$. Use the affine branch inequality at both endpoints and the uniform error at both arguments. With $`h=2\sqrt{\epsilon_n/L}`$ inside the ball the norm error is at most $`2\sqrt{L\epsilon_n}`$. For $`\epsilon_n=0`$ take $`h`$ down to zero. This estimate requires no probabilistic model of the coefficients.

**Where recovery stops.** For the scalar $`1+U`$ with trivial base valuation, $`F(t)=\max(0,-t)`$. The binomial coefficients are nonzero scalars of value zero. At $`t=0`$ every index wins. Choosing alternately the first and last indices gives no limiting frequency, and the full interval $`[-1,0]`$ occurs as possible subsequential slopes. A future argument demanding one coefficient for several competing valuations needs more than differentiability in a single direction.

## 8.15 Proof workshop

**Problem 1. A missing quantifier.** An attempted proof fixes one tensor and inducts on $`k`$ in Section 8.7 only for that tensor. Identify the first invalid use. Would an induction at fixed dimension $`q`$ fix the problem?

**Problem 2. What if the error grows?** Replace the two fixed constants $`B_0,B_1`$ in the doubling step by nonnegative sequences depending on the parent array and on $`n`$. Find a sufficient joint condition for every fixed $`k`$. Construct numerical data showing that a linear error may prevent the conclusion even if the initial bound holds.

**Problem 3. Rank drops and multiplicity.** Let $`A=\operatorname{diag}(2,6,36)`$. Determine $`r_p`$, every nonzero $`b_{p,j}`$, the first-order losses and the difference between the total weighted rank drop and the logarithm of the determinant.

**Problem 4. Sparse coefficients.** In the diagonal example replace $`U`$ by $`U^{100}`$. Give the two bounds of Theorem 8.11 for $`b=1`$ and $`W=1`$. Recover the limiting normalized exponent at weight $`t=0`$ in the variable $`U`$.

**Problem 5. The effect of collisions.** Give the two sites of $`\operatorname{diag}(1,U)`$ distance $`w>0`$ and keep the same weight $`t`$. Compute the limit as $`w\downarrow0`$. Determine the maximizing proportion at $`t=0`$ both before and after collision.

**Solutions to the five problems**

**1.** The better estimate at the midpoint is used on a summand of a tensor power. Its entries involve the exterior operators and it has two added stationary legs. Even the moving dimension changes from $`q`$ to $`q^n`$. Only the number of moving legs is preserved. Both the outer and inner assertions must allow all dimensions and all stationary legs.

**2.** It suffices that $`(2B_0(n)+4k B_1(n))/n`$ have lower limit zero at every fixed $`k`$. Take the subsequence on which this ratio tends to zero. For a failure with linear errors allow data $`(D,C,m)=(0,4,1)`$ and the zero triple. The initial bound holds with equality on both. For every $`n`$ choose the zero triple as child, $`B_0=0`$ and $`B_1=n`$. The three inequalities of Section 8.7 hold, but $`2m>D`$ for the parent. This is a counterexample to a proposed inference from numerical inequalities, with no claim that the data arise from tensors.

**3.** The three entries are already Smith factors. At two the valuation list is $`(1,1,2)`$, the successive counts are $`3,1`$ and the rank is zero. At three the list is $`(0,1,2)`$, the counts are $`2,1`$ and the rank is one. Elsewhere the rank is three. The slopes are $`4\ln2/3`$ and $`\ln3`$. The determinant has magnitude $`432=2^4 3^3`$. Its logarithm exceeds $`3\ln2+2\ln3`$ by $`\ln6`$.

**4.** The exponent support is $`\{0,100,\ldots,100n\}`$. Its size gives $`\ln(n+1)/n`$, whereas the total degree gives $`\ln(100n+1)/n`$. Since $`F(t)=\ln(1+e^{-100t})`$, the normalized exponent tends to $`50`$. The proportion of ones still tends to $`1/2`$. The two numbers measure different quantities.

**5.** The value is $`w\ln(1+e^{-t/w})`$, between $`\max(0,-t)`$ and $`\max(0,-t)+w\ln2`$. Its limit is the maximum rule for a single occupied site. For $`w>0`$ and $`t=0`$ the normalized maximizing indices tend to $`1/2`$. At collision each nonzero coefficient tensor is a single vector with entries zero and one. Its value is zero, so any proportion in $`[0,1]`$ is possible along a suitable sequence.

## 8.16 Lean laboratory on signs and midpoint bounds

**Exterior operators.** In [Motion.lean](../../lean/Motion.lean) a state is a Boolean occupancy function on natural indices. The sign is computed recursively on the finite prefix below an index. `put` changes a single bit. The operators act before a test function $`F`$ evaluates the resulting basis vector. Thus `insert i (erase j F)` represents $`F`$ applied after $`D_jL_i`$, in that order.

```lean

-- Operators act on a basis ket before applying the test function.
-- Thus "insert i (erase j F)" reads F after D_j L_i.
def insert (i : Nat) (F : State → Int) (s : State) : Int :=
  if s i then 0 else sign s i * F (put s i true)

def erase (i : Nat) (F : State → Int) (s : State) : Int :=
  if s i then sign s i * F (put s i false) else 0
```

The [off-diagonal proof](../../lean/Motion.lean#L88-L100) uses the commutation of updates at distinct indices. Of the two signs read after the first change, one flips and the other is unchanged. The diagonal proof restores the original bit and squares its sign. These combine as follows.

```lean
theorem exteriorIdentity (i j : Nat) (F : State → Int) (s : State) :
    insert i (erase j F) s + erase j (insert i F) s =
      if i = j then F s else 0 := by
  by_cases h : i = j
  · subst j
    exact (diagonal i F s).trans (if_pos rfl).symm
  · exact (offDiagonal i j F s h).trans (if_neg h).symm
```

Take $`F`$ to be the indicator of any target subset. The equality then checks one arbitrary matrix entry over the integers. Restrict the starting state to a subset of the chosen finite basis. The transfer to an arbitrary ground field is by the integer coefficient identity. The Lean file does not build the exterior algebra as a quotient of the tensor algebra.

**The midpoint induction.** The second development works with integers. The record `Data` contains $`D,C,m`$. A predicate `valid` describes an arbitrary family of these triples. `Splits` asks for one winning child at every power, with a fixed parent-dependent bound $`K`$ replacing both $`2B_0`$ and $`B_1`$. No sign condition on $`C-D`$ is imposed.

```lean

-- One winning branch of the two-term decomposition suffices.
-- The error K can depend on the parent but must be uniform in n.
def Splits (valid : Data → Prop) : Prop :=
  ∀ x, valid x → ∃ K : Int, ∀ n : Int, 1 ≤ n →
    ∃ y, valid y ∧ y.d ≤ n*x.d ∧
      2*y.c ≤ n*(x.c+x.d)+K ∧ n*x.m ≤ y.m+K
```

Study the [comparison of scores](../../lean/Motion.lean#L127-L140). Its difference of the two sides is a sum of three nonnegative terms, one per child inequality. The next step removes the error by testing a sufficiently large integer $`n`$.

```lean
theorem halve (valid : Data → Prop) (step : Splits valid)
    (k : Int) (hk : 2 ≤ k)
    (bound : ∀ x, valid x → 0 ≤ score x k) :
    ∀ x, valid x → 0 ≤ score x (2*k) := by
  intro x hx
  obtain ⟨K, choose⟩ := step x hx
  apply removeError _ ((4*k+1)*K)
  intro n hn
  obtain ⟨y,hy,hd,hc,hm⟩ := choose n hn
  have h := compareScores x y k n K hk hd hc hm
  have b := bound y hy
  omega
```

The [last two theorems](../../lean/Motion.lean#L168-L195) obtain arbitrarily large valid coefficients and deduce $`2m\le D`$. The Lean proof uses discreteness in its final contradiction. It is an exact theorem about integer triples. The proof over real numbers uses the limiting argument in Section 8.7. The existence of the child arrays, the continuous comparison laws and the coefficient-extraction theorem are established or assumed in the written argument as indicated there.

## 8.17 Formalizing the winning exponent

Can we check the graph's maximizing indices without building a real logarithm library? Set $`t=\ln(a/b)`$ with $`a,b`$ positive integers. Exponentiating the quantity maximized in Section 8.14 before dividing by $`n`$ and multiplying by $`a^n`$ gives the integer sequence
```math
w_i=\binom ni a^{n-i}b^i,\qquad 0\le i\le n.
```
Both changes preserve the ordering. Pascal's recurrence counts words by their last bit. In `ways n i`, the first argument is the word length and the second is the number of ones.

```lean
def ways : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, i+1 => ways n i + ways n (i+1)
```

The [edge identity](../../lean/Motion.lean#L221-L237) reads
```math
(i+1)\binom n{i+1}+i\binom ni=n\binom ni .
```
To see it, mark one bit in a word with $`i`$ ones. A marked one contributes to the second term. For a marked zero, turn it into a marked one to obtain a word with $`i+1`$ ones. This bijection gives the first term. The Lean proof obtains the identity by induction on the word length. Its additive form holds even for $`i>n`$, avoiding truncated subtraction.

For $`i<n`$ the [ratio calculation](../../lean/Motion.lean#L241-L271) gives $`(i+1)a\,w_{i+1}=(n-i)b\,w_i`$. Cancel positive factors to compare neighboring terms. The [mode theorem](../../lean/Motion.lean#L273-L318) then proves for every $`k\le n`$ that
```math
(\forall i\le n,\ w_i\le w_k)
 \quad\Longleftrightarrow\quad
 k(a+b)\le(n+1)b\le(k+1)(a+b).
```
Necessity uses only the available neighbors, with a separate argument at each endpoint. For sufficiency, chain the adjacent comparisons from an arbitrary $`i`$ toward $`k`$. The weak inequalities preserve ties. Here is the exact instance from Section 8.14.

```lean
theorem tieAtSeven (k : Nat) (hk : k ≤ 7) :
    (∀ i ≤ 7, weight 7 3 1 i ≤ weight 7 3 1 k) ↔
      k = 1 ∨ k = 2 := by
  rw [binomialMode 7 3 1 k (by decide) (by decide) hk]
  omega
```

The two winning values are $`7\cdot3^6=21\cdot3^5=5103`$. A program returning only the first maximum would conceal the equality. The equivalence in `tieAtSeven` certifies the entire set of maximizers.

## 8.18 Source guide

The principal source is the December 14 simultaneous comparison manuscript in the [pinned OpenAI mathematics repository](https://github.com/openai/math/tree/0364b3e06d1c3b91010358658966a9ae79491f15). Compare [the functional axioms and scale law](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L128-L242), [simultaneous motion and the exterior decomposition](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L819-L995), [first-order loss](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L996-L1044) and [Gauss extension and interpolation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L1045-L1221). These are source line numbers in the TeX file. The source credits earlier work on the exterior argument in the opening of its convexity section.

The uniform rounding estimate, explicit error accounting, countable sequence proof, support-size bound and slope calculations are developed here for exposition. No priority claim is intended. The [next height inequality](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L1222-L1423) asks how to use one coefficient across several deformations. Theorem 8.11 allows the maximizing exponent to depend on the measurement. It leaves that simultaneous selection problem open within this textbook.
