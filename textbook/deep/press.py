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

seminar.SYMBOLS.update({"α": r"\alpha", "δ": r"\delta"})

seminar.SYMBOLS.update({"≥": r"\ge", "∨": r"\vee", "▸": r"\blacktriangleright"})

FILES = ["Restrictions", "TwoErrors", "Sampling", "Descent", "Calibration",
         "Problems", "Sources", "Motion", "Newton", "Discovery",
         "Anchor", "Derivative", "Central", "Isogeny"]
SHORT = ["Tensor restrictions", "Two errors", "Sampling", "Two-descent",
         "Calibration", "Proof workshop", "Source guide", "Joint motion", "Newton cuts", "Relative comparison",
         "Rank zero", "Rank one", "The central weight", "Isogenous curves"]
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
            "Cut ranks, harmonic sampling and the curve of conductor 389",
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
{\sffamily\bfseries\fontsize{29}{33}\selectfont Two routes through the proofs\par}
\begingroup\setlength{\parskip}{2.6pt}\fontsize{11.2}{14.4}\selectfont
\medskip
For tensor geometry, take Chapters 1, 2, 8 and 9. For the arithmetic route,
attempt Section 10.1 first. Read Chapters 11 and 12 for two complete examples.
Chapter 13 gives the general reduction. Test yourself in Chapter 14.\par"""]
    descriptions=[
        "Restriction maps, compactness, transport and a divergence identity.",
        "Two errors, the height inequality and simultaneous local laws.",
        "From regularity of a wedge to a uniqueness theorem on a curved domain.",
        "A complete calculation of three 2-Selmer groups using one cubic field.",
        "Two calibrations and the remaining volume comparison.",
        "Exercises, worked solutions and annotated extracts from the Lean file.",
        "Source locations and imported inputs for Chapters 1 through 6.",
        "Joint convexity, first-order loss and the weighted Gauss extension.",
        "Newton cuts, simultaneous approximation and the global height inequality.",
        "Discover the product relations, identify the missing data and test a false proof.",
        "Descend by two isogenies and prove the absolute formula for the first curve.",
        "Prove the generator, bound a derivative and handle the remaining primes.",
        "Contract the integral lines and isolate the hypotheses for an arbitrary target.",
        "Recompute the full formula on two isogenous curves, including the local indices."]
    chapters = [(HERE/(f+".md")).read_text(encoding="utf8").splitlines() for f in FILES]
    for i,ls in enumerate(chapters):
        title=ls[0].split(". ",1)[1]
        part.append(r"\chapterline{"+str(i+1)+"}{"+title+"}{"+descriptions[i]+"}")
    part.append(r"""\smallskip\lead{Scope.} A named input is assumed at that step.
The two reference curves use classical theorems. The general argument
remains conditional. Lean checks the stated parts of each calculation.\par\endgroup""")
    return assemble(part, [(str(i+1), SHORT[i], ls) for i,ls in enumerate(chapters)])


def assemble(part, chapters):
    for k, short, ls in chapters:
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
            elif line.startswith("## "):
                num,heading=line[3:].split(" ",1)
                if num in ("M.2","M.8","14.2"):
                    part.append(r"\clearpage")
                part.append(r"\par\penalty-150\vspace{5pt}\pdfbookmark[2]{"+num+" "+heading+
                            r"}{sec"+num+r"}\subhead{"+num+r"\quad "+seminar.inline(heading)+"}")
            else:
                line=line.replace("](../../lean/","]("+URL+"lean/")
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
        (directory/"text.tex").write_text(method_reader() if methods else render(),encoding="utf8")
        subprocess.run(["tectonic","--keep-logs","text.tex"],cwd=directory,check=True)
        shutil.copyfile(directory/"text.pdf",dest)
        print(dest)
