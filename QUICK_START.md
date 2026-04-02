# 🎯 QUICK START GUIDE - PHP + MySQL سسٹم

**مختصر آغاز کی رہنمائی**

---

## 5 منٹ میں سیٹ اپ

### 1️⃣ XAMPP ڈاؤن لوڈ اور انسٹال کریں

```
1. https://www.apachefriends.org ٹھیک کریں
2. XAMPP Windows version ڈاؤن لوڈ کریں
3. Install کریں C:\xampp\ میں
4. Control Panel کھولیں
5. "Apache" اور "MySQL" کو START کریں
```

### 2️⃣ ڈیٹا بیس بنائیں

```
1. براہ راست کھولیں: http://localhost/phpmyadmin
2. Left میں "New" کلک کریں
3. نام: wedding_photography
4. "Create" کلک کریں
5. "SQL" tab کھولیں
6. backend/database.sql کو copy paste کریں
7. Execute کریں
```

### 3️⃣ فائلیں کاپی کریں

```
آپ کی فائلیں یہاں رکھیں:
C:\xampp\htdocs\muizza\

فائل لسٹ:
✅ login.html
✅ register.html
✅ booking.html
✅ index.html
✅ backend/ (مکمل فولڈر)
✅ assets/ (مکمل فولڈر)
```

### 4️⃣ سرور چلائیں

```
آپشن A - Pure PHP:
cd C:\xampp\htdocs\muizza
php -S localhost:8000

آپشن B - Apache through XAMPP:
Apache کو start رکھیں
براہ راست http://localhost/muizza کھولیں
```

### 5️⃣ تصدیق کریں

```
براہ راست کھولیں:
http://localhost:8000/verify_system.html

تمام تیسٹ چلائیں اور دیکھیں ✅
```

---

## 📱 صفحات کی لسٹ

```
LIVE URLs:

✅ Verification  → http://localhost:8000/verify_system.html
✅ Login        → http://localhost:8000/login.html
✅ Register     → http://localhost:8000/register.html
✅ Booking      → http://localhost:8000/booking.html
✅ Home         → http://localhost:8000/index.html
```

---

## 👤 ٹیسٹ صارفین

### ٹیسٹ صارف 1:
```
Email: ahmad@test.com
Password: Test@12345 (or any 8+ chars)
(یہ صارف پہلے سے database میں موجود ہے)
```

### ٹیسٹ صارف 2:
```
براہ راست رجسٹر کریں:
1. http://localhost:8000/register.html
2. نام، ای میل، رپاس ورڈ بریں
3. "Create Account" کلک کریں
```

---

## 🔄 کیسے کام کرتا ہے؟

```
REGISTER:
User Form → browser → HTTP POST → backend/register.php 
→ Database میں save → PHP Session → Redirect to booking

LOGIN:
User Form → browser → HTTP POST → backend/login.php 
→ Database سے verify → PHP Session → Redirect to booking

BOOKING:
User Form → browser → HTTP POST → backend/booking.php 
→ Session سے user_id لیں → Database میں save → Confirmation
```

---

## ✅ CHECK کریں کہ کام کر رہا ہے

### CLI میں:
```bash
# Database میں صارفین دیکھیں:
mysql -u root
USE wedding_photography;
SELECT * FROM users;
SELECT * FROM bookings;
```

### phpMyAdmin میں:
```
1. http://localhost/phpmyadmin
2. wedding_photography → users table
3. تمام صارفین دیکھیں ✅
```

### Browser میں:
```
1. Register کریں
2. Login کریں
3. Booking کریں
4. Reference number copy کریں
5. Database میں دیکھیں ✅
```

---

## 🆘 مسائل اور حل

### 🔴مسئلہ: "Cannot connect to MySQL"
```
✅ حل:
1. XAMPP میں MySQL start کا دیکھیں
2. Port 3306 خالی ہے یا نہیں check کریں
3. config.php میں password check کریں
```

### 🔴 مسئلہ: "Please login first"
```
✅ حل:
1. Browser cookies clear کریں
2. دوبارہ register/login کریں
3. Cookie settings check کریں
```

### 🔴 مسئلہ: "Blank page or error"
```
✅ حل:
1. F12 → Console دیکھیں
2. PHP errors check کریں
3. File permissions check کریں
4. database.sql properly import ہے یا نہیں
```

---

## 📊 اہم Commands

### MySQL میں:
```sql
-- صارفین دیکھیں
SELECT id, name, email FROM users;

-- ایک صارف کی بکنگز
SELECT * FROM bookings WHERE user_id = 1;

-- تمام بکنگز
SELECT COUNT(*) as total_bookings FROM bookings;

-- صارف delete کریں
DELETE FROM users WHERE email = 'test@test.com';
```

### Bash/Terminal میں:
```bash
# Server کو localhost:9000 پر چلائیں
cd C:\xampp\htdocs\muizza
php -S localhost:9000

# PHP version check کریں
php -v

# Composer (installed ہے تو)
composer install
```

---

## 🎯 FILES SUMMARY

```
📁 root
├── 📄 login.html              ← Login صفحہ
├── 📄 register.html           ← Register صفحہ
├── 📄 booking.html            ← Booking صفحہ
├── 📄 verify_system.html      ← Verification صفحہ ✅
├── 📄 index.html              ← Home صفحہ

├── 📁 backend/                ← PHP سرور
│   ├── 📄 config.php          ← Database اور helpers
│   ├── 📄 register.php        ← Registration
│   ├── 📄 login.php           ← Login
│   ├── 📄 booking.php         ← Booking save
│   ├── 📄 check_auth.php      ← Auth checker
│   ├── 📄 logout.php          ← Logout
│   └── 📄 database.sql        ← Database schema

├── 📁 assets/
│   ├── 📁 css/ (styles)
│   ├── 📁 js/  (scripts)
│   └── 📁 images/

└── 📁 media/  (photos)
```

---

## 🚀 NEXT STEPS

1. ✅ Setup مکمل کریں
2. ✅ Verification صفحہ test کریں
3. ✅ Register اور Login test کریں
4. ✅ Booking form test کریں
5. ✅ Database میں data دیکھیں
6. 📝 اپنے ڈیزائن میں اضافات کریں
7. 🔐 Production کے لیے تیاری کریں

---

## 📞 مدد چاہیے؟

```
اگر کوئی مسئلہ ہے:

1. Browser Console دیکھیں (F12)
2. PHP error logs check کریں
3. Database connection verify کریں
4. File paths check کریں
5. Permissions check کریں

یہ سب فائلیں UTF-8 encoding میں ہیں ✅
```

---

## 🎉 تیار ہیں!

```
✅ PHP Backend        - مکمل
✅ MySQL Database    - تیار
✅ Registration      - فعال
✅ Login             - فعال
✅ Booking System    - فعال
✅ Verification Page - موجود

👉 اب شروع کریں!
```

---

**شھادی کی فوٹوگرافی بکنگ سسٹم - مکمل اور تیار** 🎊
