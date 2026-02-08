@echo off
echo =================================
echo 🚀 Planify Installation Script
echo =================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed!
    echo 📥 Please install Node.js from: https://nodejs.org/
    echo    Download the LTS version and run this script again.
    pause
    exit /b 1
)

echo ✅ Node.js is installed
node --version
npm --version
echo.

echo =================================
echo 📦 Installing Backend Dependencies
echo =================================
cd backend
call npm install

if %errorlevel% neq 0 (
    echo ❌ Backend installation failed
    pause
    exit /b 1
)

echo ✅ Backend dependencies installed successfully!
echo.

echo =================================
echo 📦 Installing Frontend Dependencies
echo =================================
cd ..\frontend
call npm install

if %errorlevel% neq 0 (
    echo ❌ Frontend installation failed
    pause
    exit /b 1
)

echo ✅ Frontend dependencies installed successfully!
cd ..
echo.

echo =================================
echo ✅ Installation Complete!
echo =================================
echo.
echo 🎯 Next Steps:
echo.
echo 1. Configure your database:
echo    - Open: backend\.env
echo    - Set your MongoDB connection string
echo.
echo 2. Start the backend:
echo    cd backend
echo    npm start
echo.
echo 3. Open a NEW command prompt and start the frontend:
echo    cd frontend
echo    npm start
echo.
echo 4. Your browser will open automatically to http://localhost:3000
echo.
echo 📚 For detailed instructions, see README.md or QUICKSTART.md
echo.
echo Happy task managing! 🎉
echo.
pause
