# Quick Start Script for Windows
# Run this in PowerShell from the healthcare web app directory

Write-Host "🚀 InsightCare Quick Start" -ForegroundColor Cyan
Write-Host ""

# Check prerequisites
Write-Host "Checking prerequisites..." -ForegroundColor Yellow

# Check Python
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✅ Python: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Python not found. Please install Python 3.11+" -ForegroundColor Red
    exit 1
}

# Check Node.js
try {
    $nodeVersion = node --version 2>&1
    Write-Host "✅ Node.js: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js not found. Please install Node.js 18+" -ForegroundColor Red
    exit 1
}

# Check PostgreSQL
try {
    $psqlVersion = psql --version 2>&1
    Write-Host "✅ PostgreSQL: $psqlVersion" -ForegroundColor Green
} catch {
    Write-Host "⚠️ PostgreSQL not found in PATH" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Setting up backend..." -ForegroundColor Yellow

# Backend setup
Set-Location "insightcare-backend"

# Create virtual environment if it doesn't exist
if (-Not (Test-Path "venv")) {
    Write-Host "Creating Python virtual environment..." -ForegroundColor Cyan
    python -m venv venv
}

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Cyan
.\venv\Scripts\Activate.ps1

# Install dependencies
Write-Host "Installing Python dependencies..." -ForegroundColor Cyan
pip install -r requirements.txt --quiet

# Run migrations
Write-Host "Running database migrations..." -ForegroundColor Cyan
alembic upgrade head

Write-Host "✅ Backend setup complete!" -ForegroundColor Green
Write-Host ""

# Go back to root
Set-Location ..

# Frontend setup
Write-Host "Setting up frontend..." -ForegroundColor Yellow
Set-Location "insightcare-frontend"

# Install dependencies
Write-Host "Installing Node.js dependencies..." -ForegroundColor Cyan
npm install --silent

Write-Host "✅ Frontend setup complete!" -ForegroundColor Green
Write-Host ""

# Go back to root
Set-Location ..

# Final instructions
Write-Host "🎉 Setup Complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Update SMTP credentials in insightcare-backend\.env" -ForegroundColor White
Write-Host "2. Start backend: cd insightcare-backend; .\venv\Scripts\Activate.ps1; uvicorn app.main:app --reload" -ForegroundColor White
Write-Host "3. Start frontend: cd insightcare-frontend; npm run dev" -ForegroundColor White
Write-Host ""
Write-Host "Or use Docker: docker-compose up -d" -ForegroundColor White
Write-Host ""
Write-Host "Access the app at: http://localhost:3000" -ForegroundColor Cyan
Write-Host "API docs at: http://localhost:8000/docs" -ForegroundColor Cyan
