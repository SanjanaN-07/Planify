#!/bin/bash

# Planify Installation Script
# This script will help you set up Planify easily!

echo "================================="
echo "🚀 Planify Installation Script"
echo "================================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null
then
    echo "❌ Node.js is not installed!"
    echo "📥 Please install Node.js from: https://nodejs.org/"
    echo "   Download the LTS version and run this script again."
    exit 1
fi

echo "✅ Node.js is installed: $(node --version)"
echo "✅ npm is installed: $(npm --version)"
echo ""

# Check if MongoDB is installed
if ! command -v mongod &> /dev/null
then
    echo "⚠️  MongoDB is not installed locally"
    echo "💡 You have two options:"
    echo "   1. Install MongoDB Community: https://www.mongodb.com/try/download/community"
    echo "   2. Use MongoDB Atlas (cloud): https://www.mongodb.com/cloud/atlas"
    echo ""
    read -p "Do you want to continue? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]
    then
        exit 1
    fi
else
    echo "✅ MongoDB is installed: $(mongod --version | head -n 1)"
fi

echo ""
echo "================================="
echo "📦 Installing Backend Dependencies"
echo "================================="
cd backend
npm install

if [ $? -eq 0 ]; then
    echo "✅ Backend dependencies installed successfully!"
else
    echo "❌ Backend installation failed. Please check the error above."
    exit 1
fi

echo ""
echo "================================="
echo "📦 Installing Frontend Dependencies"
echo "================================="
cd ../frontend
npm install

if [ $? -eq 0 ]; then
    echo "✅ Frontend dependencies installed successfully!"
else
    echo "❌ Frontend installation failed. Please check the error above."
    exit 1
fi

cd ..

echo ""
echo "================================="
echo "✅ Installation Complete!"
echo "================================="
echo ""
echo "🎯 Next Steps:"
echo ""
echo "1. Configure your database:"
echo "   - Open: backend/.env"
echo "   - Set your MongoDB connection string"
echo ""
echo "2. Start the backend:"
echo "   cd backend"
echo "   npm start"
echo ""
echo "3. Open a NEW terminal and start the frontend:"
echo "   cd frontend"
echo "   npm start"
echo ""
echo "4. Your browser will open automatically to http://localhost:3000"
echo ""
echo "📚 For detailed instructions, see README.md or QUICKSTART.md"
echo ""
echo "Happy task managing! 🎉"
