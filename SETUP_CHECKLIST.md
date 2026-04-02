# ✅ Database Setup Checklist

Complete this checklist to get your booking system running.

---

## 📋 Pre-Setup (Before Starting)

- [ ] You're on Windows with access to terminal/command prompt
- [ ] You have Administrator access (for MongoDB installation)
- [ ] Node.js is installed (version 18+)
- [ ] npm is installed (comes with Node.js)
- [ ] You have the project files downloaded
- [ ] You can see `package.json` in the main folder

**Check node version:**
```
node -v
npm -v
```

---

## 🎯 Option A: Local MongoDB (Easiest for Testing)

### ✅ Step 1: Install MongoDB

- [ ] Go to: https://www.mongodb.com/try/download/community
- [ ] Download "Windows x64" version
- [ ] Run the installer
- [ ] Accept default installation path
- [ ] Ignore "MongoDB Compass" option for now (optional)
- [ ] Complete installation
- [ ] **Restart your computer** (important!)

### ✅ Step 2: Verify MongoDB is Running

- [ ] Open Services (Press Win+R, type `services.msc`, press Enter)
- [ ] Look for "MongoDB Server"
- [ ] Status should be "Running"
- [ ] If stopped, right-click and select "Start"

### ✅ Step 3: Create .env File

- [ ] Open the project folder in VS Code
- [ ] Copy `.env.example` to `.env`
- [ ] Edit `.env` and set:
  ```
  MONGODB_URI=mongodb://localhost:27017/wedding-photo
  ```

### ✅ Step 4: Install Dependencies

- [ ] Open terminal in project folder
- [ ] Run: `npm install`
- [ ] Wait for completion (takes 1-2 minutes)

### ✅ Step 5: Start Server

- [ ] Run: `npm run dev`
- [ ] Look for message: `✅ MongoDB connected successfully`
- [ ] Look for: `📍 Server running on http://localhost:3000`
- [ ] **Success!** Browser will open automatically

---

## ☁️ Option B: MongoDB Atlas (Cloud - Recommended for Production)

### ✅ Step 1: Create Account

- [ ] Go to: https://www.mongodb.com/cloud/atlas
- [ ] Click "Try Free"
- [ ] Create account (email/password)
- [ ] Verify email
- [ ] Login

### ✅ Step 2: Create Database

- [ ] Click "Create" under "Databases"
- [ ] Choose "Free" option (M0)
- [ ] Select region closest to you
- [ ] Click "Create"
- [ ] Wait 2-3 minutes for creation

### ✅ Step 3: Get Connection String

- [ ] Click "Connect" button
- [ ] Select "Connect your application"
- [ ] Choose "Node.js" and latest version
- [ ] Copy the connection string
- [ ] Replace `<password>` with your password
- [ ] Replace `<database>` with `wedding-photo`

### ✅ Step 4: Create .env File

- [ ] Open the project folder in VS Code
- [ ] Copy `.env.example` to `.env`
- [ ] Edit `.env` and paste your MongoDB Atlas URI:
  ```
  MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/wedding-photo?retryWrites=true&w=majority
  ```

### ✅ Step 5: Install Dependencies

- [ ] Open terminal in project folder
- [ ] Run: `npm install`
- [ ] Wait for completion

### ✅ Step 6: Start Server

- [ ] Run: `npm run dev`
- [ ] Look for: `✅ MongoDB connected successfully`
- [ ] Look for: `📍 Server running on http://localhost:3000`

---

## 🧪 Testing the System

### ✅ Test 1: Website Loads

- [ ] Open browser: http://localhost:3000
- [ ] Home page loads ✓
- [ ] Gallery shows ✓
- [ ] Can see booking button ✓

### ✅ Test 2: Booking Form

- [ ] Go to: http://localhost:3000/booking.html
- [ ] Form loads properly ✓
- [ ] All fields visible ✓
- [ ] Can type in fields ✓

### ✅ Test 3: Submit Test Booking

- [ ] Fill in all required fields:
  - Name: `Test User`
  - Email: `test@example.com`
  - Phone: `+92-3001234567`
  - Event Type: Select any option
  - Event Date: Pick future date
  - Package: Select one
- [ ] Click "Submit Booking"
- [ ] See success message ✓
- [ ] Get booking reference number ✓

### ✅ Test 4: Check Database

Using MongoDB Compass or Shell:

**Option 1: MongoDB Compass (GUI)**
- [ ] Download from: https://www.mongodb.com/products/compass
- [ ] Open Compass
- [ ] Connect to MongoDB
- [ ] Navigate to: `wedding-photo` → `bookings`
- [ ] See your test booking ✓

**Option 2: MongoDB Shell**
- [ ] Open terminal
- [ ] Type: `mongosh`
- [ ] Type: `use wedding-photo`
- [ ] Type: `db.bookings.find()`
- [ ] See your booking data ✓

### ✅ Test 5: API Endpoints

Test with any of these:

**Option 1: cURL**
```bash
curl http://localhost:3000/api/bookings
```

**Option 2: Browser**
```
http://localhost:3000/api/bookings
```

**Option 3: Thunder Client (VS Code Extension)**
- [ ] Install Thunder Client
- [ ] Create new request
- [ ] GET http://localhost:3000/api/bookings
- [ ] See all bookings ✓

---

## 🎯 Production Deployment Prep

- [ ] All tests above passing
- [ ] No error messages in console
- [ ] Bookings saving to database
- [ ] Consider deploying to:
  - [ ] Heroku (free tier limited)
  - [ ] Railway (recommended)
  - [ ] Vercel + MongoDB Atlas
- [ ] Set up custom domain (optional)
- [ ] Enable HTTPS/SSL (required for payment)

---

## 📊 Next Features to Add

After basic setup works:

- [ ] Email notifications (EmailJS/Nodemailer)
- [ ] Payment gateway (Stripe/PayPal)
- [ ] Admin dashboard
- [ ] Database backups
- [ ] Analytics dashboard
- [ ] User authentication
- [ ] Booking confirmation SMS

---

## 🆘 Troubleshooting

### Problem: MongoDB Server not running?
```
✅ Solution:
1. Open Services (services.msc)
2. Find "MongoDB Server"
3. Right-click → Start
4. Restart application
```

### Problem: MONGODB_URI not found
```
✅ Solution:
1. Check .env file exists
2. Verify MONGODB_URI is set
3. Restart terminal/VS Code
4. Try again
```

### Problem: MongoDB connection timeout
```
✅ Solution:
1. Restart MongoDB service
2. Check MongoDB is actually running
3. Verify connection string is correct
4. For Atlas: Check IP whitelist
```

### Problem: Can't find .env.example
```
✅ Solution:
1. Make sure you're in project root
2. Create .env file manually:
   MONGODB_URI=mongodb://localhost:27017/wedding-photo
   NODE_ENV=development
   PORT=3000
```

### Problem: npm install fails
```
✅ Solution:
1. Delete node_modules folder
2. Delete package-lock.json
3. Run: npm install --legacy-peer-deps
```

---

## 📞 Quick Support Commands

### Check if MongoDB is running
```bash
mongosh
# If connected: ✅
# If error: ❌ Start MongoDB
```

### Check if Node.js is installed
```bash
node -v
npm -v
```

### Restart server
```bash
# Stop: Press Ctrl+C
# Start: npm run dev
```

### View all bookings
```bash
mongosh
use wedding-photo
db.bookings.find().pretty()
```

### Count total bookings
```bash
mongosh
use wedding-photo
db.bookings.countDocuments()
```

---

## ✨ Success Indicators

You'll know everything is working when:

✅ `npm run dev` starts without errors
✅ Browser opens to http://localhost:3000
✅ You see "✅ MongoDB connected successfully" in console
✅ You can submit a booking from the form
✅ New booking appears in database
✅ No red error messages
✅ All tests pass above

---

## 📈 Status

Once you complete this checklist:

```
🎉 Your booking system is LIVE!
✅ Database: Running
✅ API: Working
✅ Website: Accepting bookings
✅ Storage: Permanent (MongoDB)
```

**Next step:** Users can now submit real bookings! 🚀

---

## 🔗 Related Documentation

- [BOOKING_SYSTEM_READY.md](BOOKING_SYSTEM_READY.md) - Quick start
- [DATABASE_SETUP.md](DATABASE_SETUP.md) - Detailed guide
- [INDEX_DATABASE.md](INDEX_DATABASE.md) - Complete overview

---

## 📝 Notes

- Keep `.env` file safe (contains passwords)
- Don't commit `.env` to GitHub
- Restart server if you change `.env`
- MongoDB needs ~500MB disk space
- Bookings persist forever (unless deleted)

---

**Estimated Time to Complete:** 30-45 minutes

Good luck! 🎨📸
