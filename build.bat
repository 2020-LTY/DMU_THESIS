@echo off
setlocal

cd /d "%~dp0"

set "NO_PAUSE="
if /I "%~1"=="--no-pause" set "NO_PAUSE=1"

set "TEXFILE=main.tex"
set "JOBNAME=main"
set "FALLBACK_JOBNAME=main_fresh"
set "OUTJOB=%JOBNAME%"
set "DUPLEX_SUFFIX=_duplex"
set "LATEX_OPTS=-interaction=nonstopmode -file-line-error -halt-on-error -synctex=1"
set "INCLUDE_DIRS=frontmatter chapters appendix"
set "ROOT_CLEAN_EXTS=aux bbl bcf blg fdb_latexmk fls log out run.xml toc xdv synctex.gz bbl-SAVE-ERROR"
set "INCLUDE_CLEAN_EXTS=aux"

echo [build] Working directory: %CD%

where xelatex >nul 2>nul
if errorlevel 1 goto :no_xelatex

where biber >nul 2>nul
if errorlevel 1 goto :no_biber

powershell -NoProfile -ExecutionPolicy Bypass -Command "$names=@('latexmk','xelatex','biber','bibtex'); $deadline=(Get-Date).AddSeconds(60); while ($true) { $p=Get-Process -ErrorAction SilentlyContinue | Where-Object { $names -contains $_.ProcessName }; if (-not $p) { exit 0 }; if ((Get-Date) -ge $deadline) { exit 1 }; Write-Host ('[build] Waiting for existing LaTeX process: ' + (($p | Select-Object -ExpandProperty ProcessName -Unique) -join ', ')); Start-Sleep -Seconds 2 }"
if errorlevel 1 (
  echo [build] Failed. Another LaTeX build process is still running.
  echo [build] Stop the running VS Code/LaTeX Workshop build, then run this script again.
  set "EXIT_CODE=1"
  goto :end
)

echo [build] Cleaning previous build files...
for %%J in ("%JOBNAME%" "%FALLBACK_JOBNAME%") do (
  for %%E in (%ROOT_CLEAN_EXTS%) do (
    if exist "%%~J.%%E" del /q "%%~J.%%E" >nul 2>nul
  )
)
for %%D in (%INCLUDE_DIRS%) do (
  if exist "%%D\" (
    for %%E in (%INCLUDE_CLEAN_EXTS%) do (
      del /q "%%D\*.%%E" >nul 2>nul
    )
  )
)
del /q "xelatex*.fls" >nul 2>nul

if exist "%JOBNAME%.pdf" del /q "%JOBNAME%.pdf" >nul 2>nul
if exist "%JOBNAME%.pdf" (
  echo [build] Warning. Could not replace %JOBNAME%.pdf because it is locked.
  echo [build] A fresh PDF will be written to %FALLBACK_JOBNAME%.pdf instead.
  set "OUTJOB=%FALLBACK_JOBNAME%"
  if exist "%FALLBACK_JOBNAME%.pdf" del /q "%FALLBACK_JOBNAME%.pdf" >nul 2>nul
  if exist "%FALLBACK_JOBNAME%.pdf" goto :fallback_pdf_locked
) else (
  if exist "%FALLBACK_JOBNAME%.pdf" del /q "%FALLBACK_JOBNAME%.pdf" >nul 2>nul
  if exist "%FALLBACK_JOBNAME%.pdf" (
    echo [build] Warning. Old %FALLBACK_JOBNAME%.pdf could not be deleted, but %JOBNAME%.pdf is available and will be rebuilt.
  )
)

where latexmk >nul 2>nul
if not errorlevel 1 goto :use_latexmk

echo [build] Pass 1/4: xelatex
xelatex -jobname="%OUTJOB%" %LATEX_OPTS% "%TEXFILE%"
if errorlevel 1 goto :fail

echo [build] Pass 2/4: biber
biber "%OUTJOB%"
if errorlevel 1 goto :fail

echo [build] Pass 3/4: xelatex
xelatex -jobname="%OUTJOB%" %LATEX_OPTS% "%TEXFILE%"
if errorlevel 1 goto :fail

echo [build] Pass 4/4: xelatex
xelatex -jobname="%OUTJOB%" %LATEX_OPTS% "%TEXFILE%"
if errorlevel 1 goto :fail
goto :done

:use_latexmk
echo [build] Using latexmk with XeLaTeX + Biber
latexmk -g -jobname="%OUTJOB%" -xelatex %LATEX_OPTS% "%TEXFILE%"
if errorlevel 1 goto :fail

:done

if not exist "%OUTJOB%.pdf" goto :fail
for %%F in ("%OUTJOB%.pdf") do (
  if %%~zF LEQ 0 goto :fail
)

set "DUPLEX_PDF=%OUTJOB%%DUPLEX_SUFFIX%.pdf"
if exist "%DUPLEX_PDF%" del /q "%DUPLEX_PDF%" >nul 2>nul
if exist "%DUPLEX_PDF%" goto :duplex_pdf_locked

echo [build] Creating duplex print PDF: %DUPLEX_PDF%
python "tools\make_duplex_pdf.py" --input "%OUTJOB%.pdf" --output "%DUPLEX_PDF%"
if errorlevel 1 goto :fail

echo [build] Success. Output files: %OUTJOB%.pdf, %DUPLEX_PDF%
if /I not "%OUTJOB%"=="%JOBNAME%" (
  echo [build] Close the PDF viewer that is locking %JOBNAME%.pdf, then rerun this script to update %JOBNAME%.pdf.
)
set "EXIT_CODE=0"
goto :end

:no_xelatex
echo [build] Failed. xelatex was not found in PATH.
set "EXIT_CODE=1"
goto :end

:no_biber
echo [build] Failed. biber was not found in PATH.
set "EXIT_CODE=1"
goto :end

:fallback_pdf_locked
echo [build] Failed. Could not delete the old %FALLBACK_JOBNAME%.pdf.
echo [build] Please close any PDF viewer that may be locking the file, then run this script again.
set "EXIT_CODE=1"
goto :end

:duplex_pdf_locked
echo [build] Failed. Could not delete the old %DUPLEX_PDF%.
echo [build] Please close any PDF viewer that may be locking the file, then run this script again.
set "EXIT_CODE=1"
goto :end

:fail
echo [build] Failed. Please check the messages above.
set "EXIT_CODE=1"
goto :end

:end
if not defined NO_PAUSE pause
exit /b %EXIT_CODE%
