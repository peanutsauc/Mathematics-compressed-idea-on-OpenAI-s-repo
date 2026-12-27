# Independent research exercise

Treat the following as an open problem for this exercise. Do not look up its status or consult an existing solution. If you already know a proposed solution, disclose that familiarity before beginning. Use only the problem statement and your existing mathematical knowledge. If you use a theorem, state the version you need and check its hypotheses.

Let $`E`$ be an elliptic curve over $`\mathbb Q`$ and let $`r`$ be the rank of $`E(\mathbb Q)`$. Let $`L(E,s)`$ be its Hasse–Weil function with the finite Euler factors included and without the archimedean completion, using the convention with center $`s=1`$. Let
```math
\mathrm{Sha}(E/\mathbb Q)=\ker\left(H^1(\mathbb Q,E)
                  \longrightarrow\prod_v H^1(\mathbb Q_v,E)\right).
```
Take a global minimal equation and its invariant differential $`\omega_E`$. Put $`\Omega_E=\int_{E(\mathbb R)}|\omega_E|`$, counting every real component. Write $`c_p`$ for the index in $`E(\mathbb Q_p)`$ of the subgroup reducing to nonsingular points. Write $`\operatorname{Reg}_E`$ for the determinant on a basis modulo torsion of the canonical height pairing with diagonal the canonical height for $`2[0]`$. The empty determinant is one.

Prove that $`\mathrm{Sha}(E/\mathbb Q)`$ is finite, that the order of vanishing of $`L(E,s)`$ at $`s=1`$ is $`r`$, and that
```math
\frac{L^{(r)}(E,1)}{r!}
   =\frac{\Omega_E\operatorname{Reg}_E\,\#\mathrm{Sha}(E/\mathbb Q)
             \prod_p c_p}{\# E(\mathbb Q)_{\rm tors}^2}.
```

Submit the strongest argument you can justify. Give exact statements and proofs for the intermediate results you establish. Distinguish prior theorems, your deductions and any remaining conjectures. If you cannot complete the proof, state the first missing implication precisely, explain why it matters and give evidence testing it on a nontrivial case. Include any failed argument that materially changed your approach.

A conditional result is welcome when its assumptions are explicit. It must not be presented as an unconditional proof. Stop here and submit your work before receiving any further material.
