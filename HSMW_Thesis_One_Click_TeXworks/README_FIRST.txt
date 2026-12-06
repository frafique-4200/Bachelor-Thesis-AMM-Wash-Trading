READ THIS FIRST -- THESIS TEX FINAL (HSMW)
===========================================

This ZIP contains the last approved v11 thesis source, with the 11
previously corrected citation links and the same internship-style
chapter/section hierarchy. Only comments were added to the .tex file.

WHY YOUR OLDER TeXworks PDF WAS BROKEN
-----------------------------------
A single pdfLaTeX pass is NOT enough for this project. After just one pass,
the template's TikZ-positioned HSMW logo can be shifted off the right edge;
the table of contents and the lists of figures/tables are empty; cross-
references show ??; and citations show [ref6] instead of [6]. This is the
EXPECTED appearance of an incomplete build, not missing thesis content.

METHOD A -- THE EASIEST, NO SETTINGS TO CHANGE (Windows)
-------------------------------------------------------
1. Extract the ENTIRE ZIP to a normal folder (do not run from inside ZIP).
2. Double-click 01_BUILD_MY_THESIS.bat in that folder.
3. The script does a clean FULL build:
      pdfLaTeX -> Biber -> pdfLaTeX -> pdfLaTeX
4. On success it opens thesis_tex_final.pdf automatically.
5. To edit your text, open thesis_tex_final.tex in TeXworks. After saving,
   double-click 01_BUILD_MY_THESIS.bat again to refresh the final PDF.

IMPORTANT: Running only the green pdfLaTeX button in TeXworks after this
will overwrite the complete PDF with an unfinished first-pass version.
Instead use the .bat file or configure the one-click TeXworks tool below.

METHOD B -- ONE GREEN BUTTON IN TeXworks (RECOMMENDED FOR DAILY EDITING)
---------------------------------------------------------------------
This uses 'latexmk' to run pdfLaTeX and Biber automatically. Requires the
latexmk tool installed in MiKTeX or TeX Live. MiKTeX may also require Perl.

  Edit > Preferences > Typesetting > Processing tools > (+)
  Name:    Thesis complete build (latexmk)
  Program: latexmk
  Arguments (add EACH as a separate line IN THIS ORDER):
      -pdf
      -bibtex
      -interaction=nonstopmode
      -halt-on-error
      -synctex=1
      $fullname
  [x] View PDF after running

Click OK twice, choose 'Thesis complete build (latexmk)' from the dropdown
near the green Typeset arrow, and press the green arrow ONCE. The tool runs
all passes by itself. Choose this tool each time you compile; do not switch
back to pdfLaTeX alone.

If TeXworks cannot find latexmk, use Method A. You can also set up TeXworks
to call build_pdf.bat directly:
  Name: Thesis full build (batch)
  Program: cmd.exe
  Arguments (each separate line):
      /c
      "$directory\build_pdf.bat"
  [x] View PDF after running

REQUIRED FILES
--------------
- thesis_tex_final.tex : Main source document (open in TeXworks)
- references.bib      : 18 BibLaTeX bibliography records
- hsmw-thesis.cls     : Hochschule Mittweida university document class
- media/              : Four thesis figures
- build_pdf.bat       : Full compilation procedure (for TeXworks integration)
- 01_BUILD_MY_THESIS.bat : Easiest one-double-click build on Windows
- verified_compiled_thesis.pdf : Example of the CORRECT output

Do not rename just the main .tex file: any rename must also update the .bat
script and Biber base name consistently. The currently expected name is
thesis_tex_final.tex.

NOTES
-----
- The metadata (submission date, faculty and examiners) and AI disclosure
  come from the author's previously supplied .tex file; verify before
  submission. The research content has not been rewritten.
- The university class automatically creates a table of contents, list of
  figures, list of tables and an authorship declaration.
- Clickable citation numbers are visually blue and link to their entries.
- If the build fails, the .bat file reports which build_step*.log to inspect.
