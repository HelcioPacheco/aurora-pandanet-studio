@echo off
setlocal
cd /d "%~dp0"
title Aurora Pandanet Studio

rem --- KataGo b18 network (not included in the GitHub repository) ---
set "NET=static\vendor\katago\b18-s9996604416.bin.gz"
set "OLDNET=%~dp0..\Aurora-Pandanet-Studio-v0.4.7\aurora-pandanet\%NET%"
if not exist "%OLDNET%" set "OLDNET=%USERPROFILE%\Downloads\Aurora-Pandanet-Studio-v0.4.7\aurora-pandanet\%NET%"
set "NETURL=https://media.katagotraining.org/uploaded/networks/models/kata1/kata1-b18c384nbt-s9996604416-d4316597426.bin.gz"
if exist "%NET%" goto python
if exist "%OLDNET%" (
  echo Copying the KataGo network from the v0.4.7 folder...
  copy /y "%OLDNET%" "%NET%" >NUL
  if exist "%NET%" goto python
)
echo Downloading the KataGo network, about 94 MB. This happens only once...
curl -L --fail -o "%NET%.part" "%NETURL%"
if not errorlevel 1 (
  move /y "%NET%.part" "%NET%" >NUL
) else (
  del "%NET%.part" >NUL 2>&1
  echo Could not download the network. The studio will open, but the AI analysis will not work.
  echo Download it manually from %NETURL%
  echo and save it, without unzipping, as %NET%
  echo.
)

:python
py -3 --version >NUL 2>&1
if not errorlevel 1 (set "PYEXE=py -3" & goto run)
python --version >NUL 2>&1
if not errorlevel 1 (set "PYEXE=python" & goto run)
for /d %%D in ("%LOCALAPPDATA%\Programs\Python\Python3*") do if exist "%%~D\python.exe" set PYEXE="%%~D\python.exe"
if defined PYEXE goto run
for /d %%D in ("%ProgramFiles%\Python3*") do if exist "%%~D\python.exe" set PYEXE="%%~D\python.exe"
if defined PYEXE goto run

echo Python 3.9 or newer was not found on this computer.
echo Install it from https://www.python.org/downloads/ and tick "Add python.exe to PATH",
echo then double-click this file again.
echo.
pause
exit /b 1

:run
echo Using: %PYEXE%
%PYEXE% app.py --open
echo.
pause
