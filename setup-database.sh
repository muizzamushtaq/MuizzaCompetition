#!/bin/bash

# ============================================
# MongoDB Setup Script for Muizza Photography
# ============================================

echo "🎨 Muizza Ahmad Photography - Database Setup"
echo "=============================================="
echo ""

# Check if .env file exists
if [ ! -f .env ]; then
    echo "📝 Creating .env file from .env.example..."
    cp .env.example .env
    echo "✅ .env file created!"
    echo ""
    echo "⚠️  IMPORTANT: Please edit .env and add your MongoDB connection string"
    echo "   For local MongoDB (default):"
    echo "   MONGODB_URI=mongodb://localhost:27017/wedding-photo"
    echo ""
    echo "   For MongoDB Atlas (cloud):"
    echo "   MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/wedding-photo"
    echo ""
fi

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
    echo "✅ Dependencies installed!"
    echo ""
fi

# Check Node version
echo "🔍 Checking Node.js version..."
NODE_VERSION=$(node -v)
echo "✅ Using Node.js $NODE_VERSION"
echo ""

# Check npm version
echo "🔍 Checking npm version..."
NPM_VERSION=$(npm -v)
echo "✅ Using npm $NPM_VERSION"
echo ""

# Check if MongoDB is running
echo "🔍 Checking MongoDB connection..."
if command -v mongosh &> /dev/null; then
    echo "✅ MongoDB CLI (mongosh) is installed"
    echo ""
    echo "Usage to view bookings:"
    echo "  mongosh"
    echo "  use wedding-photo"
    echo "  db.bookings.find()"
    echo ""
elif command -v mongo &> /dev/null; then
    echo "✅ MongoDB CLI (mongo) is installed"
fi

echo ""
echo "=============================================="
echo "🚀 Ready to Start!"
echo "=============================================="
echo ""
echo "Next steps:"
echo ""
echo "1. Make sure MongoDB is running:"
echo "   • Windows: Open Services and check 'MongoDB Server'"
echo "   • Mac: brew services list"
echo "   • Linux: sudo systemctl status mongodb"
echo ""
echo "2. Start the development server:"
echo "   npm run dev"
echo ""
echo "3. Open your browser:"
echo "   http://localhost:3000"
echo ""
echo "4. Test booking form:"
echo "   http://localhost:3000/booking.html"
echo ""
echo "=============================================="
echo ""
