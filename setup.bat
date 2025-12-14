@echo off
REM Sweet Shop Management System - Setup Script for Windows

echo.
echo ============================================================
echo  Sweet Shop Management System - Windows Setup Helper
echo ============================================================
echo.

REM Check Node.js
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [!] Node.js not found. Please install from https://nodejs.org/
    pause
    exit /b 1
)

for /f "tokens=*" %%i in ('node --version') do set NODE_VERSION=%%i
echo [OK] Node.js found: %NODE_VERSION%
echo.

REM Create .env if not exists
if not exist "backend\.env" (
    echo [*] Creating backend\.env file...
    copy backend\.env.example backend\.env
    echo [OK] Created backend\.env
    echo [!] Update MONGODB_URI if needed
    echo.
)

REM Install backend
echo [*] Installing backend dependencies...
cd backend
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [!] Backend installation failed
    pause
    exit /b 1
)
echo [OK] Backend dependencies installed
cd ..
echo.

REM Install frontend
echo [*] Installing frontend dependencies...
cd frontend
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo [!] Frontend installation failed
    pause
    exit /b 1
)
echo [OK] Frontend dependencies installed
cd ..
echo.

REM Run tests
echo [*] Running backend tests...
cd backend
call npm test -- --passWithNoTests
cd ..
echo.

echo [OK] Setup Complete!
echo.
echo ========== Next Steps ==========
echo.
echo Start development:
echo.
echo   Option 1 - Two Terminals:
echo   Terminal 1 (Backend):
echo   cd backend
echo   npm run dev
echo.
echo   Terminal 2 (Frontend):
echo   cd frontend
echo   npm run dev
echo.
echo   Option 2 - Docker:
echo   docker-compose up --build
echo.
echo ================================
echo.
echo Frontend: http://localhost:3000
echo Backend:  http://localhost:5000
echo.
pause
