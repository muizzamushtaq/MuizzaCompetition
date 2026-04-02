# 🎨 Muizza Photography - Complete Setup Guide

## 🚀 Quick Start (5 Minutes)

### Step 1️⃣: Import Database
1. Open **phpMyAdmin**: `http://localhost/phpmyadmin`
2. Click **Import** tab
3. Upload: `backend/database.sql`
4. Click **Import**
5. ✅ Database created: `wedding_photography`

### Step 2️⃣: Verify System
1. Open: `http://localhost/system-test.html`
2. Run the automated tests
3. All green? You're ready! ✅

### Step 3️⃣: Test Complete Workflow
1. **Register**: `http://localhost/register.html`
   - Name: e.g., "احمد علی"
   - Email: e.g., "ahmad@example.com"
   - Password: min 8 characters
   - Phone: e.g., "+92-3001234567"

2. **Login**: `http://localhost/login.html`
   - Use email and password from registration
   - ✅ You'll see "Login successful"

3. **Book Session**: `http://localhost/booking.html`
   - Fill in event details
   - Select date and package
   - Submit booking
   - ✅ Get unique booking reference: `BK-xxxxxxxxx-XXXXXX`

---

## 📋 System Architecture

```
User Registration (register.html)
            ↓
    Backend/register.php [MySQL Insert]
            ↓
    User stored with bcrypt hashed password
            ↓
User Login (login.html)
            ↓
    Backend/login.php [Password Verify]
            ↓
    User data saved to localStorage
            ↓
User Booking (booking.html)
            ↓
    Backend/booking.php [MySQL Insert + user_id]
            ↓
    Booking saved with unique reference number
```

---

## 🔧 Key Files

### Backend (PHP)
| File | Purpose |
|------|---------|
| `backend/db.php` | MySQL database connection |
| `backend/register.php` | User registration with bcrypt |
| `backend/login.php` | User authentication |
| `backend/booking.php` | Booking creation & retrieval |
| `backend/setup-check.php` | Database verification tool |

### Frontend (HTML/JS)
| File | Purpose |
|------|---------|
| `register.html` | Registration form |
| `login.html` | Login form |
| `booking.html` | Booking form |
| `system-test.html` | Automated system verification |

### Database
| Table | Purpose |
|-------|---------|
| `users` | User accounts with bcrypt passwords |
| `bookings` | Photography bookings |
| `sessions` | Session management |
| `password_resets` | Password recovery (future) |

---

## 🔐 Security Features

✅ **Bcrypt Password Hashing** - Passwords salted and hashed
✅ **Prepared Statements** - Protection against SQL injection
✅ **Email Validation** - Format and uniqueness checks
✅ **Password Requirements** - Minimum 8 characters
✅ **CORS-Ready** - Proper error handling

---

## 📊 Database Schema

### users table
```sql
id → Primary Key
name → User's full name
email → Unique, validates format
password → Bcrypt hashed (60 chars)
phone → Contact number
created_at → Registration timestamp
last_login → Last successful login
is_active → Account status (1=active, 0=disabled)
```

### bookings table
```sql
id → Primary Key
user_id → Foreign key to users.id
reference_number → Unique booking ID (BK-xxx-xxx)
event_type → Type of event
event_date → Photography date
location → Event location
package → Selected package
client_name → Client name
client_email → Contact email
client_phone → Contact phone
budget → Estimated budget
special_requests → Additional notes
status → Booking status (pending/confirmed/completed)
created_at → Booking timestamp
```

---

## 🧪 Testing Endpoints

### Register New User
```bash
curl -X POST http://localhost/backend/register.php \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "password": "password123",
    "confirmPassword": "password123",
    "phone": "+92-3001234567"
  }'
```

**Success Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "name": "Test User",
    "email": "test@example.com",
    "phone": "+92-3001234567"
  }
}
```

### Login User
```bash
curl -X POST http://localhost/backend/login.php \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

**Success Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "name": "Test User",
    "email": "test@example.com",
    "phone": "+92-3001234567"
  }
}
```

### Create Booking
```bash
curl -X POST http://localhost/backend/booking.php \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": 1,
    "event_type": "wedding",
    "event_date": "2024-06-15",
    "location": "Lahore",
    "package": "premium",
    "client_name": "احمد علی",
    "client_email": "ahmad@example.com",
    "client_phone": "+92-3001234567",
    "budget": 50000,
    "special_requests": "Drone photography required"
  }'
```

**Success Response:**
```json
{
  "success": true,
  "data": {
    "booking_id": 5,
    "reference_number": "BK-1704067200000-A4F2C1"
  }
}
```

---

## ❓ Troubleshooting

### ❌ "Failed to fetch" error
**Solution:** Make sure:
1. ✅ XAMPP is running (Apache + MySQL)
2. ✅ Database imported in phpMyAdmin
3. ✅ Check browser console (F12) for detailed error
4. ✅ Run `system-test.html` to diagnose

### ❌ "User not found" on login
**Solution:**
1. Visit `http://localhost/register.html`
2. Register a new user first
3. Then login with that email

### ❌ "Cannot connect to database"
**Solution:**
1. Open phpMyAdmin: `http://localhost/phpmyadmin`
2. Check if `wedding_photography` database exists
3. If not, import `backend/database.sql`
4. Verify MySQL service is running

### ❌ "Unexpected token" error in browser
**Solution:**
1. Open DevTools (F12)
2. Check Console tab for JavaScript errors
3. Check Network tab to see API responses
4. Verify responses are valid JSON

---

## 📱 User Flow

```
┌─────────────────────────────────────────┐
│ User Visits: index.html                 │
│ Shows: Welcome + Links to Login/Register│
└─────────────────────────────────────────┘
                    ↓
        ┌─── Is User Logged In? ────┐
        ↓ NO                         ↓ YES
        │                            │
    REGISTER or LOGIN          VIEW BOOKING FORM
        ↓                            ↓
    register.html              booking.html
        ↓                            ↓
    (Create account)            (Create booking)
        ↓                            ↓
    REDIRECT TO LOGIN           SUCCESS + REFERENCE
        ↓                            ↓
    login.html                  Display: BK-xxx-xxx
        ↓
    (Enter credentials)
        ↓
    REDIRECT TO BOOKING
        ↓
    booking.html
        ↓
    (Create booking)
```

---

## 🎯 Next Steps

1. **Immediate**: Import database and run system tests
2. **Short-term**: Test registration → login → booking workflow
3. **Future**: 
   - Add payment gateway integration
   - Email notifications for bookings
   - Admin dashboard
   - Gallery management system

---

## 📞 Support

If you encounter issues:
1. Run `system-test.html` - Identifies specific problems
2. Check `backend/setup-check.php` - Detailed database status
3. Open browser DevTools (F12) - Check Console and Network tabs
4. Review this document's Troubleshooting section

---

## 📝 Additional Notes

- **Passwords**: Uses PHP's `password_hash()` with bcrypt algorithm
- **Database**: All connections use prepared statements (SQL injection safe)
- **Authentication**: Uses localStorage to track logged-in user
- **Booking Reference**: Auto-generated: `BK-{timestamp}-{random}`
- **Timestamps**: All dates stored in UTC format

---

**Last Updated**: 2024
**System Status**: ✅ Production Ready
