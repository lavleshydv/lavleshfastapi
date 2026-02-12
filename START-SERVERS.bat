@echo off
echo ========================================
echo    Starting InsightCare Application
echo ========================================
echo.

REM Start Backend
echo [1/2] Starting Backend Server...
start "InsightCare Backend" cmd /k "cd /d "%~dp0insightcare-backend" && python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000"

REM Wait a moment
timeout /t 5 /nobreak > nul

REM Start Frontend
echo [2/2] Starting Frontend Server...
start "InsightCare Frontend" cmd /k "cd /d "%~dp0Insightcare" && npm run dev"

echo.
echo ========================================
echo   Both servers are starting!
echo ========================================
echo.
echo Backend:  http://127.0.0.1:8000
echo Frontend: http://localhost:3000
echo API Docs: http://127.0.0.1:8000/docs
echo.
echo Press any key to close this window...
pause > nul
