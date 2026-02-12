@echo off
title InsightCare Application - Reliable Startup
color 0A
cls

echo ========================================
echo   InsightCare Healthcare Application
echo   Reliable Startup System
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed or not in PATH
    echo Please install Python 3.8 or higher
    pause
    exit /b 1
)

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js is not installed or not in PATH
    echo Please install Node.js 18 or higher
    pause
    exit /b 1
)

echo [OK] Python and Node.js detected
echo.

REM Kill any existing processes on ports 8000 and 3000
echo [INFO] Checking for existing processes...
netstat -ano | findstr ":8000" >nul 2>&1
if not errorlevel 1 (
    echo [INFO] Port 8000 is in use, cleaning up...
    for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8000"') do taskkill /F /PID %%a >nul 2>&1
    timeout /t 2 /nobreak >nul
)

netstat -ano | findstr ":3000" >nul 2>&1
if not errorlevel 1 (
    echo [INFO] Port 3000 is in use, cleaning up...
    for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3000"') do taskkill /F /PID %%a >nul 2>&1
    timeout /t 2 /nobreak >nul
)

echo [OK] Ports are ready
echo.

REM Navigate to backend directory and start server
echo [STARTING] Backend server...
cd /d "%~dp0insightcare-backend"

REM Check if database tables exist
echo [INFO] Checking database...
python -c "from app.database import Base, engine; from app.models.user import User; from app.models.diagnosis import Diagnosis; from app.models.audit_log import AuditLog; Base.metadata.create_all(bind=engine); print('[OK] Database ready')" 2>nul
if errorlevel 1 (
    echo [WARNING] Could not verify database. Continuing anyway...
)

REM Start backend in new window
start "InsightCare Backend [Port 8000]" cmd /k "python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000"
echo [OK] Backend starting on http://127.0.0.1:8000

REM Wait for backend to be fully ready
echo [INFO] Waiting for backend to initialize...
timeout /t 5 /nobreak >nul

REM Navigate to frontend directory and start server
cd /d "%~dp0insightcare-frontend"
echo [STARTING] Frontend server...

REM Start frontend in new window
start "InsightCare Frontend [Port 3000]" cmd /k "npm run dev"
echo [OK] Frontend starting on http://localhost:3000

REM Wait for frontend to be fully ready
echo [INFO] Waiting for frontend to initialize...
timeout /t 10 /nobreak >nul

cls
echo ========================================
echo   InsightCare is Ready!
echo ========================================
echo.
echo Backend:  http://127.0.0.1:8000
echo Frontend: http://localhost:3000
echo API Docs: http://127.0.0.1:8000/docs
echo.
echo [SUCCESS] Two terminal windows are running:
echo   1. Backend Server (Python/FastAPI)
echo   2. Frontend Server (Next.js)
echo.
echo [IMPORTANT] Keep both windows open!
echo             Close them to stop the application.
echo.
echo Press any key to open in browser...
pause >nul

REM Open browser
start http://localhost:3000

echo.
echo [OK] Application opened in your default browser!
echo.
echo To stop the application:
echo   - Close the Backend window
echo   - Close the Frontend window
echo   - Or press Ctrl+C in each window
echo.
pause
