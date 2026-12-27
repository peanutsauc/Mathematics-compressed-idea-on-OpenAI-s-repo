"""Build the seminar PDF from Book.md using Python 3.10+, reportlab and Tectonic."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import math
import re
import shutil
import sys
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor

HERE = Path(__file__).resolve().parent
OUT = "Tensor-Geometry-and-Arithmetic-Cohomology.pdf"
TITLES = ["Study guide", "Geometry of shared indices", "Finite places and height",
          "Simultaneous measurements", "Arithmetic sections", "Spectral lengths",
          "Comparison and volume", "The rank argument", "The leading coefficient"]


def cover(path):
    c = canvas.Canvas(str(path), pagesize=(612, 792))
    def color(v):
        c.setFillColor(HexColor(v))
    def line(a, b, col, w=1):
        c.setStrokeColor(HexColor(col))
        c.setLineWidth(w)
        c.line(*a, *b)
    def label(x, y, txt, size, face, col):
        color(col)
        c.setFont(face, size)
        c.drawString(x, y, txt)
    paper, sea, sun = "#FAFAF4", "#79DDC8", "#FFC784"
    color("#10283A")
    c.rect(0, 0, 612, 792, fill=1, stroke=0)
    line((53,727),(559,727),"#427077",0.6)
    label(53,744,"GRADUATE  SEMINAR     /     NUMBER THEORY",10,"Helvetica-Bold",sea)
    label(466,744,"VOLUME   01",10,"Helvetica-Bold",sea)
    for i,s in enumerate(["Tensor Geometry", "and Arithmetic", "Cohomology"]):
        label(50,651-i*62,s,61,"Times-Roman",paper)
    label(54,473,"From shared indices to the Birch and Swinnerton-Dyer formula",15,"Helvetica",sea)
    # Rotated orthogonal projections of a fixed triangle.
    points=[(211,199),(446,238),(272,394)]
    center=(306,286)
    for j in range(43):
        a=j*math.pi/43
        u=(math.cos(a),math.sin(a))
        t=[(x-center[0])*u[0]+(y-center[1])*u[1] for x,y in points]
        def pt(x):
            return (center[0]+x*u[0],center[1]+x*u[1])
        line(pt(min(t)),pt(max(t)),"#346368",.65)
        color(sea)
        for v in (min(t),max(t)):
            c.circle(*pt(v),1.15,fill=1,stroke=0)
    for i,p in enumerate(points):
        line(p,points[(i+1)%3],sun,1.5)
    for p in points:
        color(sun)
        c.circle(*p,4,fill=1,stroke=0)
    line((53,107),(559,107),"#427077",0.6)
    label(53,76,"EIGHT SEMINARS     /     PROOFS IN LEAN 4",10,"Helvetica-Bold",paper)
    label(53,53,"24 Lean lessons with worked examples and an oral examination",10,"Helvetica",sea)
    label(475,76,"DEC  2026",10,"Helvetica-Bold",paper)
    c.showPage()
    c.save()


HEADER = r"""
\documentclass[11pt,letterpaper]{article}
\usepackage[letterpaper,left=0.98in,right=0.98in,top=0.97in,bottom=1.02in,headheight=16pt,headsep=18pt,footskip=30pt]{geometry}
\usepackage{amsmath,amssymb,graphicx,fontspec,xcolor,hyperref,booktabs,fancyhdr,tikz}
\definecolor{ink}{HTML}{152D40}
\definecolor{jade}{HTML}{00695E}
\definecolor{warm}{HTML}{964909}
\definecolor{muted}{HTML}{476071}
\definecolor{pale}{HTML}{B2D0CA}
\hypersetup{colorlinks=true,linkcolor=jade,urlcolor=jade,pdftitle={Tensor Geometry and Arithmetic Cohomology},pdfauthor={Independent graduate seminar},bookmarksopen=true}
\setlength{\parindent}{0pt}\setlength{\parskip}{6pt}
\pagestyle{fancy}\fancyhf{}
\newcommand{\running}{}
\newcommand{\paired}{}
\fancyfoot[C]{\small\sffamily\paired}
\fancyhead[L]{\sffamily\small\color{muted}Tensor Geometry and Arithmetic Cohomology}
\fancyhead[R]{\sffamily\small\color{jade}\running}
\fancyfoot[L]{\sffamily\small\hyperlink{p0.2}{Seminar map}\quad\color{pale}/\quad\hyperlink{pR.1}{Sources}}
\fancyfoot[R]{\sffamily\large\bfseries\color{ink}\thepage}
\renewcommand{\headrule}{\hbox to\headwidth{\color{pale}\leaders\hrule height 0.45pt\hfill}}
\renewcommand{\footrulewidth}{0pt}
\newcommand{\unit}[3]{\clearpage\renewcommand{\running}{#2}
\hypertarget{p#1}{}\pdfbookmark[1]{#1\space #3}{b#1}
{\sffamily\bfseries\large\color{warm}#1}\par\vspace{-1pt}
{\sffamily\bfseries\fontsize{23}{26}\selectfont\color{ink}#3\par}\vspace{4pt}}
\newcommand{\subhead}[1]{\par\vspace{3pt}{\sffamily\large\bfseries\color{jade}#1}\par\nobreak}
\newcommand{\lead}[1]{{\sffamily\bfseries\color{jade}#1}}
\newcommand{\sources}[1]{\par\vfill\noindent{\color{pale}\rule{\linewidth}{0.55pt}}\par
{\small\sffamily\raggedright\color{muted}#1\par}}
\raggedbottom\emergencystretch=1.2em
\begin{document}
\thispagestyle{empty}\noindent\begin{tikzpicture}[remember picture,overlay]
\node[inner sep=0] at (current page.center){\includegraphics[width=\paperwidth,height=\paperheight]{cover.pdf}};
\end{tikzpicture}\null\clearpage
\color{ink}\fontsize{11.6}{15.3}\selectfont
\setlength{\abovedisplayskip}{6pt}\setlength{\belowdisplayskip}{6pt}
\setlength{\abovedisplayshortskip}{4pt}\setlength{\belowdisplayshortskip}{5pt}
"""

def inline(s):
    def convert(t):
        if t.startswith("$"):
            return "$"+t[2:-2]+"$"
        if t.startswith("**"):
            return r"\lead{"+inline(t[2:-2])+"}"
        if t.startswith("["):
            label, link=t[1:-1].split("](",1)
            prefix=r"\hyperlink{" if link.startswith("#p") else r"\href{"
            if link.startswith("#p"):
                link=link[1:]
            elif not link.startswith("https:"):
                root="https://github.com/peanutsauc/Mathematics-compressed-idea-on-OpenAI-s-repo/blob/main/"
                link=root+link[3:] if link.startswith("../") else root+"textbook/"+link
            return prefix+link.replace("#",r"\#")+"}{"+inline(label)+"}"
        if t.startswith("`"):
            return r"\texttt{"+inline(t[1:-1])+"}"
        return re.sub(r'([&%#_])',r'\\\1',t)
    return ''.join(convert(t) for t in re.split(r'(\$`[^`]+`\$|\*\*.*?\*\*|\[[^\]]+\]\([^)]+\)|`[^`]*`)',s) if t)



# Keep the mathematical text in Book.md. The drawings restate selected examples.
FIGURES = {
    "1.2": r"""
\begin{center}\begin{tikzpicture}[x=1pt,y=1pt,font=\small]
\fill[jade!9] (0,16)--(52,60)--(135,30)--cycle;
\draw[ink,thick] (0,16)--(52,60)--(135,30)--cycle;
\foreach \a/\b in {0/16,52/60,135/30}{
 \draw[muted,densely dotted] (\a,\b)--(\a,0);
 \fill[jade] (\a,\b) circle (2pt);}
\draw[muted,->] (-12,0)--(155,0) node[right] {$u$};
\draw[warm,line width=2pt] (0,0)--(135,0);
\node[anchor=west,jade] at (198,43) {\sffamily Projected boundary};
\node[anchor=west] at (198,23) {outward \ $0\to52\to135$};
\node[anchor=west] at (198,5) {return \ $135\to0$};
\end{tikzpicture}\end{center}
""",
    "4.2": r"""
\begin{center}\begin{tikzpicture}[x=1pt,y=1pt,font=\small]
\foreach \a in {0,137,274}{
 \begin{scope}[shift={(\a,0)}]
 \foreach \x/\y/\z in {0/0/1,1/0/x,2/0/x^2,0/1/y,1/1/xy,2/1/x^2y,0/2/y^2,1/2/xy^2,2/2/x^2y^2}{
 \node[muted] at (32*\x,20*\y) {$\z$};}
 \ifnum\a=0
  \draw[jade,thick,rounded corners=3pt] (-15,-9) rectangle (47,9);
  \node at (32,-23) {modulo $(x^2,y)$};
 \else\ifnum\a=137
  \draw[jade,thick,rounded corners=3pt] (-15,-9) rectangle (15,29);
  \node at (32,-23) {modulo $(x,y^2)$};
 \else
  \draw[warm,thick,rounded corners=3pt] (-15,-9)--(47,-9)--(47,9)--(15,9)--(15,29)--(-15,29)--cycle;
  \node at (32,-23) {tested by either};
 \fi\fi
 \end{scope}}
\end{tikzpicture}\end{center}
""",
    "5.3": r"""
\begin{center}\begin{tikzpicture}[x=1pt,y=1pt,font=\small]
\foreach \a in {0,214}{
 \begin{scope}[shift={(\a,0)}]
 \draw[jade,thick] (0,0)--(57,34)--(114,0);
 \ifnum\a=214
  \draw[warm,very thick] (114,0)--(0,0);
  \node[warm] at (57,-20) {cycle \ $\cdot$ \ two orientations};
 \else
  \node[jade] at (57,-20) {path \ $\cdot$ \ matchings suffice};
 \fi
 \foreach \x/\y/\i in {0/0/1,57/34/2,114/0/3}
   \node[circle,draw=ink,fill=white,minimum size=16pt,inner sep=1pt] at (\x,\y) {$\i$};
 \end{scope}}
\end{tikzpicture}\end{center}
""",
    "6.3": r"""
\begin{center}\begin{tikzpicture}[x=1pt,y=1pt,font=\small]
\foreach \a/\s in {0/12,207/78}{
 \begin{scope}[shift={(\a,0)}]
 \fill[jade!9] (0,0)--(66,0)--(66+\s,-46)--(\s,-46)--cycle;
 \draw[muted,densely dotted] (66,0)--(66+\s,-46)--(\s,-46);
 \draw[jade,->,thick] (0,0)--(66,0) node[midway,above] {$U$};
 \draw[warm,->,thick] (0,0)--(\s,-46);
 \ifnum\a=0
  \node[warm] at (-7,-25) {$V$};
 \else
  \node[warm] at (9,-32) {$V+U$};
 \fi
 \end{scope}}
\node[jade] at (140,-24) {same area};
\end{tikzpicture}\end{center}
"""
}


# Display the same Unicode tokens as the runnable source. Use mathematical
# glyphs where Latin Modern Mono has no corresponding Unicode character.
SYMBOLS = dict(zip("→¬∃∀⟨⟩∈∣≤·∧↔×←≠↑",
    r"\to \neg \exists \forall \langle \rangle \in \mid \le \cdot \wedge \leftrightarrow \times \leftarrow \ne \uparrow".split()))


def listing(lines):
    def char(c):
        if c in SYMBOLS:
            return r"\ensuremath{" + SYMBOLS[c] + "}"
        if c in "_{}%&#$":
            return "\\" + c
        if c == "^":
            return r"\textasciicircum{}"
        if c == " ":
            return r"\ "
        return c

    def typeset(s):
        parts = re.split(r"(\b(?:theorem|def|example|by|have|intro|exact|induction|rw|simp|grind|omega|decide)\b)", s)
        return "".join(r"{\color{jade}\bfseries " + t + "}" if i % 2 else
                       "".join(char(c) for c in t) for i,t in enumerate(parts))

    code = [r"\par\begingroup\setlength{\fboxsep}{8pt}\noindent",
            r"\colorbox{jade!5}{\vbox{\hsize=\dimexpr\linewidth-16pt\relax",
            r"\ttfamily\fontsize{11.0}{13.0}\selectfont\color{ink}"]
    for line in lines:
        code.append(r"\hbox to \hsize{\strut " + typeset(line) + r"\hfil}" if line else r"\vskip4pt")
    return "\n".join(code + [r"}}\endgroup\par"])


def convert(text):
    result=[HEADER]
    mathmode=False
    listing_lines = None
    num = None
    for line in text.splitlines():
        if listing_lines is not None:
            if line == "```":
                result.append(listing(listing_lines))
                listing_lines = None
            else:
                listing_lines.append(line)
            continue
        if line == "```lean":
            listing_lines = []
            continue
        if line.startswith("# ") or line.startswith("<!--"):
            continue
        if line=="```math":
            result.append(r"\[")
            mathmode=True
        elif line=="```":
            result.append(r"\]")
            mathmode=False
        elif mathmode:
            result.append(line)
        elif line.startswith("## "):
            num,title=line[3:].split(" ",1)
            k=num.split(".")[0]
            family=TITLES[int(k)] if k.isnumeric() else {"E":"Oral examination","K":"Solutions","R":"Source guide"}[k]
            result.append(r"\unit{"+num+"}{"+family+"}{"+inline(title)+"}")
            result.append(r"\fontsize{11.6}{15.3}\selectfont")
            target = r"\hyperlink{pL"+num+r"}{Lean "+num+r"}" if k in "12345678" else ""
            result.append(r"\renewcommand{\paired}{"+target+r"}")
            if num in FIGURES:
                result.append(FIGURES[num])
        elif num == "0.2" and re.match(r"^\*\*[1-8]\.", line):
            _, label, rest = line.split("**", 2)
            result.append(r"\hyperlink{p"+label[0]+".1}{"+inline("**"+label+"**")+"}"+inline(rest))
        elif line.startswith("### Lean "):
            section, title = line[len("### Lean "):].split(" / ", 1)
            if section != num:
                raise ValueError(f"Lesson {num} has Lean section {section}")
            result.append(r"\unit{L"+num+r"}{Lean 4  /  "+family+r"}{"+inline(title)+"}")
            result.append(r"\renewcommand{\paired}{\hyperlink{p"+num+r"}{Section "+num+r"}}")
            result.append(r"\fontsize{11.5}{14.9}\selectfont")
        elif line.startswith("### "):
            heading = inline(line[4:])
            if line.startswith("### Exercises "):
                heading = r"\hyperlink{pK."+num[0]+"}{"+heading+"}"
            result.append(r"\subhead{"+heading+"}")
        elif line.startswith("> "):
            result.append(r"\sources{"+inline(line[2:])+"}")
        else:
            result.append(inline(line))
    return "\n".join(result+[r"\end{document}"])


if __name__=="__main__":
    dest=Path(sys.argv[1] if len(sys.argv)>1 else OUT).resolve()
    dest.parent.mkdir(parents=True,exist_ok=True)
    with TemporaryDirectory() as temp:
        path=Path(temp)
        cover(path/"cover.pdf")
        subprocess.run([sys.executable, str(HERE/"sync_lean.py")], check=True)
        body=convert((HERE/"Book.md").read_text(encoding="utf8"))
        (path/"text.tex").write_text(body,encoding="utf8")
        subprocess.run(["tectonic","--keep-logs","text.tex"],cwd=path,check=True)
        shutil.copyfile(path/"text.pdf",dest)
        print(dest)
