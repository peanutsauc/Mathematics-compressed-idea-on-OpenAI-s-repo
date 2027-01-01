"use strict";
// Run with node checks.js. No packages, network or file system access.
function requireTrue(test, detail) {
  if (!test) throw new Error(JSON.stringify(detail));
}

function gcd(a, b) {
  if (a < 0n) a = -a;
  if (b < 0n) b = -b;
  while (b) [a, b] = [b, a % b];
  return a;
}

// Incremental fraction-free row reduction. Normalizing by the content of a
// row is optional over Q. Rank over C is identical by the minor criterion.
function rank(rows, size) {
  const pivots = new Map();
  for (const row of rows) {
    for (let j = 0; j < size; ++j) {
      if (!row[j]) continue;
      const saved = pivots.get(j);
      if (!saved) {
        pivots.set(j, row);
        break;
      }
      const x = row[j], y = saved[j];
      let content = 0n;
      for (let i = j; i < size; ++i) {
        row[i] = row[i] * y - saved[i] * x;
        content = gcd(content, row[i]);
      }
      if (content > 1n) for (let i = j; i < size; ++i) row[i] /= content;
    }
    if (pivots.size === size) break;
  }
  return pivots.size;
}

function* words(d, n) {
  if (!n) { yield ""; return; }
  for (const prefix of words(d, n-1))
    for (let j = 0; j < d; j++) yield prefix + j;
}

function* signed(chars) {
  if (!chars.length) { yield ["", 1n]; return; }
  for (let j = 0; j < chars.length; ++j) {
    const others = chars.slice(0, j).concat(chars.slice(j+1));
    for (const [u, sign] of signed(others))
      yield [chars[j] + u, j % 2 ? -sign : sign];
  }
}

function witness(k) {
  let parts = [["", 1n]];
  for (let t = 1; t <= Math.max(...k); ++t) {
    const set = k.map((_,i) => i).filter(i => k[i] >= t);
    const layer = [...signed(set)];
    parts = parts.flatMap(([u,a]) => layer.map(([v,b]) => [u+v, a*b]));
  }
  return new Map(parts);
}

// Each edge maps its input to a SEPARATE output space in the stacked map.
function replacementRows(basis, [i, j]) {
  const rows = new Map();
  basis.forEach((word, col) => {
    for (let t = 0; t < word.length; ++t) {
      if (Number(word[t]) !== i) continue;
      const image = word.slice(0,t) + j + word.slice(t+1);
      if (!rows.has(image)) rows.set(image, Array(basis.length).fill(0n));
      rows.get(image)[col] += 1n;
    }
  });
  return [...rows.values()];
}

function layers() {
  let comparisons = 0, pass = 0, graphs = 0;
  for (let d = 1; d <= 3; ++d) {
    const vertices = Array.from({length:d}, (_,i) => i);
    const edges = vertices.flatMap(i => vertices.filter(j => i !== j).map(j => [i,j]));
    graphs += 1 << edges.length;
    for (let n = 0; n <= 5; ++n) {
      const groups = new Map();
      for (const w of words(d,n)) {
        const id = [...w].sort().join("");
        if (!groups.has(id)) groups.set(id, []);
        groups.get(id).push(w);
      }
      for (const [id, basis] of groups) {
        const k = vertices.map(i => id.split(String(i)).length-1);
        const blocks = edges.map(e => replacementRows(basis,e));
        const vector = witness(k);
        const coefficients = basis.map(w => vector.get(w) || 0n);
        requireTrue(coefficients.filter(Boolean).length === vector.size && vector.size > 0, k);
        for (let mask = 0; mask < (1 << edges.length); ++mask) {
          const pick = (_,i) => mask & (1 << i);
          const predicted = edges.filter(pick).every(([i,j]) => k[i] <= k[j]);
          const rows = blocks.filter(pick).flat();
          const nullity = basis.length - rank(rows.map(row => row.slice()), basis.length);
          requireTrue((nullity > 0) === predicted, {d,n,mask,k,nullity});
          if (predicted) {
            for (const row of rows)
              requireTrue(row.reduce((s,a,i) => s+a*coefficients[i], 0n) === 0n, {k,mask});
            ++pass;
          }
          ++comparisons;
        }
      }
    }
  }
  return {graphs, comparisons, witnesses:pass};
}

function fraction(n,d) {
  const g = Number(gcd(BigInt(n),BigInt(d)));
  return (n/g) + "/" + (d/g);
}
function testAxes() {
  const probes = [[1,0,1],[1,0,-1],[0,1,1],[3,4,5]];
  const dot = (u,v) => u.reduce((s,x,i) => s+x*v[i],0);
  const seen = new Map(), three = new Map();
  let collision;
  for (let x = -5; x <= 5; ++x)
    for (let y = -5; y <= 5; ++y)
      for (let z = -5; z <= 5; ++z) {
        const a = [x,y,z];
        if (!(a.find(t => t !== 0) > 0)) continue;
        if (a.map(BigInt).reduce(gcd) !== 1n) continue;
        const norm2 = dot(a,a);
        const h = probes.map(p => fraction(dot(p,a)**2,norm2));
        requireTrue(!seen.has(h.join()), {a,h,other:seen.get(h.join())});
        seen.set(h.join(),a);
        const short = h.slice(0,3).join();
        if (three.has(short) && !collision) collision = [three.get(short),a];
        three.set(short,a);
      }
  requireTrue(!!collision && seen.size > 100, "axis coverage");
  return {axes:seen.size, collisionForFirstThree:collision};
}
function examples() {
  const det = ([a,b,c,d]) => a*d-b*c;
  const mul = ([a,b,c,d],[e,f,g,h]) => [a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h];
  const H = [3,1,1,2];
  for (const [U,t] of [[[1,1,0,1],5],[[2,0,0,1],20]]) {
    const [a,b,c,d]=U;
    requireTrue(det(mul(mul([a,c,b,d],H),U))===t, U);
  }
  // Numerator of the tangent slope at P is 1475/16. Check the x-coordinate.
  requireTrue(1475*12 === 59*16*75/4 && 59**2 - 25*12**2/2 === 1681, "doubling");
  const blocks = ["A1","A1","A2","B1"];
  const pole = (xs,ys) => xs.reduce((s,x) => s + ys.filter(y => x===y).length,0);
  requireTrue(pole(blocks,blocks)===6 && pole(blocks,["A1"])===2, "pole");
  // Multiply 2*x + (C+abs(y))*epsilon by 40*i^5 with x=-1/4.
  for (let i = 1n; i <= 100n; ++i)
    requireTrue(-20n*i**5n + 7n*i**5n + 3n < 0n, "cost");
}
examples();
console.log(layers());
console.log(testAxes());

// Chapter 6.6. Convolve in Z[t] and reduce t^6=2. Recover the outer
// product independently using the triangular equations in the text.
function branchCode() {
  const seen = new Set();
  for (let x=-5; x<=5; ++x)
    for (let y=-5; y<=5; ++y)
      for (let z=-5; z<=5; ++z) {
        const p = [x,y,z];
        if (!(p.find(v => v !== 0) > 0) || p.map(BigInt).reduce(gcd) !== 1n) continue;
        const v = [x,y,z,z], out = Array(7).fill(0);
        for (let i=0; i<4; ++i) for (let j=0; j<4; ++j) out[i+j] += v[i]*v[j];
        out[0] += 2*out.pop();
        const c=out[5]/2, f=(out[4]-c)/2, e=out[3]/2-f;
        const recovered = [out[0]-2*c, out[2]-2*e, c, out[1]/2, e, f];
        const original = [x*x, y*y, z*z, x*y, x*z, y*z];
        requireTrue(recovered.every((q,i)=>q===original[i]), {p,out,recovered});
        if (p.join()==="1,2,-1") requireTrue(out.join()==="3,4,2,-6,-3,2",out);
        // The same fixed factor u.u divides every share. Compare the six
        // rational coefficients before division by that common factor.
        const label = out.map(n=>fraction(n,x*x+y*y+z*z)).join();
        requireTrue(!seen.has(label),{p,label});
        seen.add(label);
      }
  const denom = 2n*324n*216n**5n*5n**24n;
  requireTrue(2n**103n <= denom && denom < 2n**104n, "degree-six precision");
  requireTrue(seen.size===577,"direction count");
  return {distinctExactShares:seen.size, sufficientBitsAtFive:104};
}
console.log(branchCode());
