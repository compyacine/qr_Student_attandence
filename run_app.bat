@echo off
setlocal
chcp 65001 >nul

echo ===================================================
echo     Smart School Attendance System - Launcher
echo ===================================================
echo.

:: 1. Check if Node.js is installed
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed or not in PATH.
    echo.
    echo This application requires Node.js to run.
    echo Opening download page...
    
    start https://nodejs.org/en/download/
    
    echo.
    echo Please install Node.js (choose LTS version) and try running this file again.
    echo.
    pause
    exit /b
)

:: 2. Check if dependencies are installed
if not exist "node_modules" (
    echo [INFO] First run detected. Installing dependencies...
    echo This may take a few minutes. Please wait.
    echo.
    call npm install
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to install dependencies.
        pause
        exit /b
    )
)

:: 3. Run the application
echo.
echo [SUCCESS] Starting the application...
echo.
echo The browser should open automatically properly.
echo If not, open http://localhost:5173
echo.

:: Start the dev server
call npm run dev

pause
