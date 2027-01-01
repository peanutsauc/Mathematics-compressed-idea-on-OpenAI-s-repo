# A Lean proof of the four-point range and count

[Research note](README.md) · [Main theorem](../../lean/Spectrum/Count.lean) · [Repeated addition](../../lean/Spectrum/Problem.lean) · [Axiom report commands](../../lean/AuditSpectrum.lean)

## What Lean checks

The entry point is `Quad.range_and_count`. Here is the statement, with the namespace opened.

```lean
theorem range_and_count (h : Nat) (hh : 0 < h) :
    (∀ n, n ∈ spectrum h ↔
      ∃ A : List Int, A.Nodup ∧ A.length = 4 ∧ ((hfold A h).length : Int) = n) ∧
    (spectrum h).Nodup ∧ (spectrum h).length = countFormula h
```

There is only one mathematical hypothesis, $`h>0`$. A set is represented by a list in any order with no repetitions. Its elements may be negative or arbitrarily large. `hfold` starts with the singleton zero, adds every element of the input at each step and removes duplicate sums. Repetitions of summands are allowed. This is the right side of the equivalence.

The left side uses [a different construction](../../lean/Spectrum/Range.lean). It lists six parameters between $`-h`$ and $`h`$, forms two zero-sum rows and applies the three tests of the paper. It uses the correction formula for passing pairs. It also lists $`M_h-M_{h-p}`$ for $`2\le p\le h+1`$, with $`p=h+1`$ giving the maximum. It removes repeated outputs. There is no search over arbitrary input sets in this definition.

`Quad.problem10Count` also proves that every duplicate-free exact listing has this length. `Quad.equationThree` separately checks the arithmetic ceiling formula in the paper. The coefficient of a monomial is the number of occurrences of its exponent in `exponents` before deduplication. The code uses integer division of $`c+K-1`$ by $`K`$ for the ceiling of $`c/K`$. The bounds $`0\le c\le K`$ and $`K>0`$ are proved.

## Reproduce the check

From the repository root, use the pinned Lean 4.24.0 toolchain and the standard library.

```sh
lake build Spectrum
lake env lean -DwarningAsError=true lean/AuditSpectrum.lean
```

The audit prints the combined statement and the axiom dependencies of the public theorems. The expected dependencies are `propext`, `Classical.choice` and `Quot.sound`. The proofs use classical logic in the counting argument. They require no added axioms, proof placeholders or external computation oracle.

For a small example, save the following as a separate Lean file and run it with `lake env lean`.

```lean
import Spectrum
#eval (Quad.spectrum 4).mergeSort
#eval Quad.number 4
```

The first line of output is the sorted list

```text
[13, 16, 17, 19, 21, 23, 24, 25, 26, 27, 29, 30, 31, 32, 33, 34, 35]
```

Its length is 17. The executable specification uses exhaustive parameter loops and list deduplication, so the separate Python and C++ programs are faster for large orders. The proof covers all positive orders without running these examples.

## How the formal proof counts a fiber

The paper uses a planar incidence argument. Lean proves the same formula by choosing one representative of each fiber and pairing the extra terms by translation. This avoids any assumptions about general position or angular sorting.

Fix a lattice basis $`u,v`$. For a point $`x`$ in the simplex, call a step feasible if its endpoint stays in the simplex. The steps here have coordinate sum zero, so it suffices to test nonnegativity. Prefer $`x+i u+j v`$ to $`x`$ when $`i>0`$ or when $`i=0,j>0`$. On any one fiber this is a strict total order. Every nonempty finite fiber has a unique last point. Consequently counting distinct sums is the same as counting the points with no preferred successor. [Fibers.lean](../../lean/Spectrum/Fibers.lean) proves this and the equality `byBasis`.

### A two-branch identity

For steps $`r,s`$ let $`H_x(r,s)`$ denote the indicator that neither step is feasible but some $`i r+j s`$ with both coefficients strictly positive is feasible. Let $`C_x(r,s)`$ be the same indicator with $`i=j=1`$ required. With $`w=r+s`$, [Branch.lean](../../lean/Spectrum/Branch.lean) proves

```math
 H_x(r,s)=C_x(r,s)+H_x(r,w)+H_x(w,s).
```

If $`w`$ works, both child terms vanish. Otherwise choose a coordinate where $`x+w`$ is negative. A feasible positive combination of $`r,w`$ forces $`r`$ to be positive in that coordinate. Thus $`s`$ must fail there. The other child would require $`s`$ to be positive there, so the two children cannot both contribute. Conversely, an interior witness has $`i>j`$ or $`j>i`$ since a positive multiple of the infeasible $`w`$ cannot work. Subtraction places that witness in the appropriate child.

Summed over the simplex, $`C_x`$ gives precisely a box term in Equation (1). This is inclusion and exclusion on the feasible translations of the diagonal, two triangles and a parallelogram. If one width is zero there is no possible interior witness when both steps fail. The opposition budget bounds the recursion depth. [Boxes.lean](../../lean/Spectrum/Boxes.lean) and [Cuts.lean](../../lean/Spectrum/Cuts.lean) prove these claims.

### How the two sectors fit together

At $`x`$ write $`U,V`$ for the indicators of feasible $`u,v`$, and $`S`$ for feasibility of all of $`u,v,u+v`$. Let $`L`$ indicate the existence of a preferred successor. Let $`E(x)`$ indicate that $`u`$ is infeasible but some $`i u-j v`$ with $`i,j>0`$ is feasible.

The key fact is that when $`u`$ fails, positive combinations on both sides of $`u`$ cannot work. In a coordinate blocking $`u`$, one side would require $`v`$ to be positive and the other would require it to be negative. [Sweep.lean](../../lean/Spectrum/Sweep.lean) uses this to prove the pointwise identity

```math
 L+S+V E(x+v)
 = V+U+H_x(u,v)+H_x(u,-v)+\mathbf1_{x-v\text{ feasible}}E(x).
```

The last term on each side involving $`E`$ is paired by $`x\mapsto x+v`$ when summed over the simplex. The terms $`U,V,S`$ sum to $`M_{h-p},M_{h-q},M_{h-p-q}`$. Subtracting the total of $`L`$ from $`M_h`$ gives exactly the base box minus the two lists of corrections.

## Why the parameters are exhaustive

1. [Minima](../../lean/Spectrum/Minima.lean) and [Reduce](../../lean/Spectrum/Reduce.lean) choose a shortest relation, then a shortest independent partner, orienting the determinant positively and minimizing it among ties. Reduction of the two Cramer numerators modulo that determinant proves integral spanning. A nonzero remainder or its complement would contradict one of the three minima.
2. [Normals](../../lean/Spectrum/Normals.lean) and [Inverse](../../lean/Spectrum/Inverse.lean) prove both the gcd test and its converse using integer volumes. This is where a rational basis alone would fail.
3. [Sparse](../../lean/Spectrum/Sparse.lean) proves that if the second degree is too large, all corrections vanish. It gives the witness $`\{0,1,p,hp+1\}`$, including the maximum case. [Range](../../lean/Spectrum/Range.lean) combines the two cases and proves necessity and sufficiency.
4. [Problem](../../lean/Spectrum/Problem.lean) proves that ordinary repeated addition agrees with the simplex representation and removes the vector encoding from the target statement.
5. [Interval](../../lean/Spectrum/Interval.lean) proves both bounds on the sizes. [Count](../../lean/Spectrum/Count.lean) proves the exponent multiplicity bound, the exact ceiling sum and the combined theorem. [Tetra](../../lean/Spectrum/Tetra.lean) derives the cubic expression for $`M_n`$ by splitting the simplex along successive faces.

## Scope

Lean checks a recursive arithmetic solution to the range and counting questions. The planar proof printed in the research note, the efficiency estimate, and the Python and C++ optimizations are separate work. The formal result does not establish historical priority or originality. The formalization and this guide were generated by OpenAI ChatGPT (Codex).
