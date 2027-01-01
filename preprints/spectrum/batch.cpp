// Optional faster batch evaluation of the recurrence in README.md.
// g++ -std=c++14 -O3 batch.cpp -o batch
// ./batch 24 > sizes.txt          (h, count, then inclusive ranges)
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>

using Row = std::array<int,4>;
using I = long long;
struct Cut {int d,a,b;};
using namespace std;

static int gcd2(int x,int y) {
    x = abs(x); y = abs(y);
    while (y) {int t=x%y; x=y; y=t;}
    return x;
}
static Row add(Row u, Row v) {
    return {{u[0]+v[0],u[1]+v[1],u[2]+v[2],u[3]+v[3]}};
}
static Row neg(Row u) {return {{-u[0],-u[1],-u[2],-u[3]}};}
static int degree(Row u) {
    return (abs(u[0])+abs(u[1])+abs(u[2])+abs(u[3]))/2;
}
static bool valid(Row u, Row v) {
    int a=u[2]*v[3]-u[3]*v[2];
    int b=u[3]*v[1]-u[1]*v[3];
    int c=u[1]*v[2]-u[2]*v[1];
    return a && b && c && a!=b && b!=c && a!=c &&
           gcd2(a,gcd2(b,c))==1;
}
static I M(I n) {return n<0 ? 0 : (n+1)*(n+2)*(n+3)/6;}
static I box(int n,int a,int b) {
    return M(n)-M(n-a)-M(n-b)+M(n-a-b);
}
static void visit(Row r, Row s, int H, vector<Cut>& terms) {
    int a=0, b=0;
    for (int i=0;i<4;++i) {
        if (r[i]<0 && s[i]>0) a+=min(-r[i],s[i]);
        if (s[i]<0 && r[i]>0) b+=min(-s[i],r[i]);
    }
    if (!a || !b) return;
    Row w=add(r,s);
    int d=degree(w);
    if (d>H) return;
    terms.push_back({d,a,b});
    visit(r,w,H,terms);
    visit(w,s,H,terms);
}
int main(int argc, char **argv) {
    int H=argc==2 ? stoi(argv[1]) : 0;
    // A small batch limit keeps the fixed-width implementation within bounds.
    // The Python evaluator has no fixed-width limit.
    if (H<1 || H>100) {cerr << "usage: batch H  (1 to 100)\n"; return 2;}
    vector<vector<Row>> left(H+1),right(H+1);
    // Generate entire rows independently of the sorted partition loop in Python.
    for (int a=-H;a<=0;++a) for (int b=-H;b<=H;++b)
      for (int c=-H;c<=H;++c) {
        Row u={{a,b,c,-a-b-c}};
        int p=degree(u);
        if (p<2 || p>H || gcd2(a,gcd2(b,c))!=1 || !(u<neg(u))) continue;
        right[p].push_back(u);
        if (is_sorted(u.begin(),u.end())) {
            Row t=neg(u); reverse(t.begin(),t.end());
            if (u<=t) left[p].push_back(u);
        }
    }
    vector<vector<bool>> hits(H+1);
    for (int h=1;h<=H;++h) {
        hits[h].resize(M(h)+1);
        hits[h][M(h)]=true;
        for (int p=2;p<=h;++p) hits[h][M(h)-M(h-p)]=true;
    }
    vector<Cut> terms;
    for (int q=2;q<=H;++q) for (int p=2;p<=q;++p)
      for (Row u:left[p]) for (Row v:right[q]) {
        if (degree(add(u,v))<q || degree(add(u,neg(v)))<q || !valid(u,v)) continue;
        terms.clear();
        visit(u,v,H,terms);
        visit(u,neg(v),H,terms);
        for (int h=q;h<=H;++h) {
            I n=box(h,p,q);
            for (Cut t:terms) if (t.d<=h) n-=box(h-t.d,t.a,t.b);
            if (n<3*h+1 || n>M(h)) return 1;
            hits[h][n]=true;
        }
    }
    for (int h=1;h<=H;++h) {
        const auto &row=hits[h];
        cout << h << " " << count(row.begin(),row.end(),true);
        for (size_t i=0;i<row.size();++i) if (row[i]) {
            size_t j=i;
            while (j+1<row.size() && row[j+1]) ++j;
            cout << " " << i;
            if (i!=j) cout << "-" << j;
            i=j;
        }
        cout << "\n";
    }
}
