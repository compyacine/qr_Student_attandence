@echo off
setlocal
chcp 65001 >nul

echo ===================================================
echo     Smart School Attendance System - Force Run
echo     نظام الحضور الذكي - تشغيل إجباري
echo ===================================================
echo.

:: Manually set the path to Node.js since it was found but not in PATH
set "PATH=%PATH%;C:\Program Files\nodejs"

echo [INFO] Checking Node.js availability...
node -v
if %errorlevel% neq 0 (
    echo [ERROR] Still cannot access Node.js.
    echo Please reinstall Node.js and enable "Add to PATH".
    pause
    exit /b
)

echo [SUCCESS] Node.js found:
node -v
echo.

:: Install dependencies if needed
if not exist "node_modules" (
    echo [INFO] Installing libraries...
    echo [INFO] جاري تثبيت المكتبات...
    call npm install
)

:: Run the app
echo.
echo [SUCCESS] Starting the application...
echo [INFO] جاري تشغيل التطبيق...
echo.

call npm run dev

pause
