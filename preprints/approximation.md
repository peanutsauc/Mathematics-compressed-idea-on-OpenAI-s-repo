# Rational approximation and series

[All ideas](../CONTENTS.md) · [Home](../README.md)

## 017 How close can fractions get to π?

**Force two kinds of smallness.** Assume infinitely many fractions beat the exponent 2 by a fixed amount. Use several to build a nonzero determinant. Clearing denominators puts a floor under its size.

**Spend degrees or spend errors.** In the Taylor expansion, high transverse powers multiply tiny approximation errors. Low powers crowd rows into the same group. Within a group, repeated Taylor degrees kill the determinant term.

**Why crowding helps.** Three surviving rows need distinct degrees, at least 0, 1, 2. For r rows the minimum total is r(r−1)/2. A linear crowd forces a quadratic cost.

[OpenAI · Irrationality exponent of π, proof outline](https://github.com/openai/math/blob/main/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/main.tex)

**Lean** · [degreeCost](../lean/Ideas.lean#L15) — Sort the degrees. Induction gives twice their sum ≥ r(r−1).

## 017 From π to a series

**Turn a near miss into a gap.** Plot the fractional parts of qπ for N ≤ q < 2N. A lower bound d on the distance of kπ to an integer for 1 ≤ k ≤ 2N also separates every pair. Subtract their indices.

**Sort the spikes.** On each side of zero the distances start at d, 2d, 3d or farther. The sum of their inverse squares costs at most 2(1 + 1/4 + 1/9 + …)/d².

**Return to sine.** Group integers n by the nearest multiple qπ. At most four share it. Taking d proportional to $N^{-5/4}$ makes the block of $\sum 1/(n^3 \sin^2 n)$ cost $O(N^{-1/2})$. Doubling N makes that summable.

[OpenAI · Flint–Hills series, dyadic spacing estimate](https://github.com/openai/math/blob/main/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/sections/series.tex)

**Lean** · [gaps](../lean/Ideas.lean#L33) — The integer model subtracts two shifted multiples. The distance bound applies to their difference.
