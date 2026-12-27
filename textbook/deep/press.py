"""Build the proof studies with the seminar's typesetting tools. Python 3.10+."""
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

seminar.SYMBOLS.update({"≥": r"\ge", "∨": r"\vee", "▸": r"\blacktriangleright"})

FILES = ["Restrictions", "TwoErrors", "Sampling", "Descent", "Calibration",
         "Problems", "Sources", "Motion"]
SHORT = ["Tensor restrictions", "Two errors", "Sampling", "Two-descent",
         "Calibration", "Proof workshop", "Source guide", "Joint motion"]
OUT = "Tensor-Geometry-and-Strong-BSD.pdf"
URL = "https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/blob/main/"


def cover(path):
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
    for i,txt in enumerate(["Tensor Geometry", "and Strong BSD"]):
        caption(48,641-66*i,txt,"Times-Roman",64,"#FFF8E8")
    caption(52,524,"Cut ranks, harmonic sampling and the curve of conductor 389",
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
    caption(52,83,"FROM A TENSOR MINOR TO A LEADING COEFFICIENT",
            "Helvetica-Bold",11,"#FFF8E8")
    caption(52,59,"Independent exposition   /   Worked proofs and Lean 4 exercises")
    c.save()


def render():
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
    part=[header,r"""\hypertarget{contents}{}\pdfbookmark[1]{Contents}{contents.top}
\renewcommand{\running}{Reading paths}
{\sffamily\bfseries\fontsize{29}{33}\selectfont Two routes through the proofs\par}
\medskip
Read Chapters 1, 2 and 8 for the tensor route, from cut ranks to joint
convexity and coefficient extraction. For the elliptic route, begin with
the three ranks of Chapter 4 and the analytic argument of Chapter 3.
Chapter 5 brings them together at the curve of conductor 389.\par\medskip"""]
    descriptions=[
        "Restriction maps, compactness, transport and a divergence identity.",
        "Two errors, the height inequality and simultaneous local laws.",
        "From regularity of a wedge to a uniqueness theorem on a curved domain.",
        "A complete calculation of three 2-Selmer groups using one cubic field.",
        "Two calibrations and the remaining volume comparison.",
        "Exercises, worked solutions and annotated extracts from the Lean file.",
        "Source locations and imported inputs for Chapters 1 through 6.",
        "Joint convexity, first-order loss and the weighted Gauss extension."]
    chapters = [(HERE/(f+".md")).read_text(encoding="utf8").splitlines() for f in FILES]
    for i,ls in enumerate(chapters):
        title=ls[0].split(". ",1)[1]
        part.append(r"\chapterline{"+str(i+1)+"}{"+title+"}{"+descriptions[i]+"}")
    part.append(r"""\medskip\lead{Prerequisites.} Chapters 1 and 2 use linear algebra and probability.
The field tower uses weak convergence of measures. Chapter 3 uses local rings,
harmonic functions and basic complex analysis. Chapter 4 assumes a first
course in number fields and elliptic curves. The more specialized prerequisites
are listed where used.\par
\lead{Proof conventions.} A labeled input is assumed at the stated step.
A calculation in the text proves the result in its stated setting.
Lean checks the precise statements in the accompanying modules.
The cover shows vertical lines under the Cayley transform and the images of
positive integer samples.""")
    for i,ls in enumerate(chapters):
        k=str(i+1)
        title=ls[0].split(". ",1)[1]
        part.append(r"\unit{"+k+"}{"+SHORT[i]+"}{"+title+r"}\label{ch:"+k+"}")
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
                part.append(r"\par\penalty-150\vspace{5pt}\pdfbookmark[2]{"+num+" "+heading+
                            r"}{sec"+num+r"}\subhead{"+num+r"\quad "+seminar.inline(heading)+"}")
            else:
                line=line.replace("](../../lean/","]("+URL+"lean/")
                part.append(seminar.inline(line))
        if mode:
            raise ValueError("Open display at end of "+FILES[i])
    return "\n".join(part+[r"\end{document}"])


if __name__=="__main__":
    verify.sources()
    dest=Path(sys.argv[1] if len(sys.argv)>1 else OUT).resolve()
    dest.parent.mkdir(parents=True,exist_ok=True)
    with TemporaryDirectory() as temp:
        directory=Path(temp)
        cover(directory/"cover.pdf")
        envelopes.pdf(directory/"envelopes.pdf")
        (directory/"text.tex").write_text(render(),encoding="utf8")
        subprocess.run(["tectonic","--keep-logs","text.tex"],cwd=directory,check=True)
        shutil.copyfile(directory/"text.pdf",dest)
        print(dest)
