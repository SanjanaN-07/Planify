# 📚 Planify - Student Task Manager

A beautiful, full-stack web application for students to manage their tasks efficiently!

## ✨ Features

- 🔐 **User Authentication** - Register and login securely
- ✅ **Task Management** - Create, edit, delete, and mark tasks as complete
- 📊 **Dashboard Statistics** - View your progress at a glance
- 🎯 **Priority Levels** - High, Medium, Low
- 📁 **Categories** - Homework, Project, Exam Prep, Reading, Other
- 📅 **Due Dates** - Never miss a deadline
- 🎨 **Beautiful Animations** - Smooth, modern UI with Framer Motion
- 📱 **Responsive Design** - Works on all devices

## 🛠️ Technology Stack

### Frontend
- **React.js** - UI library
- **React Router** - Navigation
- **Axios** - HTTP requests
- **Framer Motion** - Animations
- **React Toastify** - Notifications

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB** - Database
- **Mongoose** - ODM (Object Data Modeling)
- **JWT** - Authentication
- **bcryptjs** - Password hashing

## 📋 Prerequisites

Before you start, make sure you have these installed on your computer:

1. **Node.js** (version 14 or higher)
   - Download from: https://nodejs.org/
   - Check installation: `node --version`

2. **MongoDB** (Community Edition)
   - Download from: https://www.mongodb.com/try/download/community
   - OR use MongoDB Atlas (cloud): https://www.mongodb.com/cloud/atlas
   - Check installation: `mongod --version`

3. **npm** (comes with Node.js)
   - Check installation: `npm --version`

## 🚀 Installation Steps

### Step 1: Extract the Project

1. Extract the `planify` folder to your desired location
2. Open Terminal (Mac/Linux) or Command Prompt (Windows)
3. Navigate to the project folder:
   ```bash
   cd path/to/planify
   ```

### Step 2: Setup Backend

1. Navigate to the backend folder:
   ```bash
   cd backend
   ```

2. Install backend dependencies:
   ```bash
   npm install
   ```
   This will install: express, cors, mongoose, bcryptjs, jsonwebtoken, dotenv

3. Configure environment variables:
   - Open the `.env` file in a text editor
   - If using **local MongoDB**, keep it as is:
     ```
     MONGODB_URI=mongodb://localhost:27017/planify
     ```
   - If using **MongoDB Atlas** (cloud), replace with your connection string:
     ```
     MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/planify
     ```
   - Change the JWT_SECRET to a random string (important for security!)

4. Start MongoDB (if using local):
   - **Windows**: Run `mongod` in a separate terminal
   - **Mac/Linux**: Run `sudo mongod` or start via system preferences

5. Start the backend server:
   ```bash
   npm start
   ```
   or for development with auto-reload:
   ```bash
   npm run dev
   ```

   You should see:
   ```
   ✅ MongoDB Connected Successfully
   🚀 Server is running on http://localhost:5000
   ```

### Step 3: Setup Frontend

1. Open a **NEW terminal window** (keep backend running!)
2. Navigate to the frontend folder:
   ```bash
   cd path/to/planify/frontend
   ```

3. Install frontend dependencies:
   ```bash
   npm install
   ```
   This will install: react, react-router-dom, axios, framer-motion, react-toastify, etc.

4. Start the React development server:
   ```bash
   npm start
   ```

5. Your browser should automatically open to `http://localhost:3000`
   - If not, manually open: http://localhost:3000

## 🎯 How to Use

### First Time Setup

1. **Register an Account**
   - Click "Register here" on the login page
   - Fill in your name, email, and password
   - Click "Create Account"

2. **Login**
   - Enter your email and password
   - Click "Login"

### Using the Dashboard

1. **View Statistics**
   - See total tasks, completed, pending, and completion rate at the top

2. **Add a New Task**
   - Click the "➕ Add New Task" button
   - Fill in:
     - Task Title (required)
     - Description (optional)
     - Category (Homework, Project, etc.)
     - Priority (High, Medium, Low)
     - Due Date (required)
   - Click "Add Task"

3. **Manage Tasks**
   - **Complete a task**: Click the ✓ button
   - **Delete a task**: Click the 🗑️ button
   - **Filter tasks**: Use tabs (All, Active, Completed, High Priority)

4. **Logout**
   - Click the "Logout" button in the top right

## 📁 Project Structure

```
planify/
├── backend/
│   ├── models/
│   │   ├── User.js          # User database model
│   │   └── Task.js          # Task database model
│   ├── routes/
│   │   ├── auth.js          # Authentication routes
│   │   ├── tasks.js         # Task CRUD routes
│   │   └── users.js         # User profile routes
│   ├── middleware/
│   │   └── auth.js          # JWT authentication middleware
│   ├── server.js            # Main server file
│   ├── package.json         # Backend dependencies
│   └── .env                 # Environment variables
│
└── frontend/
    ├── public/
    │   └── index.html       # HTML template
    ├── src/
    │   ├── components/      # Reusable components (future use)
    │   ├── context/
    │   │   └── AuthContext.js  # Authentication context
    │   ├── pages/
    │   │   ├── Login.js     # Login page
    │   │   ├── Register.js  # Registration page
    │   │   ├── Dashboard.js # Main dashboard
    │   │   ├── Tasks.js     # Tasks page (placeholder)
    │   │   ├── NotFound.js  # 404 page
    │   │   ├── Auth.css     # Login/Register styles
    │   │   ├── Dashboard.css # Dashboard styles
    │   │   └── NotFound.css # 404 styles
    │   ├── services/
    │   │   └── api.js       # API service functions
    │   ├── App.js           # Main app component
    │   ├── App.css          # Global app styles
    │   ├── index.js         # Entry point
    │   └── index.css        # Base styles
    └── package.json         # Frontend dependencies
```

## 🔧 Troubleshooting

### Backend won't start
- **Error: "Cannot find module"**
  - Solution: Run `npm install` in the backend folder

- **Error: "MongoDB connection failed"**
  - Solution: Make sure MongoDB is running
  - Check your connection string in `.env`

- **Port 5000 already in use**
  - Solution: Change PORT in `.env` to 5001 or another number

### Frontend won't start
- **Error: "Cannot find module"**
  - Solution: Run `npm install` in the frontend folder

- **Port 3000 already in use**
  - Solution: When prompted, press 'Y' to use a different port

### Can't login or register
- Make sure both backend and frontend are running
- Check browser console (F12) for errors
- Verify MongoDB is connected (check backend terminal)

## 🎨 Customization

### Change Colors
Edit the CSS variables in `frontend/src/App.css`:
```css
:root {
  --primary: #4F46E5;        /* Main color */
  --secondary: #06B6D4;      /* Secondary color */
  --success: #10B981;        /* Success color */
  --danger: #EF4444;         /* Danger color */
}
```

### Add More Categories
Edit `backend/models/Task.js` and `frontend` form options

### Change Database Name
Edit `MONGODB_URI` in `backend/.env`

## 📱 Deployment (Optional Advanced)

### Backend Deployment (Heroku/Railway)
1. Push code to GitHub
2. Connect to Heroku or Railway
3. Add environment variables
4. Deploy!

### Frontend Deployment (Vercel/Netlify)
1. Build the app: `npm run build`
2. Deploy the `build` folder
3. Update API URL in frontend code

## 🤝 Support

If you encounter any issues:
1. Check the troubleshooting section above
2. Make sure all dependencies are installed
3. Verify MongoDB is running
4. Check that both servers are running on different ports

## 📝 Notes

- The app uses **localStorage** for persisting login sessions
- Passwords are **hashed** for security
- JWT tokens expire after **30 days**
- Tasks are tied to specific users (no one else can see your tasks!)

## 🎓 Learning Resources

- React: https://react.dev/learn
- Express: https://expressjs.com/
- MongoDB: https://www.mongodb.com/docs/
- Node.js: https://nodejs.org/en/docs/

---

**Enjoy using Planify! Happy task managing! 🎉**
