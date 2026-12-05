@echo off
title Fable Thin Bar - Install
cd /d "%~dp0"
if not exist "%~dp0FableThinBar.ps1" (
    echo FableThinBar.ps1 must be in the same folder as this file.
    pause
    exit /b 1
)
echo Installing Fable Thin Bar...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0FableThinBar.ps1"
if errorlevel 1 (
    echo.
    echo Something went wrong. See the message above.
    pause
    exit /b 1
)
echo.
echo Done. This window closes by itself.
timeout /t 4 >nul
