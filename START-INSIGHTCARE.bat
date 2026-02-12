@echo off
title InsightCare Application
echo ========================================
echo   InsightCare Healthcare Application
echo ========================================
echo.
echo Starting both Backend and Frontend servers...
echo.

REM Start backend in new window
start "InsightCare Backend" cmd /k "cd /d "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app\insightcare-backend" && python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000"

REM Wait 3 seconds for backend to start
timeout /t 3 /nobreak >nul

REM Start frontend in new window
start "InsightCare Frontend" cmd /k "cd /d "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app\insightcare-frontend" && npm run dev"

echo.
echo ========================================
echo   Servers Starting...
echo ========================================
echo.
echo Backend:  http://127.0.0.1:8000
echo Frontend: http://localhost:3000
echo API Docs: http://127.0.0.1:8000/docs
echo.
echo Two new windows will open for the servers.
echo Keep those windows open while using the app.
echo.
echo Press any key to open the application in your browser...
pause >nul

REM Wait for frontend to fully start
timeout /t 8 /nobreak >nul

REM Open browser
start http://localhost:3000

echo.
echo Application opened in browser!
echo.
pause
