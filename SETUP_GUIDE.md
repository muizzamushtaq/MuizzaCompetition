# 🎨 MUIZZA PHOTOGRAPHY BOOKING SYSTEM - SETUP GUIDE

## ✅ What's Ready

Your PHP + MySQL booking system is now fully configured with:

### 🗂️ **Database**
- **Database Name:** `wedding_photography`
- **Tables:** users, bookings, sessions, password_resets
- **Status:** Import the backend/database.sql file in phpMyAdmin

### 🔐 **Authentication System (PHP)**
- **Registration:** `backend/register.php`
  - Register new users with name, email, password, phone
  - Passwords are encrypted with bcrypt
  
- **Login:** `backend/login.php`
  - Login with email and password
  - User data stored in browser localStorage
  
- **Booking:** `backend/booking.php`
  - Create, read bookings
  - Must be logged in to book
  - Auto-generates reference numbers

---

## 🚀 **HOW TO USE**

### **Step 1: Import Database**
1. Open phpMyAdmin (http://localhost/phpmyadmin)
2. Click Import
3. Upload `backend/database.sql`
4. Click Import button

### **Step 2: TEST SYSTEM**
Run this URL to check database:
```
http://localhost/backend/setup-check.php
```

### **Step 3: Register a User**
1. Go to: `http://localhost/register.html`
2. Fill in: Name, Email, Password (8+ chars), Phone
3. Click "Create Account"
4. ✅ Success! Now login

### **Step 4: Login**
1. Go to: `http://localhost/login.html`
2. Enter email and password used during registration
3. Click "Login"
4. ✅ Logged in! User data stored in localStorage

### **Step 5: Create a Booking**
1. Go to: `http://localhost/booking.html`
2. Fill in booking form (Event type, date, package, etc)
3. Click "Proceed to Payment"
4. ✅ Booking saved! Get reference number

---

## 📊 **DATABASE FLOW**

```
User Registration (register.php)
    ↓
User Login (login.php) → Store in localStorage
    ↓
Create Booking (booking.php) → Save with user_id
```

---

## 🔧 **KEY FILES**

| File | Purpose |
|------|---------|
| `backend/register.php` | User Registration |
| `backend/login.php` | User Login |
| `backend/booking.php` | Booking CRUD |
| `backend/db.php` | Database Connection |
| `assets/js/booking.js` | Booking Form Logic |
| `backend/database.sql` | Database Schema |

---

## 📱 **API ENDPOINTS**

### Register User
```
POST /backend/register.php
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "confirmPassword": "password123",
  "phone": "+92-3001234567"
}
```

### Login User  
```
POST /backend/login.php
{
  "email": "john@example.com",
  "password": "password123"
}
```

### Create Booking
```
POST /backend/booking.php
{
  "user_id": 1,
  "clientName": "John Doe",
  "clientEmail": "john@example.com",
  "clientPhone": "+92-3001234567",
  "eventType": "wedding",
  "eventDate": "2024-12-25",
  "package": "premium"
}
```

### Get User Bookings
```
GET /backend/booking.php?user_id=1
```

---

## ⚙️ **DATABASE CREDENTIALS**

```
Host: localhost
User: root
Password: (empty - XAMPP default)
Database: wedding_photography
```

---

## ❓ **ERROR TROUBLESHOOTING**

### "failed to fetch" error
✅ **Solutions:**
- Make sure you're logged in first
- Check browser console for exact error message
- Verify database connection (run setup-check.php)
- Ensure user_id is saved in localStorage

### "Database connection failed"
✅ **Solutions:**
- Start XAMPP Apache & MySQL
- Make sure wedding_photography database exists
- Run setup-check.php to verify

### "Email already registered"
✅ **Solution:**
- Use a different email address
- Or login with existing email

---

## 📋 **SYSTEM WORKFLOW**

```
1. User Visits register.html
   ↓
2. Fills Form & Clicks "Create Account"
   ↓
3. PHP Validates & Creates User in Database
   ↓
4. User Redirected to login.html
   ↓
5. User Enters Email & Password
   ↓
6. PHP Validates Password (bcrypt)
   ↓
7. User Data + ID Stored in localStorage
   ↓
8. User Can Now Visit booking.html
   ↓
9. Booking Form Auto-fills User Data
   ↓
10. User Submits Booking
   ↓
11. PHP Creates Booking with user_id
   ↓
12. Booking Reference Generated & Returned
✅ Done!
```

---

## 🎯 **NEXT STEPS**

1. ✅ Import database.sql
2. ✅ Test system: backend/setup-check.php
3. ✅ Register user at register.html
4. ✅ Login at login.html
5. ✅ Create booking at booking.html
6. ✅ View bookings in database

---

**Everything is ready! Start from Step 1: Import Database** 🚀
