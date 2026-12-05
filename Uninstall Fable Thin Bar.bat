@echo off
title Fable Thin Bar - Uninstall
cd /d "%~dp0"
echo This removes Fable Thin Bar and brings back the normal Windows taskbar.
echo Your pins and sticky notes are deleted too.
choice /c YN /m "Continue"
if errorlevel 2 exit /b 0
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0FableThinBar.ps1" -Uninstall
echo.
echo Done.
timeout /t 4 >nul
