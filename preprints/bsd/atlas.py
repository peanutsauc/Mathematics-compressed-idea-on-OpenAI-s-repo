"""Rebuild the offline BSD result finder. Python 3.10+, standard library only.

Run python preprints/bsd/atlas.py [path/to/build/main.tex] from the project.
With no argument the only download is the pinned public TeX source.
"""
from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path
import json
import re
import sys
from urllib.request import urlopen

REV = "25d68c071b4859f800ddbe07a3d51f37830104d2"
TEX = ("preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-"
       "curves-over-Q-December-19-2026/build/main.tex")
RAW = f"https://raw.githubusercontent.com/openai/math/{REV}/{TEX}"
URL = f"https://github.com/openai/math/blob/{REV}/{TEX}"
DIGEST = "aa26ec0068ed70e5c10946955c071b14e724c1193859699f76f7aa595c60e756"

# Pages checked against all 177 printed headings in the 896-page PDF at REV.
PAGES = [1,2,2,17,17,18,19,21,25,32,38,40,42,44,46,46,53,54,56,63,68,72,88,96,102,107,113,115,123,125,129,132,171,173,198,207,209,254,255,257,259,270,274,280,286,300,317,318,318,319,338,342,354,356,359,360,366,373,373,375,389,393,393,395,398,402,421,430,432,433,452,452,491,497,513,516,519,521,525,527,534,535,538,539,541,543,553,555,559,565,567,570,572,574,578,582,585,589,594,600,610,618,621,623,625,628,631,635,639,640,645,647,649,651,656,665,667,670,673,675,678,682,683,686,690,693,695,696,699,702,704,706,709,710,714,725,735,740,756,758,759,776,780,785,786,796,801,807,828,831,833,838,840,841,845,849,854,856,859,861,866,870,873,875,877,879,880,881,882,883,884,887,889,889,890,891,892]

# Each line starts one result-bearing environment, keyed by its source line.
# These short reading cues are editorial. They are not theorem statements.
CUES = """273 The two opposite rank bounds imply equality
285 Independent points force vanishing
290 Vanishing produces independent points
1625 Bound the score below for every layout
1686 Identify correlations at nonzero trace
1763 Average away the choice of origin at trace zero
1858 Separate the mean into scalar and angular terms
2085 Compare two bounds for the very same gains
2445 Transport evaluations on the elliptic torsion grid
3071 Put the frames over a single Galois extension
3602 Bound the section factors introduced by translation
3761 Choose a subgroup for evaluation at division points
3907 Track how collisions affect the rows
4092 Compare balanced products in coordinates
4256 Solve the selection constraints simultaneously
4302 Control the costs of feasible choices
4826 Relate degrees to passage to local fibers
4979 Control the error of tests on the data
5134 Cut into slices while accounting for the prime two
5698 Keep the tensor comparisons uniform as the field changes
6173 Make the field choices agree inside the limiting system
6487 Transfer the optimization along with the cuts
7837 Match the bounds on one interval
8524 Optimize while moving along nested paths
9037 Supply the final form of the restriction maps
9410 Preserve the optimizing data through restriction
9977 Make all restrictions in the same arithmetic system
10175 Measure the overlap when two frequencies cross
10871 Realize the vertical restrictions at compatible scales
11093 Move many filtrations together on one stage
11460 Bound what escapes in products with balanced factors
11677 Control evaluation from sparse samples
15161 Compute how a change of covariance moves a flag
15324 Encode the permutations used by the calculation
17485 Supply integral coordinates for the construction
18224 Stabilize the joint distribution for two rows
18368 Compute the cost at a stationary level
22126 Transport a penalized minimum
22147 Represent coupled minimizers and their averages
22306 Insert an offset while retaining invariance
22523 Propagate the weighted error through operations on cuts
23409 Compare the minimum after adding labels
23807 Interpolate after lifting the grid
24368 Control errors of local multiplication
24875 Test stationarity under the Frobenius shear
26099 Bound the total size of overlaps in the quotients
27556 Transfer the data between the anchor and remote pool
27610 Choose a minimizing lift with a well-defined reduction
27676 Penalize displacement by squared distance
27726 Recognize the required near-minimum by a variational test
29328 Control the projected height after insertion
29664 Select insertion parameters on a single stage
30714 Supply the distribution of auxiliary prime angles
30929 Turn flag displacement into shared local velocity laws
31221 Bring information from distant frequencies
31294 Average the data after changing a marker
31820 Cancel the digit-level contribution
32399 Express the displacement in another gauge
32431 Match initial cuts before interpolation
32562 Interpolate a pair of local packets
33806 Pass low frequency bands to the local fiber
34168 Detect a Euclidean flat in the flag metric
34203 Realize the scores on the flat together
34376 Make the velocity distribution independent of representation
34605 Project a single layer of a moving flag
34957 Bound the error after reordering labels
36598 Descend paired degrees to the shared quotients
37379 Evaluate the calibrated minimum
37496 Obtain a nonnegative error for interpolation
37597 Bound the last shear in a slot
39212 Insert a point and control the new height
39283 Compute the height after shifting a calibrated family
42697 Pass from moment control to stability of the minimum
43239 Insert the local velocities in the defect inequality
44651 Compute joint volumes and the determinant coefficient
44872 Read joint scores from intersections of flags
45142 Represent regular graphs by maps between cuts
45288 Pass degree identities through products and relaxation
45601 Change conditions at a single vertex
45802 Evaluate the volume one section at a time
46315 Measure the effect of projecting to one layer
46414 Compare volumes at changed widths
46673 Bound two effects of projecting before taking differences
46782 Define the limiting centered volume
46936 Identify the derivative by letting a width grow
47115 Relate the integral to a Hermitian perturbation
47859 Adjoin repeated indices to compute a pivot
48013 Control the probe error uniformly in the parameters
48275 Turn volume variations into simultaneous degree tests
48422 Identify threshold lengths for the auxiliary indices
48479 Track rank under changes in the data
48566 Show the query costs negligible rank in fixed tests
48608 Remove dependence on the query from the pressure
48660 Identify the endpoints under a penalty
48765 Bound losses accumulated in approximating a cut
48936 Relate derivatives to degrees for kernel tests
49041 Recover a Hermitian form from rank derivatives
49138 Choose representatives of projected cuts
49266 Keep the vertical optimization stable
49395 Transfer the tests back to the original parameter
49679 Average the variation before taking its limit
49930 Realize objects by interval diagrams
50015 Evaluate elliptic families and their maps on the base
50066 Control degree and spread together
50127 Produce a real basis of dimension four times the analytic rank
50202 Compare data on intervals of slopes
50338 Relate visible cuts to vertical ones
50452 Correct the comparison by a small additive term
50563 Control the energy of the real data
50595 Center the data for the permutation action
50730 Compare expectations of positive parts
50766 Preserve simultaneous realization under finite operations
50816 Keep all required choices through one limit
50863 Repeat the data and restrict the resulting family
51001 Interpolate sections on the auxiliary elliptic curve
51227 Preserve exact sequences in degree coordinates
51249 Lift from transverse tests to a family
51322 Pass the graded data to the limit
51377 Control variance on a regular filtration
51446 Calculate the degree of a constrained section
51520 Read the limiting rank through random evaluations
51619 Impose conditions between nested endpoints
51666 Bound charges by a surface estimate
51780 Combine two degrees in one system
51891 Choose one filtration for both blocks
51974 Refine two filtrations along a subsequence
52028 Form products of the section conditions
52066 Group letters and round the stopped tests
52135 Realize all the required section tests
52216 Twist invariant bundles by a line
52274 Optimize the test on one column
52308 Separate the optimizers according to mass
52401 Identify the distribution of slopes on an event
52440 Cap the complex rank of a rank-one test at twice the analytic rank
52559 Bound the second moment using a mixed term and a determinant
52894 Control the squared deviations of the Gram eigenvalues
53423 Extend the family while respecting restriction maps
53766 Track degrees along nested refinements
54640 Align four real marks on each quaternionic axis
54690 Split compact group cocycles under the closure hypotheses
54715 Represent the limiting cocycle in diagrams
55140 Approximate a cut by one visible to the construction
55240 Identify slopes for repeated letters
55379 Use the diagonal constraint to obtain semistability
55415 Transfer the family between curves
55886 Control translations in multiple variables with common positions
56279 Bound the price of moving the center
56757 Amplify constraints by multiplying pencil sections
58555 Obtain both recurrence and a uniform Frobenius comparison
58779 Add a fresh factor and use convexity
58913 Select a cut separating the two conditions
59377 Bound the effect of an infrequent shift
59530 Impose a cut along a string of registers
59586 Analyze equality for constraints on substrings
59937 Lift a translated constraint to a comparison flag
60174 Compare multiple shifts on one set of data
60541 Force a collision between the two actions
60700 Find a close pair in every register using the companion packing theorem
60901 Find a nonzero combination of shifts of vanishing cost
61080 Detect the relevant condition by interpolation
61237 Replace one slot along a local interval
61320 Obtain a single subspace at the chosen threshold
61418 Combine local returns, comparison and a Gram bound to extract points
61474 Recognize jet packets by two kernels
61548 Control how diagonal shortening changes a slope cutoff
61582 Upgrade a tiny return to positive rank fraction at large width
61625 Align a sequence of large widths with fixed ones
61655 Force most of the reduced length into a prime-field kernel
61707 Impose several prime conditions on a single choice
61729 Pin the support to one algebraic point
61793 Force both coordinates to be rational by counting ideals
61873 Factor the map for a putative relation with bounded cost
61980 Express the rank by a weighted prime-power count
62006 Read a sign component through a quadratic twist
62050 Transfer the equality to Selmer coranks
62078 Apply the theorem to the congruent number test
62128 Obtain a terminating search for generators modulo torsion"""

SECTIONS = ["", "Two inequalities", "Mean score", "One array of gains",
            "Translations", "Common sections", "Motion at a prime",
            "The upper bound", "Joint volume", "First and second variations",
            "A real basis", "Compatible extensions", "Quaternionic alignment",
            "Several translations", "Returns and local tests", "Extraction",
            "Applications"]


def index(raw):
    raw = raw.replace(b"\r\n", b"\n")
    if sha256(raw).hexdigest() != DIGEST:
        raise ValueError("The TeX differs from the cited version. Recheck numbering and cues.")
    lines = raw.decode().splitlines()
    cues = {int(row.split()[0]): row.split(" ", 1)[1] for row in CUES.splitlines()}
    result, labels, refs = [], {}, defaultdict(list)
    counter = re.compile(r"\\begin{(theorem|proposition|lemma|corollary|claim|definition|"
                         r"assumption|notation|example|remark|convention|construction)}")
    for i, line in enumerate(lines, 1):
        if m := re.match(r"\\mainchapter{(\d+)}", line):
            chapter, number = int(m[1]), 0
        if m := counter.search(line):
            number += 1
            kind = m[1]
            if kind in ("theorem", "proposition", "lemma", "corollary"):
                end = next(j for j in range(i, len(lines) + 1)
                           if "\\end{" + kind + "}" in lines[j - 1])
                tag = f"{chapter}.{number}"
                row = dict(c=chapter, tag=tag, kind=kind.title(), a=i, b=end, cue=cues.pop(i))
                result.append(row)
                # Only labels attached to the statement heading, before the first display.
                heading = re.split(r"\\begin\{|\\\[", " ".join(lines[i-1:end]).split("}", 1)[1])[0]
                for key in re.findall(r"\\label\{([^}]+)\}", heading):
                    if key in labels:
                        raise ValueError(key)
                    labels[key] = tag
        for keys in re.findall(r"\\(?:[Cc]ref|ref)\*?\{([^{}]+)\}", line.split("%", 1)[0]):
            for key in keys.split(","):
                refs[key.strip()].append(i)
    if cues or set(labels.values()) != {r["tag"] for r in result}:
        raise ValueError((cues, [r["tag"] for r in result if r["tag"] not in labels.values()]))
    for r in result:
        r["hits"] = sorted({i for k, v in labels.items() if v == r["tag"]
                            for i in refs[k] if not r["a"] <= i <= r["b"]})
    if Counter(r["kind"] for r in result) != dict(Theorem=46, Lemma=86, Proposition=37, Corollary=8):
        raise ValueError("Unexpected counts")
    for row, page in zip(result, PAGES, strict=True):
        row["page"] = page
    return result


PAGE = """<!doctype html><html lang="en"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>BSD · Result finder</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#faf9f4;color:#172938;font:16px/1.5 system-ui}
main{max-width:950px;margin:auto;padding:32px 5% 90px}h1{font:normal clamp(32px,5vw,50px)/1.1 Georgia;margin:.25em 0}
h2{font:normal 27px Georgia;margin:1.4em 0 .35em}small,#total{color:#526772}
a{color:#005d63;text-underline-offset:3px}p{max-width:74ch}
nav{position:sticky;top:0;background:#faf9f4f5;padding:12px 0;border-bottom:2px solid #172938}
form{display:flex;gap:8px;flex-wrap:wrap;margin-bottom:8px}
input,select,button{background:white;border:1px solid #a7b6b6;padding:10px;border-radius:5px;color:inherit;font:inherit;max-width:100%}
button,summary{cursor:pointer}input{flex:2 1 190px;min-width:0}select{flex:1 1 135px}
article{border-bottom:1px solid #d4dbd9;display:grid;grid-template-columns:152px 1fr;padding:15px 0;gap:4px 14px}
article a{font-weight:600}details{grid-column:2;font-size:14px;color:#43616c}
details a{padding:4px 9px 4px 0;display:inline-block;font-variant-numeric:tabular-nums}
@media(max-width:620px){article{display:block}article>a{display:block;margin-bottom:4px}details{margin-top:6px}main{padding-top:18px}form{gap:5px}select,input,button{padding:7px}}
</style><main>
<small>READING NOTES &nbsp; / &nbsp; 386 &nbsp; / &nbsp; DECEMBER 2026</small>
<h1>Where does the proof use this result?</h1>
<p><a href="https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/blob/main/preprints/bsd/roadmap.md">Proof guide</a> · <a href="__PDF__">Paper · 896 pages</a> · <a href="__URL__">Pinned source</a> · <a href="__RAW__">Raw TeX</a></p>
<p>Chapters 2–7 bound the rank from above. Chapters 8–15 construct points. Try <b>3.1</b>, <b>10.80</b> or <b>rational</b>. Each title links to the statement. The notes on the right describe what to look for.</p>
<p><small>Line links count explicit ref, cref and Cref mentions of statement labels outside the statement. They include proof headings and forward pointers, and miss implicit uses. They do not establish logical dependence. If GitHub truncates the source, use the line numbers in the raw file. This index works offline. Source links require internet.</small></p>
<nav><form id="filters"><input type="search" id="q" aria-label="Search by number or topic" placeholder="Number or topic">
<select id="ch" aria-label="Chapter"><option value="">All chapters</option></select>
<select id="kind" aria-label="Result type"><option value="">All types</option><option>Theorem</option><option>Lemma</option><option>Proposition</option><option>Corollary</option></select>
<button type="reset">Reset</button></form><div id="total" role="status"></div></nav><div id="rows"></div></main>
<script>
const data=__DATA__, titles=__SECTIONS__, base="__URL__";
const el=id=>document.getElementById(id), form=el("filters");
titles.forEach((x,i)=>{if(i)el("ch").add(new Option(i+" · "+x,i))});
function link(a,b,t){return '<a target="_blank" rel="noopener" href="'+base+'#L'+a+(a===b?'':'-L'+b)+'">'+t+'</a>'}
function render(){
 const q=el("q").value.trim().toLowerCase(),c=el("ch").value,k=el("kind").value;
 const list=data.filter(r=>(!c||r.c===+c)&&(!k||r.kind===k)&&
 (/^[0-9]+[.][0-9]+$/.test(q)?q===r.tag:(r.kind+' '+r.tag+' '+r.cue+' '+titles[r.c]).toLowerCase().includes(q)));
 el("total").textContent=list.length+' of '+data.length+' results';
 let prev=0;
 el("rows").innerHTML=list.map(r=>{
 const head=prev===r.c?'':'<h2>'+r.c+' · '+titles[r.c]+'</h2>';prev=r.c;
 const hits=r.hits.map(i=>link(i,i,'L'+i)).join(' ');
 return head+'<article>'+link(r.a,r.b,r.kind+' '+r.tag)+'<div>'+r.cue+' &nbsp;<a target="_blank" rel="noopener" href="__PDF__#page='+r.page+'">p. '+r.page+'</a></div><details><summary>Lines '+r.a+'–'+r.b+' · References ('+r.hits.length+')</summary>'+(hits||'No explicit references located.')+'</details></article>'
 }).join('')||'<p>Try a different number or clear the filters.</p>'
}
form.addEventListener('input',render);form.addEventListener('submit',e=>e.preventDefault());
form.addEventListener('reset',e=>{e.preventDefault();for(const key of ['q','ch','kind'])el(key).value='';render()});render()
</script></html>
"""


if __name__ == "__main__":
    if len(sys.argv) > 1:
        source = Path(sys.argv[1]).read_bytes()
    else:
        with urlopen(RAW, timeout=60) as response:
            source = response.read()
    entries = index(source)
    page = PAGE.replace("__URL__", URL).replace("__RAW__", RAW)
    page = page.replace("__PDF__", RAW.removesuffix("build/main.tex") + "paper.pdf")
    page = page.replace("__DATA__", json.dumps(entries, separators=(",", ":")).replace("},{", "},\n{"))
    page = page.replace("__SECTIONS__", json.dumps(SECTIONS))
    Path(__file__).with_suffix(".html").write_text(page, encoding="utf-8", newline="\n")
    print(len(entries), "results,", sum(len(x["hits"]) for x in entries), "result-line pairs")
