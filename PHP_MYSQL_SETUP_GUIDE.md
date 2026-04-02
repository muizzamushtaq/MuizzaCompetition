# 🎯 PHP + MySQL Local Database Setup Guide

**مقام پر ڈیٹا بیس کے ساتھ مکمل سسٹم**

---

## 📋 کیا ہمنے بنایا ہے (What We Built)

✅ **PHP Backend** - مکبر سرور
✅ **MySQL Local Database** - مقام پر ڈیٹا بیس  
✅ **User Registration** - نیا اکاؤنٹ بنانا
✅ **User Login** - لاگ ان کریں
✅ **Booking System** - بکنگ کریں
✅ **Database Validation** - ڈیٹا چیک کریں

---

## 🚀 SETUP INSTRUCTIONS (سیٹ اپ کی ہدایات)

### Step 1: Install XAMPP (Windows)

```
1. Download XAMPP from: https://www.apachefriends.org/
2. Download version: xampp-windows-x64-8.2.0 (or latest)
3. Install in C:\xampp\
4. Open XAMPP Control Panel
5. Start Apache and MySQL services
```

**یا Ubuntu/Linux کے لیے:**
```bash
sudo apt-get install apache2 mysql-server php php-mysql
```

---

### Step 2: Create Database

#### **Method 1: phpMyAdmin (Easiest)**

1. Open browser: `http://localhost/phpmyadmin`
2. Click "New" on left side
3. Database name: `wedding_photography`
4. Click "Create"
5. Copy all SQL from `database.sql` file
6. Go to "SQL" tab
7. Paste and click "Go"

#### **Method 2: Command Line**

```bash
mysql -u root -p

# پھر ان کمانڈز کو چلائیں:
CREATE DATABASE wedding_photography;
USE wedding_photography;
-- Copy and paste all SQL from database.sql here
```

---

### Step 3: Copy Project Files

```
C:\xampp\htdocs\muizza\  (یا اپنا path)
  ├── login.html
  ├── register.html
  ├── booking.html
  ├── index.html
  ├── backend/
  │   ├── config.php      ✅ Database connection
  │   ├── register.php    ✅ Registration handler
  │   ├── login.php       ✅ Login handler
  │   ├── booking.php     ✅ Booking handler
  │   ├── logout.php      ✅ Logout handler
  │   ├── check_auth.php  ✅ Auth checker
  │   ├── database.sql    ✅ Database schema
  │   └── models/
  ├── assets/
  │   ├── js/
  │   │   ├── booking.js  ✅ Updated for PHP
  │   │   └── ...
  │   └── css/
```

---

### Step 4: Update Config.php (اگر ضرورت ہو)

اگر آپ کو MySQL password ہے تو update کریں:

```php
// config.php میں تبدیل کریں:
define('DB_USER', 'root');       // اپنا username
define('DB_PASSWORD', '');       // اپنا password
define('DB_NAME', 'wedding_photography');
```

---

### Step 5: Start Development Server

```bash
# اگر port 3000 پر چلانا ہے:
cd C:\xampp\htdocs\muizza

# Command line میں:
php -S localhost:8000

# یا XAMPP میں Apache کو چلائیں اور براہ راست کھولیں:
http://localhost/muizza/login.html
```

---

## ✅ DATABASE STRUCTURE (ڈیٹا بیس کی ترتیب)

### USERS TABLE
```sql
id (int)                    -- صارف کی ID
name (varchar)              -- صارف کا نام
email (varchar, UNIQUE)     -- ای میل (منفرد)
password (varchar)          -- پاس ورڈ (Hashed)
phone (varchar)             -- فون نمبر
address (text)              -- پتہ
account_status (varchar)    -- حالت (active/inactive)
created_at (timestamp)      -- بنائی گئی تاریخ
```

### BOOKINGS TABLE
```sql
id (int)                    -- بکنگ کی ID
user_id (int)              -- صارف کی ID (users سے Connected)
reference_number (varchar) -- منفرد حوالہ نمبر
client_name (varchar)      -- کلائنٹ کا نام
client_email (varchar)     -- کلائنٹ کی ای میل
client_phone (varchar)     -- کلائنٹ کا فون
event_type (varchar)       -- ایونٹ کی قسم (wedding/engagement etc)
event_date (date)          -- ایونٹ کی تاریخ
event_location (varchar)   -- ایونٹ کی جگہ
package (varchar)          -- پیکج (basic/premium/deluxe)
special_requests (text)    -- خصوصی درخواست
booking_status (varchar)   -- حالت (pending/confirmed/cancelled)
created_at (timestamp)     -- بکنگ کی تاریخ
```

---

## 🔄 SYSTEM FLOW (سسٹم کا بہاؤ)

```
1️⃣  صارف ویب سائٹ پھول کھولے
    ↓
2️⃣  "Register" پر کلک کریں
    ↓
3️⃣  نام، ای میل، پاس ورڈ بھریں
    ↓
4️⃣  frontend → register.php → Database میں save
    ↓
5️⃣  صارف کو login page پر بھیجا جائے
    ↓
6️⃣  صارف اپنے credentials سے login کریں
    ↓
7️⃣  frontend → login.php → Database سے verification
    ↓
8️⃣  PHP Session بن جاتا ہے
    ↓
9️⃣  صارف Booking page پر جائے
    ↓
🔟  بکنگ فارم بھریں
    ↓
1️⃣1️⃣  frontend → booking.php (PHP session سے verify کیا جائے)
    ↓
1️⃣2️⃣  Database میں booking save
    ↓
1️⃣3️⃣  صارف کو confirmation دیا جائے
```

---

## 🧪 TESTING (ٹیسٹنگ)

### Test User 1: Register نیا صارف

```
1. http://localhost/muizza/register.html کھولیں
2. درج کریں:
   - Name: احمد علی
   - Email: ahmad@test.com
   - Phone: +92-3001234567
   - Password: Test@12345 (کم از کم 8 حروف)
3. "Create Account" پر کلک کریں
4. صارف کو booking page پر بھیجا جائے ✅
```

### Test User 2: Login موجودہ صارف

```
1. http://localhost/muizza/login.html کھولیں
2. درج کریں:
   - Email: ahmad@test.com
   - Password: Test@12345
3. "Login" پر کلک کریں
4. Booking form دکھے ✅
```

### Test User 3: بغیر Login بکنگ کریں

```
1. Cookies/Session صاف کریں
2. http://localhost/muizza/booking.html براہ راست کھولیں
3. Error message آنا چاہیے ✅
4. Login صفحہ پر redirect ہو ✅
```

### Test User 4: Book ایونٹ

```
1. Login کریں
2. Booking form میں:
   - Event Type: Wedding
   - Event Date: 15-06-2024
   - Package: Premium
   - Guest Count: 100
3. "Submit Booking" پر کلک کریں
4. Database میں save ہو ✅
5. Confirmation message آئے ✅
```

---

## 🔍 DATABASE میں ڈیٹا دیکھیں

### phpMyAdmin میں

```
1. http://localhost/phpmyadmin
2. بائیں جانب "wedding_photography" کھولیں
3. "users" table پر کلک کریں
4. تمام تخلیق شدہ صارفین دیکھیں ✅
```

### Command line میں

```sql
mysql -u root -p
USE wedding_photography;

-- تمام صارفین دیکھیں:
SELECT id, name, email, created_at FROM users;

-- ایک صارف کی تمام بکنگز دیکھیں:
SELECT * FROM bookings WHERE user_id = 1;

-- ایک ای میل سے بکنگ دیکھیں:
SELECT * FROM bookings WHERE client_email = 'ahmad@test.com';
```

---

## ⚠️ TROUBLESHOOTING (مسائل اور حل)

### مسئلہ 1: "Cannot connect to database"

```
✅ حل:
1. MySQL service چل رہا ہے؟ (XAMPP میں "MySQL" start کریں)
2. Local host port 3306 کھلا ہے؟
3. Database "wedding_photography" موجود ہے؟
4. Config.php میں password درست ہے؟
```

### مسئلہ 2: "Email already registered"

```
✅ حل:
1. دوسری ای میل استعمال کریں
2. یا database میں سے وہ صارف delete کریں:
   DELETE FROM users WHERE email = 'ahmad@test.com';
3. پھر دوبارہ register کریں
```

### مسئلہ 3: "Please login first" (Although logged in)

```
✅ حل:
1. Session timeout میں conversion ہو سکتی ہے
2. Browser cookies/cache صاف کریں (Ctrl+Shift+Delete)
3. دوبارہ login کریں
4. یا Session timeout config.php میں تبدیل کریں:
   define('SESSION_TIMEOUT', 86400); // 24 hours
```

### مسئلہ 4: "Blank page or errors"

```
✅ حل:
1. Browser console دیکھیں (F12 → Console)
2. Server error logs دیکھیں:
   C:\xampp\apache\logs\error.log
3. PHP syntax errors ہیں؟
4. php.ini میں error_reporting ON ہے؟
```

---

## 🛡️ SECURITY FEATURES (حفاظتی خصوصیات)

✅ **Password Hashing** - bcrypt سے 10 rounds
✅ **SQL Injection Prevention** - `real_escape_string()`
✅ **Session Management** - PHP sessions
✅ **Email Validation** - Valid email check
✅ **Password strength** - Minimum 8 characters
✅ **Account Status** - Active/Inactive states
✅ **Rate Limiting** - Can be added easily

---

## 📞 API ENDPOINTS (PHP)

### Register
```
POST ./backend/register.php
Content-Type: application/json

{
  "name": "احمد",
  "email": "ahmad@test.com",
  "password": "Test@12345",
  "confirmPassword": "Test@12345",
  "phone": "+92-3001234567"
}
```

### Login
```
POST ./backend/login.php
Content-Type: application/json

{
  "email": "ahmad@test.com",
  "password": "Test@12345"
}
```

### Create Booking
```
POST ./backend/booking.php
Content-Type: application/json
(PHP Session required)

{
  "clientName": "احمد",
  "clientEmail": "ahmad@test.com",
  "clientPhone": "+92-3001234567",
  "eventType": "wedding",
  "eventDate": "2024-06-15",
  "package": "premium",
  "eventLocation": "کراچی",
  "guestsCount": 100
}
```

### Check Auth Status
```
GET ./backend/check_auth.php
(PHP Session required)

Response:
{
  "success": true,
  "data": {
    "user_id": 1,
    "name": "احمد",
    "email": "ahmad@test.com"
  }
}
```

### Logout
```
POST ./backend/logout.php

Response:
{
  "success": true,
  "message": "آپ لاگ آؤٹ ہو گئے"
}
```

---

## 🎯 QUICK START CHECKLIST

- [ ] XAMPP install کریں
- [ ] Apache اور MySQL start کریں
- [ ] Database بنائیں (SQL import)
- [ ] Files copy کریں
- [ ] config.php میں database credentials دیں
- [ ] http://localhost:8000 (یا اپنا port) کھولیں
- [ ] Register صفحہ test کریں
- [ ] Login صفحہ test کریں
- [ ] Booking فارم test کریں
- [ ] Database میں ڈیٹا دیکھیں ✅

---

## 📚 FILES REFERENCE

| فائل | مقصد |
|------|------|
| `backend/config.php` | Database connection اور helpers |
| `backend/register.php` | نیے صارفین کی رجسٹریشن |
| `backend/login.php` | صارفین کی لاگ ان |
| `backend/booking.php` | بکنگ کی جمع کرانا |
| `backend/check_auth.php` | سیشن کی تصدیق |
| `backend/logout.php` | صارف کو لاگ آؤٹ کرنا |
| `backend/database.sql` | Database schema |
| `assets/js/booking.js` | بکنگ form handler (Updated) |
| `login.html` | لاگ ان فارم (Updated) |
| `register.html` | رجسٹریشن فارم (Updated) |
| `booking.html` | بکنگ فارم |

---

## ✅ FINAL STATUS

```
✅ PHP Backend Setup
✅ MySQL Local Database  
✅ User Registration System
✅ User Login System
✅ Booking System
✅ Session Management
✅ Database Validation
✅ Error Handling
✅ Urdu Support (UTF-8)
✅ Ready for Production* (*With additional security)
```

---

**اگر کوئی مسئلہ ہو تو:**
1. PHP error logs دیکھیں
2. Browser console میں errors دیکھیں
3. Database connection ٹیسٹ کریں
4. Session cookies چیک کریں

**نیکی سے کوڈنگ!** 🚀
