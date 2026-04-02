@echo off
REM ==================================================
REM PHP API Testing - XAMPP میں استعمال کریں
REM ==================================================

REM Proxy set up (اگر ضرورت ہو)
REM set HTTPS_PROXY=http://proxy:port

echo.
echo ============================================
echo     PHP API TESTING - Local Development
echo ============================================
echo.

REM Variables
set BASEURL=http://localhost:8000
set BASEURL_UNIX=http://localhost/muizza

REM Test 1: Register نیا صارف
echo.
echo [1] REGISTER - نیا صارف بنائیں
echo ============================================
curl -X POST %BASEURL%/backend/register.php ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"احمد علی\",\"email\":\"ahmad@test.com\",\"password\":\"Test@12345\",\"confirmPassword\":\"Test@12345\",\"phone\":\"+92-3001234567\"}"

echo.
echo.

REM Test 2: Login کریں
echo [2] LOGIN - صارف کو لاگ ان کریں
echo ============================================
curl -X POST %BASEURL%/backend/login.php ^
  -H "Content-Type: application/json" ^
  -d "{\"email\":\"ahmad@test.com\",\"password\":\"Test@12345\"}"

echo.
echo.

REM Test 3: Check Auth
echo [3] CHECK AUTH - سیشن کی تصدیق
echo ============================================
curl -X GET %BASEURL%/backend/check_auth.php

echo.
echo.

REM Test 4: Create Booking (Session required)
echo [4] CREATE BOOKING - بکنگ بنائیں (Session ضروری)
echo ============================================
curl -X POST %BASEURL%/backend/booking.php ^
  -H "Content-Type: application/json" ^
  -d "{\"clientName\":\"احمد علی\",\"clientEmail\":\"ahmad@test.com\",\"clientPhone\":\"+92-3001234567\",\"eventType\":\"wedding\",\"eventDate\":\"2024-06-15\",\"package\":\"premium\",\"eventLocation\":\"کراچی\",\"guestsCount\":100,\"specialRequests\":\"خصوصی روشنائی چاہیے\"}"

echo.
echo.

REM Test 5: Logout
echo [5] LOGOUT - صارف کو لاگ آؤٹ کریں
echo ============================================
curl -X POST %BASEURL%/backend/logout.php

echo.
echo ============================================
echo    ✅ Testing Complete
echo ============================================
echo.

pause
