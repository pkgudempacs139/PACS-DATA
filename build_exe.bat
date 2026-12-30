@echo off
title PACS Handover W139 - Build EXE
cd /d "%~dp0"

echo [1/2] Installing Electron and Builder...
call npm install
if %errorlevel% neq 0 (
    echo Error: npm install failed. Check if Node.js is installed.
    pause
    exit /b 1
)

echo [2/2] Building portable .exe...
call npm run build
if %errorlevel% neq 0 (
    echo Error: Build failed.
    pause
    exit /b 1
)

echo.
echo DONE! Check the "dist" folder for your .exe file.
pause