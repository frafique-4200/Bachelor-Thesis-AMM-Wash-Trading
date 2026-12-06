@echo off
setlocal
cd /d "%~dp0"
call "%~dp0build_pdf.bat"
if errorlevel 1 goto fail
start "" "%~dp0thesis_tex_final.pdf"
echo.
echo Your thesis PDF has been opened.
pause
exit /b 0
:fail
echo.
echo The thesis was NOT successfully built. The error is printed above.
echo Send the named build_step*.log file if you need help.
pause
exit /b 1
