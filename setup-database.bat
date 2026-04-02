@echo off
REM ============================================
REM MongoDB Setup Script for Muizza Photography
REM ============================================

echo.
echo 🎨 Muizza Ahmad Photography - Database Setup
echo ==============================================
echo.

REM Check if .env file exists
if not exist ".env" (
    echo 📝 Creating .env file from .env.example...
    copy .env.example .env
    echo ✅ .env file created!
    echo.
    echo ⚠️  IMPORTANT: Please edit .env and add your MongoDB connection string
    echo.
    echo For local MongoDB (default):
    echo MONGODB_URI=mongodb://localhost:27017/wedding-photo
    echo.
    echo For MongoDB Atlas (cloud):
    echo MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/wedding-photo
    echo.
    pause
)

REM Check if node_modules exists
if not exist "node_modules\" (
    echo 📦 Installing dependencies...
    call npm install
    echo ✅ Dependencies installed!
    echo.
)

REM Check Node version
echo 🔍 Checking Node.js version...
for /f "tokens=*" %%i in ('node -v') do set NODE_VERSION=%%i
echo ✅ Using Node.js %NODE_VERSION%
echo.

REM Check npm version
echo 🔍 Checking npm version...
for /f "tokens=*" %%i in ('npm -v') do set NPM_VERSION=%%i
echo ✅ Using npm %NPM_VERSION%
echo.

echo ==============================================
echo 🚀 Ready to Start!
echo ==============================================
echo.
echo Next steps:
echo.
echo 1. Make sure MongoDB is running:
echo    - Open Services (services.msc)
echo    - Look for "MongoDB Server"
echo    - Status should be "Running"
echo.
echo 2. Start the development server:
echo    npm run dev
echo.
echo 3. Open your browser:
echo    http://localhost:3000
echo.
echo 4. Test booking form:
echo    http://localhost:3000/booking.html
echo.
echo ==============================================
echo.
echo Ready to start? Press any key to continue...
pause >nul

echo 📦 Installing packages...
call npm install

echo.
echo ✅ Setup complete! You can now run: npm run dev
echo.
