// Exact comparisons for Chapters 9–12. Run with node projection-check.js.
'use strict';
const assert = require('node:assert/strict');
const gcd = (x,y) => y ? gcd(y,x%y) : Math.abs(x);
const prod = xs => xs.reduce((x,y)=>x*y,1);
const tuples = (axes, fn, acc=[]) => {
  if (axes.length===acc.length) return fn(acc);
  for (const v of axes[acc.length]) tuples(axes,fn,acc.concat(v));
};
const range = n => Array.from({length:n},(_,i)=>i);
const repeat = (n,x) => Array(n).fill(x);
let boxes=0, words=0, squares=0, determinants=0;

function verify(widths,v) {
  // Group by the exterior product v ∧ x. Equality means the difference is on Qv.
  const pivot=v.findIndex(x=>x!==0);
  const counts=new Map();
  tuples(widths.map(range),x=>{
    const key=v.map((a,i)=>v[pivot]*x[i]-a*x[pivot]).join(',');
    counts.set(key,(counts.get(key)||0)+1);
    words++;
  });
  const A=j=>prod(widths.map((w,i)=>Math.max(w-j*Math.abs(v[i]),0)));
  const hist=Array(Math.max(...widths)+1).fill(0);
  for(const length of counts.values()) hist[length]++;
  assert.equal(counts.size,A(0)-A(1));
  for(let k=1;k<hist.length;k++) assert.equal(hist[k],A(k-1)-2*A(k)+A(k+1));
  assert.equal(hist.reduce((s,x,k)=>s+x*k,0),prod(widths));
  boxes++;
}
for (const dim of [1,2,3]) {
  tuples(repeat(dim,[-2,-1,0,1,2]),v=>{
    if (v.reduce(gcd,0)!==1) return;
    tuples(repeat(dim,[1,2,3,4,5]),w=>verify(w,v));
  });
}
// Compare the integer image and lattice-normalized holes for all UI choices.
for(let a=1;a<=8;a++)for(let b=1;b<=8;b++)for(let n=0;n<=12;n++){
  const g=gcd(a,b), u=b/g, v=a/g, R=new Map();
  for(let x=0;x<=n;x++)for(let y=0;y<=n;y++){
    const z=a*x+b*y;
    R.set(z,(R.get(z)||0)+1);
  }
  const A=j=>Math.max(0,n+1-j*u)*Math.max(0,n+1-j*v);
  assert.equal(R.size,A(0)-A(1));
  assert.equal(Math.max(...R.values()),1+Math.floor(n/Math.max(u,v)));
  if(n>=Math.max(u,v)-1) assert.equal((u+v)*n+1-R.size,(u-1)*(v-1));
  for(const [z,count] of R)assert.equal(R.get((a+b)*n-z),count);
  squares++;
}
// Strict allocation on an integer grid, including both boundaries.
for(let base=0;base<=20;base++)for(let width=0;width<=20;width++)
  for(let cap=0;cap<=64;cap++)
    assert.equal(range(34).some(d=>base<d && width+2*d<cap),width+2*base+3<=cap);
const energyTimesNine = misses => range(6).reduce((e,j)=>
  e+misses.filter(pair=>!pair.includes(j)).length**2,0);
assert.equal(energyTimesNine([[0,1],[0,1],[0,1]]),36);
assert.equal(energyTimesNine([[0,1],[2,3],[4,5]]),24);

// A one-sided product obstruction and a direct integer determinant expansion.
function mul(A,B){return A.map(row=>B[0].map((_,j)=>row.reduce((s,x,k)=>s+x*B[k][j],0)))}
const I=[[1,0],[0,1]], O=[[0,0],[0,0]], a=[[0,1],[0,0]], c=[[0,0],[1,0]];
const blocks=(a,b,c,d)=>a.concat(c).map((r,i)=>r.concat(b.concat(d)[i]));
const Y=blocks(a,O,c,I), adj=blocks(I,O,[[0,0],[-1,0]],a);
assert.deepEqual(mul(Y,adj),blocks(a,O,O,a));
assert.notDeepEqual(mul(adj,Y),blocks(a,O,O,a));

function det(M) {
  if(!M.length)return 1;
  return M[0].reduce((s,x,i)=>s+(-1)**i*x*det(M.slice(1).map(r=>r.filter((_,j)=>j!==i))),0);
}
for(const m of [2,4,8])tuples(repeat(4,[-2,-1,0,1,2]),([u,v,x,y])=>{
  const P=[[3,x,y],[3*u,u*x-6*m,u*y-2*m],[3*v,v*x-2*m,v*y-4*m]];
  const period=det(P);
  assert.equal(period,3*(2*m)**2*5);
  const numerator=(4*2)*9;
  const denominator=(4*3)*(m*m*3)*4;
  assert.equal(period*numerator*3,90*denominator);
  determinants++;
});
console.log({boxes,words,squares,determinants});
