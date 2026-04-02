# 📊 Database Setup Guide - Booking Storage

Your Muizza Ahmad Photography website now has **full booking database support**! All bookings are automatically saved to MongoDB.

## 🎯 Quick Start

### Option 1: Local MongoDB (Easiest for Development)

#### Windows:
```bash
# 1. Download and install MongoDB Community from:
# https://www.mongodb.com/try/download/community

# 2. After installation, MongoDB starts automatically on port 27017

# 3. In your project, create a .env file (copy from .env.example):
MONGODB_URI=mongodb://localhost:27017/wedding-photo

# 4. Install dependencies:
npm install

# 5. Start the server:
npm run dev
```

#### Mac:
```bash
# Using Homebrew:
brew tap mongodb/brew
brew install mongodb-community
brew services start mongodb-community

# Then follow the same steps as Windows above
```

#### Linux:
```bash
# Ubuntu/Debian:
sudo apt-get install mongodb

# Or using snap:
sudo snap install mongodb

# Start MongoDB:
sudo systemctl start mongodb
```

### Option 2: MongoDB Atlas (Cloud - Recommended for Production)

1. **Create a free account**: https://www.mongodb.com/cloud/atlas
2. **Create a new project and cluster** (free tier available)
3. **Get connection string**:
   - Go to "Database" → "Databases" → "Connect"
   - Select "Connect your application"
   - Copy the connection string
   - Replace `<password>` and `<database>`

4. **Update .env file**:
```
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/wedding-photo?retryWrites=true&w=majority
```

5. **Install dependencies and start**:
```bash
npm install
npm run dev
```

---

## 🗄️ Database Structure

### Bookings Collection

```javascript
{
  _id: ObjectId,                    // MongoDB ID
  reference: "BK-1704067200000-XYZ", // Unique booking reference
  
  // Client Information
  clientName: "Fatima Khan",
  clientEmail: "fatima@example.com",
  clientPhone: "+92-3001234567",
  clientAddress: "Lahore, Pakistan",
  
  // Event Information
  eventType: "wedding",              // wedding, engagement, mehndi, bridal-shoot, outdoor
  eventDate: Date(2024-06-15),
  eventLocation: "Lahore",
  eventDetails: "Nikah ceremony and reception",
  
  // Package Information
  package: "premium",                // basic, premium, deluxe
  packagePrice: 450000,              // PKR currency
  
  // Payment Information
  paymentPlan: "full",               // full, half, installment
  totalAmount: 450000,
  paidAmount: 0,
  paymentStatus: "pending",          // pending, partial, paid, cancelled
  paymentMethod: null,               // stripe, paypal, bank-transfer, cash, jazz-cash, easypaisa
  transactionId: null,
  
  // Booking Status
  status: "pending",                 // pending, confirmed, completed, cancelled
  confirmationSentAt: null,
  
  // User & Metadata
  userId: ObjectId,                  // If user is logged in
  notes: "Request drone photography",
  customizations: {
    videography: true,
    droneShots: true,
    albums: 5
  },
  cancellationReason: null,
  cancelledAt: null,
  
  // Timestamps
  createdAt: Date,
  updatedAt: Date
}
```

---

## 🔌 API Endpoints

### Create a Booking
```bash
POST /api/bookings
Content-Type: application/json

{
  "clientName": "Fatima Khan",
  "clientEmail": "fatima@example.com",
  "clientPhone": "+92-3001234567",
  "eventType": "wedding",
  "eventDate": "2024-06-15",
  "package": "premium",
  "eventDetails": "Nikah and reception",
  "paymentPlan": "full"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Booking created successfully",
  "data": {
    "reference": "BK-1704067200000-ABC123",
    "id": "507f1f77bcf86cd799439011",
    "clientEmail": "fatima@example.com",
    "message": "Confirmation email sent to fatima@example.com"
  }
}
```

### Get All Bookings
```bash
GET /api/bookings
GET /api/bookings?status=pending
GET /api/bookings?package=premium&sortBy=-createdAt
```

### Get Specific Booking
```bash
GET /api/bookings/BK-1704067200000-ABC123
GET /api/bookings/507f1f77bcf86cd799439011
```

### Update Booking Status
```bash
PUT /api/bookings/BK-1704067200000-ABC123/status
Content-Type: application/json

{
  "status": "confirmed"
}
```

### Update Payment Status
```bash
PUT /api/bookings/BK-1704067200000-ABC123/payment
Content-Type: application/json

{
  "paymentStatus": "paid",
  "paidAmount": 450000,
  "paymentMethod": "bank-transfer",
  "transactionId": "TXN-2024-001"
}
```

### Cancel Booking
```bash
DELETE /api/bookings/BK-1704067200000-ABC123
Content-Type: application/json

{
  "reason": "Client requested cancellation"
}
```

### Get Bookings by Email
```bash
GET /api/bookings/email/fatima@example.com
```

### Get Booking Statistics
```bash
GET /api/bookings/stats/overview
```

**Response:**
```json
{
  "success": true,
  "data": {
    "totalBookings": 42,
    "totalRevenue": 18900000,
    "statsByStatus": [
      { "_id": "confirmed", "count": 28, "totalRevenue": 12600000 },
      { "_id": "pending", "count": 10, "totalRevenue": 4500000 },
      { "_id": "completed", "count": 3, "totalRevenue": 1350000 },
      { "_id": "cancelled", "count": 1, "totalRevenue": 450000 }
    ],
    "revenueByPackage": [
      { "_id": "premium", "count": 20, "revenue": 9000000 },
      { "_id": "basic", "count": 15, "revenue": 3000000 },
      { "_id": "deluxe", "count": 7, "revenue": 6300000 }
    ]
  }
}
```

---

## 📝 Frontend Integration

### JavaScript Example (using fetch API)

```javascript
// Create a booking
async function createBooking(bookingData) {
  try {
    const response = await fetch('/api/bookings', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        clientName: 'Fatima Khan',
        clientEmail: 'fatima@example.com',
        clientPhone: '+92-3001234567',
        eventType: 'wedding',
        eventDate: '2024-06-15',
        package: 'premium',
        eventDetails: 'Nikah and reception',
        paymentPlan: 'full'
      })
    });

    const result = await response.json();
    
    if (result.success) {
      console.log('✅ Booking created!');
      console.log('📋 Reference:', result.data.reference);
      alert(`Booking confirmed! Reference: ${result.data.reference}`);
    } else {
      console.error('❌ Error:', result.message);
      alert(`Error: ${result.message}`);
    }
  } catch (error) {
    console.error('Network error:', error);
    alert('Failed to create booking. Please try again.');
  }
}

// Get booking status
async function getBookingStatus(reference) {
  try {
    const response = await fetch(`/api/bookings/${reference}`);
    const result = await response.json();
    
    if (result.success) {
      console.log('📅 Booking Status:', result.data.status);
      console.log('💰 Payment Status:', result.data.paymentStatus);
      console.log('📅 Event Date:', result.data.eventDate);
    } else {
      alert(`Booking not found: ${result.message}`);
    }
  } catch (error) {
    console.error('Error retrieving booking:', error);
  }
}
```

---

## 🛡️ Security Features

✅ **Input Validation**: All bookings are validated before saving
✅ **Email Validation**: Email format is verified
✅ **Date Validation**: Event date must be in the future
✅ **Rate Limiting**: 10 bookings per window to prevent spam
✅ **Rate Limiting**: 10 booking-related requests per window
✅ **Unique References**: Each booking gets unique BK-TIMESTAMP-RANDOM reference
✅ **User Association**: Bookings can be linked to logged-in users

---

## 📊 Database Indexes

The following indexes are created for optimal performance:

- `clientEmail` - Fast lookup by email
- `eventDate` - Quick filtering by event date
- `status` - Fast filtering by booking status
- `createdAt` - Chronological sorting
- `userId` - User-specific bookings

---

## 🚀 Production Deployment

### Using MongoDB Atlas (Recommended)

1. **Create MongoDB Atlas cluster**:
   - Sign up at https://www.mongodb.com/cloud/atlas
   - Create free tier database
   - Get connection string

2. **Set environment variable**:
   ```bash
   MONGODB_URI=mongodb+srv://user:password@cluster.mongodb.net/wedding-photo?retryWrites=true&w=majority
   ```

3. **Deploy to Vercel/Heroku/Railway**:
   ```bash
   git push heroku main
   # or
   vercel deploy
   ```

### Production Checklist

- [ ] MongoDB Atlas account created
- [ ] Cluster configured with authentication
- [ ] MONGODB_URI added to .env
- [ ] JWT_SECRET changed to secure value
- [ ] Email service configured
- [ ] Database backups enabled
- [ ] Monitoring alerts set up

---

## ⚡ Performance Tips

1. **Indexing**: Databases are pre-indexed for common queries
2. **Pagination**: Limit queries to 100 records at a time
3. **Caching**: Consider caching booking statistics (30-minute expiry)
4. **Backup**: Enable MongoDB Atlas automatic backups
5. **Connection Pooling**: Mongoose handles connection pooling automatically

---

## 🔍 Debugging

### Check MongoDB Connection
```bash
# In Node.js console:
npm run dev

# Look for messages:
# ✅ MongoDB connected successfully (if successful)
# ⚠️  Database connection failed (if failed)
```

### Verify Bookings are Saved
```bash
# Using MongoDB Compass (GUI):
# 1. Download: https://www.mongodb.com/products/compass
# 2. Connect to: mongodb://localhost:27017
# 3. Navigate to: wedding-photo → bookings
# 4. View all saved bookings

# Or using mongosh (CLI):
mongosh
use wedding-photo
db.bookings.find()
db.bookings.countDocuments()
```

---

## 📞 Support

If you encounter issues:

1. **Check .env file** - Ensure MONGODB_URI is set correctly
2. **Verify MongoDB is running** - Check MongoDB service status
3. **Check logs** - Look at console output for error messages
4. **Test connection** - Use MongoDB Compass to verify connectivity
5. **Reinstall dependencies** - Run `npm install` again

---

## ✅ You're All Set!

Your booking system is now fully operational. All bookings will be automatically:
- ✅ Saved to MongoDB database
- ✅ Assigned unique reference numbers
- ✅ Tracked with timestamps
- ✅ Associated with payment information
- ✅ Available for analytics and reporting

Happy booking! 🎉
