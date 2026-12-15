@echo off
setlocal EnableDelayedExpansion

set "PORT=8000"
set "FOUND="

for /f "tokens=5" %%P in ('netstat -ano ^| findstr /R /C:"TCP .*:%PORT% .*LISTENING"') do (
    taskkill /PID %%P /F >nul 2>nul
    if not errorlevel 1 set "FOUND=1"
)

if defined FOUND (
    echo PC-Free server on port %PORT% stopped.
) else (
    echo No PC-Free server found on port %PORT%.
)
