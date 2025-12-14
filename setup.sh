#!/bin/bash

# Sweet Shop Management System - Startup Script
# This script helps you get the project running quickly

echo "🍬 Sweet Shop Management System - Startup Helper"
echo "=================================================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install it from https://nodejs.org/"
    exit 1
fi

echo "✅ Node.js found: $(node --version)"
echo ""

# Check if MongoDB is installed or running
if ! command -v mongod &> /dev/null; then
    echo "⚠️  MongoDB not found in PATH"
    echo "   Options:"
    echo "   1. Install MongoDB locally from https://www.mongodb.com/try/download/community"
    echo "   2. Use MongoDB Atlas (cloud): Update MONGODB_URI in backend/.env"
    echo "   3. Use Docker: 'docker run -d -p 27017:27017 mongo'"
    echo ""
fi

# Create .env file if it doesn't exist
if [ ! -f "backend/.env" ]; then
    echo "📝 Creating backend/.env file..."
    cp backend/.env.example backend/.env
    echo "✅ Created backend/.env (Update with your MongoDB URI if needed)"
    echo ""
fi

# Install backend dependencies
echo "📦 Installing backend dependencies..."
cd backend
npm install
echo "✅ Backend dependencies installed"
cd ..
echo ""

# Install frontend dependencies
echo "📦 Installing frontend dependencies..."
cd frontend
npm install
echo "✅ Frontend dependencies installed"
cd ..
echo ""

# Run backend tests
echo "🧪 Running backend tests..."
cd backend
npm test -- --passWithNoTests
TEST_RESULT=$?
cd ..

if [ $TEST_RESULT -eq 0 ]; then
    echo "✅ All tests passed!"
else
    echo "⚠️  Some tests failed or test setup had issues"
fi
echo ""

echo "🎉 Setup complete!"
echo ""
echo "📖 To start development:"
echo "   Terminal 1 (Backend):"
echo "   $ cd backend && npm run dev"
echo ""
echo "   Terminal 2 (Frontend):"
echo "   $ cd frontend && npm run dev"
echo ""
echo "🐳 Or use Docker:"
echo "   $ docker-compose up --build"
echo ""
echo "📚 See README.md for more information"
echo ""
