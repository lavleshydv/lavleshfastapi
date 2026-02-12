@echo off
echo ========================================
echo   InsightCare - Google OAuth Setup
echo ========================================
echo.
echo Current Status: Google OAuth is NOT configured
echo.
echo To enable Google Sign-In, you need to:
echo 1. Get a Google Client ID from Google Cloud Console
echo 2. Update your .env files
echo.
echo ========================================
echo   Quick Setup Instructions
echo ========================================
echo.
echo Step 1: Open this link in your browser
echo    https://console.cloud.google.com/
echo.
echo Step 2: Follow the instructions in:
echo    GET_GOOGLE_CLIENT_ID.md
echo.
echo Step 3: Once you have your Client ID, run:
echo    update-google-oauth.bat YOUR_CLIENT_ID_HERE
echo.
echo ========================================
echo   Or Use Email/Password Instead
echo ========================================
echo.
echo You can skip Google OAuth and use email/password
echo authentication instead. It's fully functional!
echo.
echo Go to: http://localhost:3000/signup
echo.
pause
