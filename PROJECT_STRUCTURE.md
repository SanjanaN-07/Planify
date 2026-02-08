# 📁 Planify Project Structure Explained

## 🎯 Overview

Planify is a **full-stack web application** with three main parts:
1. **Frontend** (React) - What users see and interact with
2. **Backend** (Node.js/Express) - Handles requests and business logic
3. **Database** (MongoDB) - Stores all data

---

## 📂 Complete File Structure

```
planify/
│
├── 📖 README.md                 ← Complete documentation
├── ⚡ QUICKSTART.md             ← Quick start guide
├── 🔧 install.sh                ← Linux/Mac installation script
├── 🔧 install.bat               ← Windows installation script
│
├── 🖥️ backend/                  ← SERVER (Node.js/Express)
│   │
│   ├── 📋 package.json          ← Backend dependencies list
│   ├── 🔒 .env                  ← Environment variables (MongoDB URL, secrets)
│   ├── 🚀 server.js             ← Main server file (START HERE!)
│   │
│   ├── 📊 models/               ← Database schemas (how data is structured)
│   │   ├── User.js              ← User account structure
│   │   └── Task.js              ← Task structure
│   │
│   ├── 🛣️ routes/               ← API endpoints (URLs that handle requests)
│   │   ├── auth.js              ← Login, Register, Get User
│   │   ├── tasks.js             ← Create, Read, Update, Delete tasks
│   │   └── users.js             ← User profile management
│   │
│   └── 🛡️ middleware/           ← Code that runs between requests
│       └── auth.js              ← Checks if user is logged in
│
└── 🌐 frontend/                 ← WEBSITE (React)
    │
    ├── 📋 package.json          ← Frontend dependencies list
    │
    ├── 📄 public/               ← Static files
    │   └── index.html           ← Main HTML file
    │
    └── 💻 src/                  ← Source code
        │
        ├── 📱 App.js            ← Main app component (routing)
        ├── 🎨 App.css           ← Global styles
        ├── 🚪 index.js          ← Entry point
        ├── 🎨 index.css         ← Base styles
        │
        ├── 🔐 context/          ← Global state management
        │   └── AuthContext.js   ← User authentication state
        │
        ├── 🌐 services/         ← API communication
        │   └── api.js           ← All API calls to backend
        │
        └── 📄 pages/            ← Different pages of the app
            ├── Login.js         ← Login page
            ├── Register.js      ← Registration page
            ├── Dashboard.js     ← Main dashboard (tasks, stats)
            ├── Tasks.js         ← Tasks page (placeholder)
            ├── NotFound.js      ← 404 error page
            ├── Auth.css         ← Styles for login/register
            ├── Dashboard.css    ← Styles for dashboard
            └── NotFound.css     ← Styles for 404 page
```

---

## 🔄 How It All Works Together

### 1. User Opens Website
```
Browser → http://localhost:3000 → Frontend (React)
```

### 2. User Logs In
```
Frontend (Login.js) 
  → Sends email & password
    → Backend (auth.js route)
      → Checks database (User.js model)
        → Returns JWT token
          → Frontend saves token
            → User is logged in!
```

### 3. User Adds a Task
```
Frontend (Dashboard.js)
  → User fills form and clicks "Add Task"
    → api.js sends request to backend
      → Backend (tasks.js route)
        → Creates new task (Task.js model)
          → Saves to MongoDB
            → Returns success
              → Frontend updates and shows new task
```

---

## 🎯 Key Files Explained

### Backend Files

#### `server.js` - The Brain
- Starts the Express server
- Connects to MongoDB
- Sets up all routes
- Handles errors

#### `models/User.js` - User Data Structure
- Defines how user data looks
- Handles password hashing
- Has methods like `comparePassword()`

#### `models/Task.js` - Task Data Structure
- Defines how task data looks
- Has fields: title, description, priority, dueDate, etc.
- Linked to User (each task belongs to a user)

#### `routes/auth.js` - Authentication
- `/api/auth/register` - Create new account
- `/api/auth/login` - Login to account
- `/api/auth/me` - Get current user info

#### `routes/tasks.js` - Task Operations
- `GET /api/tasks` - Get all tasks
- `POST /api/tasks` - Create new task
- `PUT /api/tasks/:id` - Update a task
- `DELETE /api/tasks/:id` - Delete a task
- `PATCH /api/tasks/:id/toggle` - Mark complete/incomplete

#### `middleware/auth.js` - Security Guard
- Checks if user is logged in before allowing access
- Validates JWT tokens
- Protects routes that need authentication

### Frontend Files

#### `App.js` - Main Controller
- Sets up React Router (navigation)
- Defines which URL shows which page
- Wraps everything in AuthProvider (login state)

#### `context/AuthContext.js` - Login State Manager
- Keeps track if user is logged in
- Stores user information
- Has login(), register(), logout() functions
- Shared across all components

#### `services/api.js` - Backend Communicator
- Has all functions to talk to backend
- Example: `taskService.getAllTasks()`
- Handles errors
- Adds authentication token to requests

#### `pages/Login.js` - Login Page
- Form for email and password
- Calls `login()` from AuthContext
- Redirects to dashboard on success

#### `pages/Dashboard.js` - Main Page
- Shows statistics (total, completed, pending tasks)
- Displays all tasks
- Has "Add Task" button and modal
- Filters (All, Active, Completed, High Priority)
- Complete and delete task buttons

---

## 🔌 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (protected)

### Tasks
- `GET /api/tasks` - Get all user's tasks (protected)
- `GET /api/tasks/stats` - Get task statistics (protected)
- `GET /api/tasks/:id` - Get single task (protected)
- `POST /api/tasks` - Create new task (protected)
- `PUT /api/tasks/:id` - Update task (protected)
- `PATCH /api/tasks/:id/toggle` - Toggle completion (protected)
- `DELETE /api/tasks/:id` - Delete task (protected)

### Users
- `GET /api/users/profile` - Get user profile (protected)
- `PUT /api/users/profile` - Update profile (protected)

**(protected) = Needs JWT token in Authorization header**

---

## 🎨 Customization Guide

### Change Colors
**File**: `frontend/src/App.css`
```css
:root {
  --primary: #4F46E5;      /* Change main color */
  --secondary: #06B6D4;    /* Change secondary color */
}
```

### Add New Task Category
1. **Backend**: Edit `backend/models/Task.js`
   ```javascript
   category: {
     enum: ['homework', 'project', 'exam', 'reading', 'other', 'newcategory']
   }
   ```

2. **Frontend**: Edit `frontend/src/pages/Dashboard.js`
   ```javascript
   <option value="newcategory">🎯 New Category</option>
   ```

### Change Database Name
**File**: `backend/.env`
```
MONGODB_URI=mongodb://localhost:27017/your_new_name
```

---

## 💡 Understanding the Data Flow

### Example: Adding a Task

1. **User Action**: User clicks "Add Task" and fills form
   
2. **Frontend**: `Dashboard.js`
   ```javascript
   const handleSubmit = async (e) => {
     await taskService.createTask(formData);
   }
   ```

3. **API Service**: `services/api.js`
   ```javascript
   createTask: async (taskData) => {
     const response = await api.post('/tasks', taskData);
   }
   ```

4. **Backend Route**: `routes/tasks.js`
   ```javascript
   router.post('/', async (req, res) => {
     const task = await Task.create({...req.body, userId: req.user._id});
   }
   ```

5. **Database**: MongoDB saves the task

6. **Response**: Backend returns saved task → Frontend updates UI

---

## 🚀 Development Workflow

### Making Changes

1. **Frontend Changes** (styling, UI, components)
   - Edit files in `frontend/src/`
   - Changes auto-reload! Just save and refresh browser

2. **Backend Changes** (routes, models, logic)
   - Edit files in `backend/`
   - Stop server (Ctrl+C)
   - Restart server (`npm start`)

3. **Database Changes** (structure, fields)
   - Edit `backend/models/`
   - Restart backend
   - May need to clear database for big changes

---

## 🐛 Debugging Tips

### Frontend Issues
- Open browser console (F12)
- Check "Console" tab for errors
- Check "Network" tab to see API requests

### Backend Issues
- Check terminal where backend is running
- Look for error messages
- Use `console.log()` to debug

### Database Issues
- Make sure MongoDB is running
- Check connection string in `.env`
- Use MongoDB Compass to view data

---

**Happy coding! 🎉**
