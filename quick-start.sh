#!/bin/bash
# Quick Start Script for Linux/Mac
# Run this from the healthcare web app directory

echo "🚀 InsightCare Quick Start"
echo ""

# Check prerequisites
echo "Checking prerequisites..."

# Check Python
if command -v python3 &> /dev/null; then
    echo "✅ Python: $(python3 --version)"
else
    echo "❌ Python not found. Please install Python 3.11+"
    exit 1
fi

# Check Node.js
if command -v node &> /dev/null; then
    echo "✅ Node.js: $(node --version)"
else
    echo "❌ Node.js not found. Please install Node.js 18+"
    exit 1
fi

# Check PostgreSQL
if command -v psql &> /dev/null; then
    echo "✅ PostgreSQL: $(psql --version)"
else
    echo "⚠️  PostgreSQL not found in PATH"
fi

echo ""
echo "Setting up backend..."

# Backend setup
cd insightcare-backend

# Create virtual environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo "Creating Python virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "Installing Python dependencies..."
pip install -r requirements.txt --quiet

# Run migrations
echo "Running database migrations..."
alembic upgrade head

echo "✅ Backend setup complete!"
echo ""

# Go back to root
cd ..

# Frontend setup
echo "Setting up frontend..."
cd insightcare-frontend

# Install dependencies
echo "Installing Node.js dependencies..."
npm install --silent

echo "✅ Frontend setup complete!"
echo ""

# Go back to root
cd ..

# Final instructions
echo "🎉 Setup Complete!"
echo ""
echo "Next steps:"
echo "1. Update SMTP credentials in insightcare-backend/.env"
echo "2. Start backend: cd insightcare-backend && source venv/bin/activate && uvicorn app.main:app --reload"
echo "3. Start frontend: cd insightcare-frontend && npm run dev"
echo ""
echo "Or use Docker: docker-compose up -d"
echo ""
echo "Access the app at: http://localhost:3000"
echo "API docs at: http://localhost:8000/docs"
