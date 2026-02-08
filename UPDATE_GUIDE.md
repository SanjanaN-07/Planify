# 🎨 Planify V2 - Update Guide

## ✨ What's New in V2?

### 🏠 **Landing Page with Rotating Quotes**
- Beautiful homepage with your logo
- Motivational quotes that change every 5 seconds
- Features section explaining what Planify offers
- "How It Works" guide for new users

### 🎯 **New Pages**
- **About** - Learn about Planify's mission and features
- **Quotes** - Browse 20+ inspirational quotes by category
- **G.K** - Student tips on studying, productivity, time management, and wellness

### 🎨 **Enhanced Design**
- Professional navigation bar with logo
- Login/Register pages now display "Planify" branding
- Logo integrated throughout the website
- Smooth animations and transitions
- Fully responsive for all devices

### 📚 **Quote Features**
- 20+ motivational quotes for students
- Filter by category (Motivation, Success, Education, Confidence)
- Rotating quotes on homepage
- Beautiful card design

### 🧠 **G.K Section**
- Study tips & techniques
- Productivity hacks
- Exam preparation strategies
- Time management advice
- Student wellness tips

---

## 🔄 How to Update Your Current Installation

### Option 1: Fresh Installation (Recommended)

1. **Download** the new `planify-v2.zip` file
2. **Extract** it to a new location
3. **Copy your .env file** from old backend to new backend
4. **Install dependencies:**
   ```bash
   cd planify/backend
   npm install
   cd ../frontend
   npm install
   ```
5. **Run the servers:**
   - Backend: `cd backend && npm start`
   - Frontend: `cd frontend && npm start`

### Option 2: Update Existing Files

1. **Download** `planify-v2.zip`
2. **Extract** it
3. **Copy** these NEW files to your existing project:
   - `frontend/public/logo.png`
   - `frontend/src/pages/Home.js`
   - `frontend/src/pages/Home.css`
   - `frontend/src/pages/About.js`
   - `frontend/src/pages/Quotes.js`
   - `frontend/src/pages/GK.js`
   - `frontend/src/pages/InfoPages.css`

4. **Replace** these EXISTING files:
   - `frontend/src/App.js`
   - `frontend/src/pages/Login.js`
   - `frontend/src/pages/Register.js`
   - `frontend/src/pages/Auth.css`

5. **Restart** your frontend server

---

## 🎯 Quick Test

After updating:

1. Open http://localhost:3000
2. You should see the new homepage with logo and rotating quotes
3. Click "About", "Quotes", "G.K" in the navigation bar
4. Try "Login / Register" - should show logo and "Planify" branding

---

## 📋 New Features Summary

| Feature | Description |
|---------|-------------|
| Homepage | Landing page with rotating quotes and features |
| Navigation | Professional navbar on all pages |
| Logo | Your custom logo integrated throughout |
| About Page | Information about Planify |
| Quotes Page | 20+ categorized motivational quotes |
| G.K Page | Study tips and student advice |
| Enhanced Auth | Login/Register pages with logo and branding |

---

## 🎨 Customization

### Change Colors
Edit `frontend/src/pages/Home.css` and look for:
```css
background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
```

### Add More Quotes
Edit `frontend/src/pages/Home.js` and `frontend/src/pages/Quotes.js`

### Add More G.K Content
Edit `frontend/src/pages/GK.js` in the `content` object

---

## 🆘 Troubleshooting

**Issue: Logo not showing**
- Make sure `logo.png` is in `frontend/public/` folder
- Try hard refresh (Ctrl + F5)

**Issue: New pages showing 404**
- Make sure you updated `App.js` with new routes
- Restart frontend server

**Issue: Styles not applying**
- Clear browser cache (Ctrl + Shift + Delete)
- Hard refresh (Ctrl + F5)

---

**Enjoy the new and improved Planify! 🎉**
