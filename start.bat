@echo off
setlocal
cd /d "%~dp0"

set "PORT=8000"
set "PY="

where python >nul 2>nul
if not errorlevel 1 set "PY=python"

if not defined PY (
    where py >nul 2>nul
    if not errorlevel 1 set "PY=py -3"
)

if not defined PY (
    echo Python 3 is required to serve this site locally.
    echo Install it from https://www.python.org/downloads/ and run start.bat again.
    pause
    exit /b 1
)

echo Starting PC-Free at http://localhost:%PORT%/
echo Press Ctrl+C to stop the server.
start "" /min cmd /c "timeout /t 2 >nul & start http://localhost:%PORT%/"
%PY% -m http.server %PORT% --bind 127.0.0.1
