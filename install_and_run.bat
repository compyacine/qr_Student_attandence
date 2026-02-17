@echo off
setlocal
chcp 65001 >nul

echo ===================================================
echo     Smart School Attendance System - Auto Setup
echo     نظام الحضور الذكي - التثبيت التلقائي
echo ===================================================
echo.

:: 1. Check if Node.js is installed
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [INFO] Node.js is missing. Attempting auto-install...
    echo [INFO] جاري تثبيت Node.js تلقائياً...
    echo.
    echo Please click "Yes" if asked for permission.
    echo رجاءً وافق على رسالة الصلاحيات إذا ظهرت لك.
    echo.
    
    :: Try installing via Winget
    winget install -e --id OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements
    
    if %errorlevel% neq 0 (
        echo [ERROR] Auto-install failed.
        echo [ERROR] فشل التثبيت التلقائي.
        echo.
        echo Opening download page for manual installation...
        start https://nodejs.org/en/download/
        pause
        exit /b
    )
    
    echo.
    echo [SUCCESS] Node.js installed!
    echo [IMPORTANT] You MUST restart this script/computer to apply changes.
    echo [مهم] يجب إغلاق هذه النافذة وإعادة تشغيل الملف (أو الحاسوب) لتفعيل التثبيت.
    echo.
    pause
    exit
) else (
    echo [OK] Node.js is already installed.
)

:: 2. Check if dependencies are installed
if not exist "node_modules" (
    echo.
    echo [INFO] Installing app libraries...
    echo [INFO] جاري تثبيت مكتبات التطبيق...
    call npm install
)

:: 3. Run the application
echo.
echo [SUCCESS] Starting the application...
echo [INFO] جاري تشغيل التطبيق...
echo.
echo The browser should open automatically.
echo If not, open http://localhost:5173 manually.
echo.

call npm run dev

pause
