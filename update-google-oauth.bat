@echo off
if "%1"=="" (
    echo Error: Please provide your Google Client ID
    echo Usage: update-google-oauth.bat YOUR_CLIENT_ID_HERE
    echo.
    echo Example:
    echo update-google-oauth.bat 123456789-abcdef.apps.googleusercontent.com
    pause
    exit /b 1
)

set CLIENT_ID=%1

echo Updating Google OAuth configuration...
echo.

REM Update frontend .env.local
echo Updating frontend configuration...
powershell -Command "(Get-Content 'Insightcare\.env.local') -replace 'NEXT_PUBLIC_GOOGLE_CLIENT_ID=.*', 'NEXT_PUBLIC_GOOGLE_CLIENT_ID=%CLIENT_ID%' | Set-Content 'Insightcare\.env.local'"

REM Update backend .env
echo Updating backend configuration...
powershell -Command "(Get-Content 'insightcare-backend\.env') -replace 'GOOGLE_CLIENT_ID=.*', 'GOOGLE_CLIENT_ID=%CLIENT_ID%' | Set-Content 'insightcare-backend\.env'"

echo.
echo ========================================
echo   Configuration Updated!
echo ========================================
echo.
echo Frontend (.env.local): NEXT_PUBLIC_GOOGLE_CLIENT_ID=%CLIENT_ID%
echo Backend (.env):        GOOGLE_CLIENT_ID=%CLIENT_ID%
echo.
echo ========================================
echo   Next Steps
echo ========================================
echo.
echo 1. Restart the backend server
echo 2. Restart the frontend server
echo 3. Go to http://localhost:3000/login
echo 4. Click the Google Sign-In button
echo.
echo To restart servers, run:
echo    START-INSIGHTCARE.bat
echo.
pause
