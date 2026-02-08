# ⚡ Quick Start Guide - Planify

## 🎯 Super Simple Steps (For Beginners)

### What You Need First:
1. Download and install **Node.js**: https://nodejs.org/ (choose LTS version)
2. Download and install **MongoDB Community**: https://www.mongodb.com/try/download/community
   - OR create free cloud database: https://www.mongodb.com/cloud/atlas (easier!)

### Run Your Website (3 Simple Steps):

#### Step 1: Start Backend (Server)
```bash
# Open terminal/command prompt
# Go to backend folder
cd planify/backend

# Install packages (first time only)
npm install

# Start the server
npm start
```
**You should see**: "✅ MongoDB Connected Successfully" and "🚀 Server is running"

#### Step 2: Start Frontend (Website)
```bash
# Open a NEW terminal/command prompt window
# Go to frontend folder
cd planify/frontend

# Install packages (first time only)
npm install

# Start the website
npm start
```
**Your browser will automatically open** to the website!

#### Step 3: Use the App!
1. Click "Register here"
2. Create your account
3. Login
4. Start adding tasks!

---

## 🆘 Common Problems & Quick Fixes

### "Command not found: npm" or "npm is not recognized"
**Fix**: Node.js isn't installed. Download and install from https://nodejs.org/

### "MongoDB connection failed"
**Fix**: 
- Make sure MongoDB is running on your computer
- OR use MongoDB Atlas (cloud) - easier! Just update the connection string in `backend/.env`

### Backend won't start - "Port 5000 already in use"
**Fix**: Open `backend/.env` and change `PORT=5000` to `PORT=5001`

### Can't register or login
**Fix**: Make sure BOTH backend and frontend are running (two separate terminal windows)

---

## 💡 Simple Explanations

### What is Frontend?
The website you see and click on (the pretty part!)
- Location: `planify/frontend`
- Runs on: http://localhost:3000

### What is Backend?
The server that saves your data (the brain!)
- Location: `planify/backend`
- Runs on: http://localhost:5000

### What is Database?
Where all your tasks and account info are stored
- MongoDB stores everything safely

### They work together like this:
```
You (Browser) 
    ↓
Frontend (Website)
    ↓
Backend (Server)
    ↓
Database (MongoDB)
```

---

## 📂 Where to Find Files

### Want to change colors or design?
- Open: `planify/frontend/src/App.css`
- Open: `planify/frontend/src/pages/Dashboard.css`

### Want to change how data is saved?
- Open: `planify/backend/models/Task.js`
- Open: `planify/backend/models/User.js`

### Want to change API routes?
- Open: `planify/backend/routes/tasks.js`
- Open: `planify/backend/routes/auth.js`

---

## 🎓 Next Steps (After Getting It Working)

1. **Try adding a task** - See it appear in real-time!
2. **Mark a task complete** - Watch the stats update
3. **Create multiple users** - Each user has their own tasks
4. **Explore the code** - Open files and see how it works
5. **Make changes** - Change colors, text, or add features!

---

## 🚀 Pro Tips

- Keep both terminal windows open while using the app
- Use `Ctrl + C` to stop the servers
- Any code changes in frontend will auto-reload!
- Backend needs manual restart after changes (stop with Ctrl+C, then `npm start` again)

---

**That's it! You're ready to go! 🎉**

Need more help? Check the full README.md file!
