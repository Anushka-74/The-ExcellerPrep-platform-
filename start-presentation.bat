@echo off
title ExcellerPrep - Campus Placement Platform
echo ===================================================
echo   ExcellerPrep - Capgemini 2027 Preparation Platform
echo ===================================================
echo.

if not exist node_modules (
    echo [INFO] Dependencies not found. Installing packages...
    call npm install
    echo.
)

echo [INFO] Starting Next.js Server on http://localhost:3000...
echo.
timeout /t 2 >nul
start "" http://localhost:3000
start "" http://localhost:3000/slides.html
call npm run dev
pause
