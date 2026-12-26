@echo off
setlocal
title BLACKPINE
cd /d "%~dp0"
if exist "Jeu\BLACKPINE\BLACKPINE.exe" goto jouer

for %%K in (0 1 2 3 4 5 6 7 8) do if not exist "fichiers\v3.0%%K" goto manque

echo.
echo   Preparation du jeu, une seule fois. Compte une a deux minutes.
echo.
if exist "Jeu_prep" rmdir /s /q "Jeu_prep"
mkdir "Jeu_prep"
cd fichiers
copy /b v3.00+v3.01+v3.02+v3.03+v3.04+v3.05+v3.06+v3.07+v3.08 "..\Jeu_prep\demo.zip" >nul
cd ..
set TAILLE=0
for %%A in ("Jeu_prep\demo.zip") do set TAILLE=%%~zA
if not "%TAILLE%"=="830505733" goto rate

cd Jeu_prep
tar -xf demo.zip
if errorlevel 1 powershell -NoProfile -Command "Expand-Archive -Force demo.zip ."
del demo.zip
cd ..
if not exist "Jeu_prep\BLACKPINE\BLACKPINE.exe" goto rate
if not exist "Jeu_prep\BLACKPINE\BLACKPINE.pck" goto rate
if not exist "Jeu_prep\BLACKPINE_2\BLACKPINE_2_v3.pck" goto rate
if not exist "Jeu_prep\BLACKPINE_3\BLACKPINE_3_v3.pck" goto rate
set ESSAI=0
:renommer
ren "Jeu_prep" "Jeu" 2>nul
if exist "Jeu\BLACKPINE\BLACKPINE.exe" goto jouer
set /a ESSAI+=1
if %ESSAI% gtr 10 goto rate
ping -n 3 127.0.0.1 >nul
goto renommer

:jouer
start "" /d "%~dp0Jeu\BLACKPINE" "%~dp0Jeu\BLACKPINE\BLACKPINE.exe"
exit /b 0

:manque
echo.
echo   Il manque des fichiers.
echo   Fais un clic droit sur le zip, puis "Extraire tout", et relance JOUER.bat.
echo.
pause
exit /b 1

:rate
if exist "Jeu_prep" rmdir /s /q "Jeu_prep"
echo.
echo   La preparation a echoue. Il faut 3 Go libres sur le disque.
echo   Libere de la place ou telecharge le zip encore une fois, puis relance JOUER.bat.
echo.
pause
exit /b 1
