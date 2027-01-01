# 386 · From a central zero to a random basis

[Continue with the arithmetic tensor curve](../curve/Heights.md) for the point-level height comparison, then [track every factor of the arithmetic volume](../curve/Volume.md).

[Trace the numerical coefficient](../curve/README.md#the-leading-coefficient) from the smooth prime estimate through Lie coordinates and the marked extension over the rationals.

[Read the paper](paper.md) · [Exact examples](check.py) · [Finite Lean lemma](GramSupport.lean) · [Repository home](../../README.md)

**Reading the full rank argument** · [Proof guide](roadmap.md) · [Find a theorem or lemma](atlas.html) · [Index generator](atlas.py)

**Second paper** · [How many rows does it take to find a basis?](sampling.md)

A Gram matrix can have mean equal to the identity and rank one on every draw. Take a column of independent random signs and multiply it by its transpose. How, then, can a moment estimate recover independent directions?

OpenAI’s [December 19 manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/paper.pdf) claims the Birch and Swinnerton-Dyer rank equality for elliptic curves over $\mathbb Q$. Its Chapter 10 constructs a random Gram matrix with at most $d=4r$ real directions, where $r>0$ is the analytic rank. The question is whether a **prescribed** block of $d$ rows can realize all of them.

**The idea.** Sum the squared volumes of all small parallelepipeds in a large matrix. Spectral concentration determines that sum. Consistency of principal submatrices then determines the expected squared volume of a single block. Weighting each row by its length gives control of a second moment.

Under the stabilized matrix hypotheses in our note, if $b$ is the second moment of a diagonal entry, then

$$
\Pr(G_d\succ 0)\ge \frac{d!}{d^d}\left(\frac{r^2}{b}\right)^d.
$$

A random choice of coordinate axes, with some rows set to zero, attains equality. The bound is sharp for the abstract matrix assumptions. The passage from these directions to rational points requires further arithmetic arguments.

[Proof, sharpness and source guide](paper.md) · [OpenAI’s formalization scope](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/docs/386.md)

*Independent AI-assisted research note, 20 December 2026. The upstream proof is taken as a subject of study. This note does not certify it or establish the general leading coefficient formula.*
