# InsightCare Application Startup Script
# PowerShell Version - More Reliable

Write-Host "========================================" -ForegroundColor Green
Write-Host "  InsightCare Healthcare Application" -ForegroundColor Green
Write-Host "  PowerShell Startup System" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Check Python
Write-Host "[CHECK] Verifying Python installation..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    Write-Host "[OK] $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Python not found. Please install Python 3.8+" -ForegroundColor Red
    pause
    exit 1
}

# Check Node.js
Write-Host "[CHECK] Verifying Node.js installation..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version 2>&1
    Write-Host "[OK] Node.js $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Node.js not found. Please install Node.js 18+" -ForegroundColor Red
    pause
    exit 1
}

Write-Host ""

# Kill existing processes on ports
Write-Host "[CLEANUP] Checking for processes on ports 8000 and 3000..." -ForegroundColor Yellow

$port8000 = Get-NetTCPConnection -LocalPort 8000 -ErrorAction SilentlyContinue
if ($port8000) {
    Write-Host "[INFO] Stopping processes on port 8000..." -ForegroundColor Yellow
    $port8000 | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force -ErrorAction SilentlyContinue }
    Start-Sleep -Seconds 2
}

$port3000 = Get-NetTCPConnection -LocalPort 3000 -ErrorAction SilentlyContinue
if ($port3000) {
    Write-Host "[INFO] Stopping processes on port 3000..." -ForegroundColor Yellow
    $port3000 | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force -ErrorAction SilentlyContinue }
    Start-Sleep -Seconds 2
}

Write-Host "[OK] Ports are ready" -ForegroundColor Green
Write-Host ""

# Setup database
$backendPath = Join-Path $PSScriptRoot "insightcare-backend"
Write-Host "[DATABASE] Setting up database tables..." -ForegroundColor Yellow
Set-Location $backendPath

try {
    python -c "from app.database import Base, engine; from app.models.user import User; from app.models.diagnosis import Diagnosis; from app.models.audit_log import AuditLog; Base.metadata.create_all(bind=engine); print('[OK] Database ready')"
    Write-Host "[OK] Database tables verified" -ForegroundColor Green
} catch {
    Write-Host "[WARNING] Could not verify database" -ForegroundColor Yellow
}

Write-Host ""

# Start Backend
Write-Host "[STARTING] Backend server..." -ForegroundColor Cyan
$backendCmd = "cd '$backendPath'; python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000"
Start-Process powershell -ArgumentList "-NoExit", "-Command", $backendCmd -WindowStyle Normal
Write-Host "[OK] Backend starting on http://127.0.0.1:8000" -ForegroundColor Green

# Wait for backend
Write-Host "[WAIT] Waiting for backend to initialize (5 seconds)..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Start Frontend
$frontendPath = Join-Path $PSScriptRoot "insightcare-frontend"
Write-Host "[STARTING] Frontend server..." -ForegroundColor Cyan
$frontendCmd = "cd '$frontendPath'; npm run dev"
Start-Process powershell -ArgumentList "-NoExit", "-Command", $frontendCmd -WindowStyle Normal
Write-Host "[OK] Frontend starting on http://localhost:3000" -ForegroundColor Green

# Wait for frontend
Write-Host "[WAIT] Waiting for frontend to initialize (10 seconds)..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

Clear-Host

Write-Host "========================================" -ForegroundColor Green
Write-Host "   InsightCare is Ready!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Backend:  http://127.0.0.1:8000" -ForegroundColor Cyan
Write-Host "Frontend: http://localhost:3000" -ForegroundColor Cyan
Write-Host "API Docs: http://127.0.0.1:8000/docs" -ForegroundColor Cyan
Write-Host ""
Write-Host "[SUCCESS] Two PowerShell windows are running:" -ForegroundColor Green
Write-Host "  1. Backend Server (Python/FastAPI)" -ForegroundColor White
Write-Host "  2. Frontend Server (Next.js)" -ForegroundColor White
Write-Host ""
Write-Host "[IMPORTANT] Keep both windows open!" -ForegroundColor Yellow
Write-Host ""

# Open browser
Write-Host "Press any key to open in browser..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
Start-Process "http://localhost:3000"

Write-Host ""
Write-Host "[OK] Application opened in your default browser!" -ForegroundColor Green
Write-Host ""
Write-Host "To stop the application:" -ForegroundColor Yellow
Write-Host "  - Close both PowerShell windows" -ForegroundColor White
Write-Host "  - Or press Ctrl+C in each window" -ForegroundColor White
Write-Host ""
Write-Host "Press any key to exit this window..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
