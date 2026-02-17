@echo off
TITLE Smart Attendance System Launcher
echo.
echo ============================================
echo      Checking System Requirements...
echo ============================================
echo.

:: 1. Check Node.js
echo [Step 1] Checking Node.js...
node -v >nul 2>nul
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Node.js is NOT installed!
    echo.
    echo The app cannot run without Node.js.
    echo application needs Node.js to function.
    echo.
    echo --------------------------------------------
    echo ACTION REQUIRED:
    echo 1. I will open the Node.js download page for you.
    echo 2. Please download and install the "LTS" version.
    echo 3. IMPORTANT: Check the box "Add to PATH" during installation.
    echo 4. After installing, restart this file.
    echo --------------------------------------------
    echo.
    timeout /t 5
    start https://nodejs.org/en/download/
    echo Press any key to exit and install Node.js...
    pause >nul
    exit
)

echo [OK] Node.js is installed.
echo.

:: 2. Install Dependencies if missing
if not exist "node_modules" (
    echo [Step 2] Installing libraries (First time only)...
    echo This might take a few minutes...
    call npm install
    if %errorlevel% neq 0 (
        echo.
        echo [ERROR] Failed to install libraries.
        echo Please check your internet connection.
        pause
        exit
    )
)

:: 3. Run App
echo.
echo [Step 3] Starting the application...
echo The browser will open shortly.
echo.
echo Press Ctrl+C to stop the server properly.
echo.

call npm run dev

pause
