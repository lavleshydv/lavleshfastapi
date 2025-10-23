@echo off
title InsightCare Backend Server
cd /d "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app\insightcare-backend"
echo Starting InsightCare Backend...
echo.
python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
pause
