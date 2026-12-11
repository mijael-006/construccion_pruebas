@echo off
cd /d "%~dp0"

where git >nul 2>nul
if errorlevel 1 (
  echo Git no esta instalado. Descargalo de https://git-scm.com/download/win y vuelve a ejecutar este archivo.
  pause
  exit /b
)

for /f "delims=" %%i in ('git config --global user.name') do set GN=%%i
if "%GN%"=="" (
  set /p GN=Tu nombre para git: 
  call git config --global user.name "mijael-006"
  set /p GE=Tu correo de GitHub: 
  call git config --global user.email "m.fuentes.choque@isur.edu.pe"
)

if not exist .git git init
git add .
git commit -m "Primer commit"
git branch -M main

echo.
set URL=https://github.com/mijael-006/construccion_pruebas.git
git remote remove origin >nul 2>nul
git remote add origin %URL%
git push -u origin main

echo.
echo Listo.
pause
