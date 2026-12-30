"""Build the proof studies with the seminar's typesetting tools. Python 3.10+."""
import re
import shutil
import subprocess
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import build as seminar
import verify
import envelopes

seminar.SYMBOLS.update({"∉": r"\notin", "α": r"\alpha", "δ": r"\delta"})

seminar.SYMBOLS.update({"≥": r"\ge", "∨": r"\vee", "▸": r"\blacktriangleright"})

FILES = ["Restrictions", "TwoErrors", "Sampling", "Descent", "Calibration",
         "Problems", "Sources", "Motion", "Newton", "Discovery",
         "Anchor", "Derivative", "Central", "Isogeny",
         "Periods", "Flags", "Collision", "Detection", "Assembly",
         "RankLattices", "Center", "Coupling", "Variation", "Packing", "Independence",
         "Vertical", "Grading", "Gaussian", "Extremal", "Twists", "Mean", "Readings", "Probes",
         "SquareRules", "Relaxation", "Tape", "Digits",
         "Delays", "SlotLaws", "Quotients", "Budgets",
         "Reconstruction", "BasicSquare", "Shells", "Realization",
         "Area", "Restriction", "GaussianLimit", "PolynomialLab",
         "ScaleBook", "Witness", "Selection", "Synchronization",
         "Amplification", "Minimax", "Mixture", "FlagLaws",
         "Leaves", "RealBands", "IndexGain", "Pascal",
         "Excess", "Ramps", "Slack", "ProbeBound",
         "Inertia", "LocalLab"]
SHORT = ["Tensor restrictions", "Two errors", "Sampling", "Two-descent",
         "Calibration", "Proof workshop", "Source guide", "Joint motion", "Newton cuts", "Relative comparison",
         "Rank zero", "Rank one", "The central weight", "Isogenous curves",
         "Descent towers", "Flag geometry", "Packing", "Two reductions", "Finiteness",
         "Rank lattices", "The center", "Coupling", "Second variation",
         "Packing at finite scales", "Independence",
         "Vertical flags", "Grading", "Gaussian coordinates", "Model selection",
         "Two primes", "Small scales", "Entropy of readings", "Arithmetic probes",
         "Arithmetic squares", "Relaxing degree", "Saturated sections", "Recovering digits",
         "The delay flag", "Slot laws", "Intervals and sections", "Budgets",
         "Reconstruction", "Arithmetic inputs", "Two prime measurements", "Realizing cuts",
         "The area bound", "Locating the kernel", "Gaussian flags", "Polynomial laboratory",
         "Scales and quantifiers", "Interval witnesses", "Joint selection", "Synchronization",
         "Repeated scores", "Minimax", "Weighted intervals", "Joint flag laws",
         "Transport of leaves", "Real parameters", "Ramified indices", "Pascal inversion",
         "Excess intersections", "Repairing thresholds", "Returning the slack", "The probe bound",
         "Local coefficients", "Local laboratory"]
OUT = "Tensor-Geometry-and-Strong-BSD.pdf"
URL = "https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/blob/main/"


METHOD_TITLE = "Tensor Methods and Reconstruction"


def cover(path, methods=False):
    c = canvas.Canvas(str(path), pagesize=(612,792))
    night, ice, coral = "#10263A", "#8AE1CA", "#FFBC7C"
    c.setFillColor(HexColor(night))
    c.rect(0,0,612,792,stroke=0,fill=1)

    def caption(x,y,txt,font="Helvetica",size=11,col=ice):
        c.setFillColor(HexColor(col))
        c.setFont(font,size)
        c.drawString(x,y,txt)

    caption(51,738,"GRADUATE   PROOF   STUDIES", "Helvetica-Bold")
    caption(466,738,"DEC   /   2026","Helvetica-Bold")
    c.setStrokeColor(HexColor("#426170"))
    c.line(51,721,557,721)
    titles=(["Tensor Methods", "and Reconstruction"] if methods else
            ["Tensor Geometry", "and Strong BSD"])
    for i,txt in enumerate(titles):
        caption(48,641-66*i,txt,"Times-Roman",56 if methods else 64,"#FFF8E8")
    caption(52,524,"Local losses, simultaneous approximation and a singular matrix" if methods else
            "Tensor methods, four curves and the finiteness argument",
            "Helvetica",16)
    # The Cayley images of vertical lines in the right half-plane.
    ox,oy,R=306,312,170
    c.setLineWidth(0.75)
    for a in [0,0.12,0.25,0.42,0.65,1,1.4,2,3,4,5,6,8,10,14,20,29,46,74]:
        r=R/(1+a)
        c.setStrokeColor(HexColor("#599FA4" if a else ice))
        c.circle(ox+R-r,oy,r,stroke=1,fill=0)
    c.setStrokeColor(HexColor("#659A9E"))
    c.line(ox-R-36,oy,ox+R+36,oy)
    for n in range(1,18):
        c.setFillColor(HexColor(coral))
        c.circle(ox+R*(n-1)/(n+1),oy,min(4,38/n**1.5),stroke=0,fill=1)
    c.setFillColor(HexColor(coral))
    c.circle(ox+R,oy,3,stroke=0,fill=1)
    c.line(51,112,557,112)
    caption(52,83,"METHODS EDITION    /    1, 2, 8, 9 AND A MATRIX LABORATORY" if methods else
            "FROM A TENSOR MINOR TO A LEADING COEFFICIENT",
            "Helvetica-Bold",11,"#FFF8E8")
    caption(52,59,"Independent exposition   /   Worked proofs and Lean 4 exercises")
    c.save()


def preamble():
    header=seminar.HEADER.replace("Tensor Geometry and Arithmetic Cohomology",
                                  "Tensor Geometry and Strong BSD")
    header=header.replace("p0.2","contents").replace("Seminar map","Contents")
    header=header.replace("pR.1","p7").replace("11.6}{15.3","11.8}{15.9")
    header=header.replace(r"\begin{document}", r"""
\newcommand{\chapterline}[3]{\par\smallskip\noindent
 \hyperlink{p#1}{\sffamily\bfseries #1\quad #2}\hfill\pageref*{ch:#1}\par
 {\small\color{muted}#3\par}\vspace{2pt}}
\widowpenalty=10000\clubpenalty=10000\displaywidowpenalty=10000
\begin{document}""")
    return header


def render():
    compact=preamble().replace(r"\par\smallskip\noindent", r"\par\noindent")
    part=[compact,r"""\hypertarget{contents}{}\pdfbookmark[1]{Contents}{contents.top}
\renewcommand{\running}{Reading paths}
{\sffamily\bfseries\fontsize{29}{33}\selectfont Three routes through the proofs\par}
\begingroup\setlength{\parskip}{0.65pt}\fontsize{10.7}{12.4}\selectfont
\medskip
For tensor geometry take Chapters 1, 2, 8 and 9. For the leading coefficient,
attempt Section 10.1 before Chapters 11--14. For finiteness start at Chapter 15.
Chapters 20--25 prove packing. Chapters 26--33 derive the model and degree bounds from arithmetic inputs.\par\medskip"""]
    chapters = [(HERE/(f+".md")).read_text(encoding="utf8").splitlines() for f in FILES]
    for i,ls in enumerate(chapters):
        if i == 33:
            part.append(r"\par\smallskip\noindent\hyperlink{squarecontents}{\bfseries Arithmetic squares and reconstruction, Chapters 34--49}\hfill\pageref*{squarecontents}\par")
            part.append(r"\par\noindent\hyperlink{intervalcontents}{\bfseries Intervals and local indices, Chapters 50--67}\hfill\pageref*{intervalcontents}\par")
            break
        title=ls[0].split(". ",1)[1]
        if i in (0, 7, 10, 14, 19, 25):
            group = {0:"Foundations and descent", 7:"Tensor geometry and approximation",
                     10:"The leading coefficient", 14:"Finiteness of the Tate--Shafarevich group",
                     19:"Proof of the packing theorem", 25:"Constructing the tensor model"}[i]
            part.append(r"\par\smallskip{\sffamily\bfseries\color{warm}"+group+r"\par}\nopagebreak")
        k=str(i+1)
        part.append(r"\noindent\hyperlink{p"+k+r"}{\makebox[2em][l]{\bfseries "+k+
                    r"}"+title+r"}\hfill\pageref*{ch:"+k+r"}\par")
    part.append(r"""\lead{Scope.} Named inputs are assumed locally. The general argument remains conditional.\par\endgroup""")
    return assemble(part, [(str(i+1), SHORT[i], ls) for i,ls in enumerate(chapters)])


def square_guide(chapters):
    part = [r"""\clearpage\hypertarget{squarecontents}{}\label{squarecontents}
\pdfbookmark[1]{Arithmetic squares}{squarecontents.top}
\renewcommand{\running}{Arithmetic squares}
{\sffamily\bfseries\fontsize{27}{31}\selectfont Two constructions of a square\par}
\medskip
Start with the example in Section 36.1. Can you recover the two summands
from the number of sections at each width? Then read the first two chapters
for the degree and exactness rules.\par
\begingroup\setlength{\parskip}{3pt}\fontsize{11.7}{15.2}\selectfont"""]
    for k, _, ls in chapters:
        if not 34 <= int(k) <= 49:
            continue
        if k in ("34", "40", "43", "49"):
            title = {"34": "From horizontal sections to vertical flags",
                     "40": "Rebuilding the square after taking quotients",
                     "43": "Constructing a first model from arithmetic data",
                     "49": "Independent calculation and inverse problem"}[k]
            part.append(r"\par\medskip{\sffamily\bfseries\color{warm}"+title+r"\par}\nopagebreak")
        title = ls[0].split(". ", 1)[1]
        part.append(r"\noindent\hyperlink{p"+k+r"}{\makebox[2em][l]{\bfseries "+k+
                    r"}"+title+r"}\hfill\pageref*{ch:"+k+r"}\par")
    part.append(r"""\endgroup\bigskip
\lead{A reconstruction test.} Close the book after Chapter 42.
Explain how two different constructions of a reduction come to define the
same subobject. After Chapter 47 explain why a formula for the length of
a kernel does not locate that kernel in the flag.\par
\lead{Scope.} Chapters 34--42 return to Section 27.1.
Chapters 43--48 return to Section 33.1. Read Section 43.1 for the earlier
arithmetic estimates assumed here. The full strong BSD argument remains
conditional in this book.\par""")
    return part


def interval_guide(chapters):
    part = [r"""\clearpage\hypertarget{intervalcontents}{}\label{intervalcontents}
\pdfbookmark[1]{Intervals and local indices}{intervalcontents.top}
\renewcommand{\running}{Intervals and local indices}
{\sffamily\bfseries\fontsize{27}{31}\selectfont One interval for every test\par}
\medskip
Section 43.1 assumed a choice of intervals and estimates at the ramified
primes. These chapters reconstruct both from earlier inputs. Begin with
the two-row game in Section 50.1 or the two-branch experiment in Section 67.1.\par
\begingroup\setlength{\parskip}{3pt}\fontsize{11.5}{15.0}\selectfont"""]
    headings = {"50": "From one witness to a whole family",
                "55": "A single square and its flag laws",
                "60": "Ramification and the cost of a subquotient",
                "67": "Independent calculation"}
    for k, _, ls in chapters:
        if not 50 <= int(k) <= 67:
            continue
        if k in headings:
            part.append(r"\par\medskip{\sffamily\bfseries\color{warm}"+headings[k]+r"\par}\nopagebreak")
        title = ls[0].split(". ", 1)[1]
        part.append(r"\noindent\hyperlink{p"+k+r"}{\makebox[2em][l]{\bfseries "+k+
                    r"}"+title+r"}\hfill\pageref*{ch:"+k+r"}\par")
    part.append(r"""\endgroup\bigskip
\lead{Two optimization problems.} Sections 63.3 and 64.4 develop
finite refinements. Compare the least possible worst displacement
with the least possible total displacement. Explain why the second
quantity can enter an arithmetic degree bound.\par
\lead{Scope.} The arithmetic comparison depends on the inputs listed in
Section 50.4. The Lean excerpts prove selected finite steps.\par""")
    return part


def assemble(part, chapters):
    for k, short, ls in chapters:
        if k == "34":
            part.extend(square_guide(chapters))
        elif k == "50":
            part.extend(interval_guide(chapters))
        title=ls[0].split(". ",1)[1]
        part.append(r"\unit{"+k+"}{"+short+"}{"+title+r"}\label{ch:"+k+"}")
        mode=None
        for line in ls[1:]:
            if line=="```":
                if mode=="lean":
                    part.append(seminar.listing(code).replace("11.0}{13.0","9.6}{11.8"))
                else:
                    part.append(r"\]")
                mode=None
            elif mode=="math":
                part.append(line)
            elif mode=="lean":
                code.append(line)
            elif line=="```lean":
                mode="lean"
                code=[]
            elif line=="```math":
                mode="math"
                part.append(r"\[")
            elif line.endswith("](Coefficient-envelopes.svg)"):
                part.append(r"\par\medskip\noindent\includegraphics[width=\linewidth]{envelopes.pdf}\par")
            elif line.endswith("](Thresholds.svg)"):
                part.append(r"\par\smallskip\noindent\makebox[\linewidth]{\includegraphics[width=.88\linewidth]{thresholds.pdf}}\par\nopagebreak")
            elif line.startswith("## "):
                num,heading=line[3:].split(" ",1)
                if num in ("M.2","M.8","14.2"):
                    part.append(r"\clearpage")
                part.append(r"\par\penalty-150\vspace{5pt}\pdfbookmark[2]{"+num+" "+heading+
                            r"}{sec"+num+r"}\subhead{"+num+r"\quad "+seminar.inline(heading)+"}")
            else:
                line=line.replace("](../../lean/","]("+URL+"lean/")
                line=line.replace("](../trials/","]("+URL+"textbook/trials/")
                part.append(seminar.inline(line))
        if mode:
            raise ValueError("Open display at end of "+k)
    return "\n".join(part+[r"\end{document}"])


def method_reader():
    """Build a closed reading packet. The problem and key are distributed separately."""
    header=preamble().replace("Tensor Geometry and Strong BSD", METHOD_TITLE)
    header=header.replace(r"\quad\color{pale}/\quad\hyperlink{p7}{Sources}", "")
    part=[header,r"""\hypertarget{contents}{}\pdfbookmark[1]{Contents}{contents.top}
\renewcommand{\running}{Study guide}
{\sffamily\bfseries\fontsize{28}{32}\selectfont How to use these notes\par}
\medskip
These four chapters keep their original numbering. The last chapter is a new
laboratory. Work offline for this exercise. External links and references to
solutions in other chapters have been removed. The examples assume linear
algebra, probability, number fields and complex analysis.\par\medskip
\chapterline{1}{What a tensor remembers}{Which ways of counting can respect two operations at once?}
\chapterline{2}{Rank under two kinds of error}{When can independent choices be replaced by one common law?}
\chapterline{8}{Moving tensors and reading coefficients}{Derive convexity and extract the local cost of an integer matrix.}
\chapterline{9}{One global tensor from local estimates}{Design the cuts in Section 9.1 before reading the construction.}
\chapterline{M}{An analytic function from a singular matrix}{Solve the problem on the first page of M before reading the proof.}
\medskip\lead{For each proof.} Write down the obstacle that made the next definition
useful. Remove one hypothesis, and exhibit an example where the claimed step fails.
Distinguish a counterexample to a step from one to the theorem.\par
\lead{For the last problem.} Give separate arguments for the analytic identification
and the integral calculation. List every input needed to connect them.
When you finish, retain your written derivations and record any help received.\par
\lead{Sources.} Independent teaching notes based in part on the simultaneous
comparison manuscript in OpenAI's mathematics repository, revision 0364b3e,
and standard algebra and complex analysis. The last laboratory is an exercise
developed for this edition. Code excerpts use Lean 4.24.0.
The cover shows images of vertical lines and integer samples in the disk."""]
    chapters=[]
    for i in (0,1,7,8):
        lines=(HERE/(FILES[i]+".md")).read_text(encoding="utf8").splitlines()
        chapters.append((str(i+1), SHORT[i], lines))
    lab=(HERE.parent/"trials"/"Matrix.md").read_text(encoding="utf8").splitlines()
    chapters.append(("M","A singular matrix",lab))
    cleaned=[]
    for k,short,lines in chapters:
        body=[]
        for line in lines:
            if line.startswith("## 8.18 "):
                break
            if line.startswith(("**A link to Chapter 3.", "**Sources.")):
                continue
            line=line.replace(" Solutions are in Chapter 6.", "")
            line=line.replace("In Chapter 3 a common denominator", "In M.2 a common denominator")
            line=line.replace(" No output of this chapter alone supplies the central volume input of Chapter 5.", "")
            if not line.endswith("](Coefficient-envelopes.svg)"):
                line=re.sub(r"\[([^\]]+)\]\((?:https://|\.\./)[^)]+\)",r"\1",line)
            body.append(line)
        cleaned.append((k,short,body))
    tex=assemble(part,cleaned)
    for token in (r"\href{", "https://", "BSD", "elliptic curve", "Chapter 10"):
        if token.lower() in tex.lower():
            raise ValueError("Check methods edition for unintended reference: "+token)
    return tex


if __name__=="__main__":
    verify.sources()
    methods="--methods" in sys.argv[1:]
    args=[arg for arg in sys.argv[1:] if arg!="--methods"]
    dest=Path(args[0] if args else ("Tensor-Methods.pdf" if methods else OUT)).resolve()
    dest.parent.mkdir(parents=True,exist_ok=True)
    with TemporaryDirectory() as temp:
        directory=Path(temp)
        cover(directory/"cover.pdf", methods)
        envelopes.pdf(directory/"envelopes.pdf")
        if not methods:
            envelopes.pdf(directory/"thresholds.pdf", envelopes.thresholds)
        (directory/"text.tex").write_text(method_reader() if methods else render(),encoding="utf8")
        subprocess.run(["tectonic","--keep-logs","text.tex"],cwd=directory,check=True)
        shutil.copyfile(directory/"text.pdf",dest)
        print(dest)
