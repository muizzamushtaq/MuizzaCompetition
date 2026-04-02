#!/bin/bash
# Test script for booking endpoint

BASE_URL="http://localhost/muizza@competitipn"
REGISTER_URL="$BASE_URL/backend/register.php"
LOGIN_URL="$BASE_URL/backend/login.php"
BOOKING_URL="$BASE_URL/backend/booking.php"

echo "🧪 BOOKING SYSTEM TEST"
echo "======================="
echo ""

# Step 1: Register test user
echo "Step 1: Registering test user..."
REGISTER_RESPONSE=$(curl -s -X POST "$REGISTER_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test Booker",
    "email": "testbooker@example.com",
    "password": "password123",
    "confirmPassword": "password123",
    "phone": "+92-3001234567"
  }')

echo "Register Response: $REGISTER_RESPONSE"
USER_ID=$(echo "$REGISTER_RESPONSE" | grep -o '"id":[0-9]*' | head -1 | grep -o '[0-9]*')
echo "User ID: $USER_ID"
echo ""

# Step 2: Login test user
echo "Step 2: Logging in test user..."
LOGIN_RESPONSE=$(curl -s -X POST "$LOGIN_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "testbooker@example.com",
    "password": "password123"
  }')

echo "Login Response: $LOGIN_RESPONSE"
echo ""

# Step 3: Create booking
echo "Step 3: Creating booking..."
BOOKING_RESPONSE=$(curl -s -X POST "$BOOKING_URL" \
  -H "Content-Type: application/json" \
  -d '{
    "user_id": '$USER_ID',
    "clientName": "Test Client",
    "clientEmail": "client@example.com",
    "clientPhone": "+92-3009876543",
    "eventType": "wedding",
    "eventDate": "2024-12-25",
    "package": "premium",
    "hoursRequired": 8,
    "price": 450000,
    "depositAmount": 225000
  }')

echo "Booking Response: $BOOKING_RESPONSE"
echo ""
echo "✅ Test Complete!"
