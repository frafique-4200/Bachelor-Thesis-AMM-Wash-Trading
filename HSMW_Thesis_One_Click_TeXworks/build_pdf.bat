@echo off
setlocal EnableExtensions
cd /d "%~dp0"
set "ROOT=thesis_tex_final"
set "LATEXOPTS=-interaction=nonstopmode -halt-on-error -file-line-error -synctex=1"
echo ============================================================
echo Hochschule Mittweida thesis: COMPLETE PDF BUILD
 echo pdfLaTeX  -^>  Biber  -^>  pdfLaTeX  -^>  pdfLaTeX
 echo ============================================================
where pdflatex >nul 2>nul
if errorlevel 1 goto missing_pdflatex
where biber >nul 2>nul
if errorlevel 1 goto missing_biber
if not exist "%ROOT%.tex" goto missing_tex
if not exist "references.bib" goto missing_bib
if not exist "hsmw-thesis.cls" goto missing_class

rem Old auxiliary files can contain partially written bookmarks.
rem Removing them forces a clean, complete rebuild without changing source.
for %%E in (aux out toc lof lot bcf bbl blg run.xml synctex.gz) do (
    if exist "%ROOT%.%%E" del /q "%ROOT%.%%E" >nul 2>nul
)

echo.
echo [1/4] Running pdfLaTeX ...
pdflatex %LATEXOPTS% "%ROOT%.tex" >"build_step1_pdflatex.log" 2>&1
if errorlevel 1 goto fail_latex1
echo [2/4] Running Biber on references.bib ...
biber "%ROOT%" >"build_step2_biber.log" 2>&1
if errorlevel 1 goto fail_biber
echo [3/4] Running pdfLaTeX ...
pdflatex %LATEXOPTS% "%ROOT%.tex" >"build_step3_pdflatex.log" 2>&1
if errorlevel 1 goto fail_latex3
echo [4/4] Running pdfLaTeX ...
pdflatex %LATEXOPTS% "%ROOT%.tex" >"build_step4_pdflatex.log" 2>&1
if errorlevel 1 goto fail_latex4

if not exist "%ROOT%.pdf" goto fail_output
if not exist "%ROOT%.toc" goto fail_output
if not exist "%ROOT%.lof" goto fail_output
if not exist "%ROOT%.lot" goto fail_output
if not exist "%ROOT%.bbl" goto fail_output

echo.
echo ============================================================
echo SUCCESS: thesis_tex_final.pdf is ready.
echo The logo, contents, figures, tables and references have been built.
echo ============================================================
exit /b 0

:missing_pdflatex
echo ERROR: pdfLaTeX is not on your Windows PATH. Check MiKTeX/TeX Live.
exit /b 1
:missing_biber
echo ERROR: Biber is not on your Windows PATH. Install/enable Biber.
exit /b 1
:missing_tex
echo ERROR: thesis_tex_final.tex is missing from this folder.
exit /b 1
:missing_bib
echo ERROR: references.bib is missing from this folder.
exit /b 1
:missing_class
echo ERROR: hsmw-thesis.cls is missing from this folder.
exit /b 1
:fail_latex1
echo ERROR: First pdfLaTeX failed. Read build_step1_pdflatex.log
exit /b 1
:fail_biber
echo ERROR: Biber failed. Read build_step2_biber.log
exit /b 1
:fail_latex3
echo ERROR: Third step pdfLaTeX failed. Read build_step3_pdflatex.log
exit /b 1
:fail_latex4
echo ERROR: Fourth step pdfLaTeX failed. Read build_step4_pdflatex.log
exit /b 1
:fail_output
echo ERROR: An expected output file is missing. Check build logs.
exit /b 1
