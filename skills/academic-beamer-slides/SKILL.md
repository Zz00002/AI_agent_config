---
name: academic-beamer-slides
description: >-
  Minimalist academic conference LaTeX Beamer slide design system modeled on
  AFA/WFA/NBER seminars, Paul Goldsmith-Pinkham (paulgp/beamer-tips), and Pascal
  Michaillat (pmichaillat/latex-presentation). Activate whenever creating,
  redesigning, or polishing academic, finance, economics, quantitative research,
  or mentor presentation slides.
---

# Academic Conference Beamer Slides Design System

Design slides to **AFA / WFA / NBER** finance & economics seminar standards: low visual friction, generous whitespace, true serif typography, proposition-driven headings, and zero engineering clutter.

Reference compilable template: [references/beamer_preamble_template.tex](references/beamer_preamble_template.tex).

---

## 1. Narrative & Structural Architecture (The Answer First)

1. **Answer First (Slide 3 Rule)**: Immediately after Slide 1 (Title) and Slide 2 (Motivation / Empirical Puzzles), present **Research Questions & Preview of Main Findings** on Slide 3 so the audience sees the full paper in the first 3 minutes.
2. **Assertion-Evidence Frame Titles**: Every slide title must state a concrete finding or claim (e.g., *"Order Granularity: Stealth Medium Trades Outperform Retail Micro-Orders"*), never a vague label (*"More Results"*).
3. **One Idea Per Slide & Generous Whitespace**: Prefer `0.65cm` horizontal margins, open vertical spacing, two-column `\colhdr` comparisons, or at most two sub-panels `(a) / (b)` per frame. Never pack 3+ boxes onto a single slide.
4. **Main + Hyperlinked Appendix Dual Counter**:
   - Keep the main narrative tightly focused (~20–30 frames), numbered **`1 / N .. N / N`**.
   - Move derivations, sensitivity sweeps, full sub-tables, and robustness/audit checklists into a technical appendix numbered **`A1 / AK .. AK / AK`**, separated by a `[plain,noframenumbering]` divider (`\appendixmodetrue\setcounter{framenumber}{0}`).
   - Add bidirectional top-right hyperlink pills via `\setbadge{\applink{app_id}{Appendix A1: ...}}` and `\setbadge{\backlink{main_id}{Back to Main: ...}}`.

---

## 2. Typography & Color Palette

- **Engine & Class**: `16:9` aspect ratio (`\documentclass[aspectratio=169,9pt,xcolor={dvipsnames,table}]{beamer}`), compiled with **XeLaTeX** (`tectonic -C` or `xelatex`).
- **True Serif Stack**: `Noto Serif` + `Noto Serif CJK SC`, with explicit `\renewcommand{\familydefault}{\rmdefault}`, `\setbeamerfont{...}{family=\rmfamily}`, `[Ligatures=TeX]`, `\linespread{1.15}`, and explicit `\DeclareMathSizes`.
- **Restrained Okabe-Ito / NBER Palette**:
  - Structural & text: `Navy` (`#1B365D`), `Slate` (`#263238`), `Muted` (`#64748B`), `LineGray` (`#CBD5E1`), `BgLight` (`#F8FAFC`).
  - Data & highlights (use sparingly for semantic contrast): `Teal` (`#0F5C6E`, soft fill `TealSoft` `#F0F7F8`), `Royal` (`#0072B2`, soft fill `BlueSoft` `#F3F6FA`), `Amber` (`#B45309`), `Purple` (`#5B3A82`), `Crimson` (`#A62626` for negatives/refuted hypotheses only).

---

## 3. Strict Visual & Stylistic Guardrails

Run automated text/style checks (or inspect carefully) before compiling:

1. **Zero `\texttt{}`**: Never use monospace `\texttt{...}` in prose, frame titles, table cells, or plot legends.
2. **Zero Internal Lab Codes**: Never expose script/run/experiment jargon (`Probe 2C`, `Module 0`, `U1_Ind`, `D2/R9/E4`, `.csv` filenames) on slides; translate them into standard economic concepts or clean mathematical symbols.
3. **Zero Heavy Banner Boxes & Zero `\resizebox`**: Never draw dark `colbacktitle=` boxes around blocks or shrink tables with `\resizebox`. Size tables naturally via explicit column widths (`tabularx` / `L{...cm}`) and `\tabcolsep`.
4. **Subtle Inline Takeaway**: Use a single left-accent bar `\begin{takeaway}[核心结论] ... \end{takeaway}` (`boxrule=0pt, leftrule=2.0pt, colback=BgLight, colframe=Navy`) only when synthesizing a full-width slide bottom.
5. **Pure `booktabs` Tables**: Use `\toprule`, `\midrule`, `\cmidrule`, `\bottomrule` with **zero vertical lines (`|`)**. Highlight at most 1–2 key rows with `TealSoft` or `BlueSoft`.
6. **Clean `pgfplots` Charts**:
   - **Horizontal gridlines only**: `ymajorgrids=true, xmajorgrids=false, grid style={gray!18}`.
   - **Borderless legends**: `draw=none` centered above the plot or neatly inside empty plot space.
   - **Bar value labels**: Ensure sufficient `ybar` separation and `enlarge x limits` so `nodes near coords` never collide across bars.
   - **Captions below tables/plots**: End tabulars with `\par\vspace{0.10cm}` and set `\raggedright` on narrow multi-line captions.

---

## 4. XeLaTeX + CJK Technical Pitfalls (Must Avoid)

- **Never put `[label=...]` on `\begin{frame}`**: Under XeLaTeX + `xeCJK` + `pgfplots`, `[label=...]` can silently drop frames from the compiled PDF. Place `\hypertarget{anchor_id}{}` directly inside the frame body after `{Frame Title}`.
- **Never put `\insertsection` in top-edge headers**: Triggers `xdvipdfmx` `Annotation out of page boundary` warnings on hyperlinks. Define `\providecommand{\secname}{}` and put plain-text `\secname` inside `frametitle` with `\vspace*{0.22cm}` top padding.
- **Avoid `\bfseries\textsc{...}`**: Many serif fonts lack bold small caps (`TU/.../b/sc` missing warning). Use `\bfseries\MakeUppercase{...}` instead.
- **Avoid CJK/ASCII range collisions inside math**: Never write `$+3.11\text{–}+8.99$` in math mode; write `$+3.11$ 至 $+8.99$` or `$[+3.11, +8.99]$`.

---

## 5. Mandatory Build & Visual QA Workflow

1. **Compile & Check Warnings**: Run offline XeLaTeX (`tectonic -C`) and grep the log for `overfull|underfull|missing character|annotation out of page|error|warning` (ignoring benign `accessing absolute path`). Target **0 layout warnings** and verify exact page count with `pdfinfo`.
2. **Render & Visually Inspect PNGs**: Convert slides to PNG (`pdftoppm -png -r 150`) and inspect rendered pages via `read_file` to catch subtle issues LaTeX warnings miss (colliding bar labels, tight legend gaps, awkward column line-wraps, misaligned side-by-side panels). Fix and re-verify before delivering.
