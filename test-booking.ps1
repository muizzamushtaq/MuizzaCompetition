# Test script for booking endpoint
# PowerShell version for Windows

$BaseUrl = "http://localhost/muizza@competitipn"

Write-Host "🧪 BOOKING SYSTEM TEST" -ForegroundColor Cyan
Write-Host "=======================" -ForegroundColor Cyan
Write-Host ""

# Test 1: Check database
Write-Host "Step 1: Checking database connection..." -ForegroundColor Yellow
try {
    $dbCheck = Invoke-WebRequest "$BaseUrl/backend/setup-check.php" | ConvertFrom-Json
    Write-Host "✅ Database: $($dbCheck.checks.database.status)" -ForegroundColor Green
} catch {
    Write-Host "❌ Database check failed" -ForegroundColor Red
}

# Test 2: Register a test user
Write-Host ""
Write-Host "Step 2: Registering test user..." -ForegroundColor Yellow

$registerBody = @{
    name = "Test Booker $(Get-Random)"
    email = "testbooker$(Get-Random)@example.com"
    password = "password123"
    confirmPassword = "password123"
    phone = "+92-3001234567"
} | ConvertTo-Json

try {
    $registerResponse = Invoke-WebRequest "$BaseUrl/backend/register.php" `
        -Method POST `
        -ContentType "application/json" `
        -Body $registerBody
    
    $registerData = $registerResponse.Content | ConvertFrom-Json
    $userId = $registerData.data.id
    $userEmail = $registerData.data.email
    
    Write-Host "✅ User registered: ID=$userId, Email=$userEmail" -ForegroundColor Green
} catch {
    Write-Host "⚠️  Register failed (user might already exist): $($_.Exception.Message)" -ForegroundColor Yellow
    $userId = 1 # Use default test user ID
    $userEmail = "testbooker@example.com"
}

# Test 3: Create a booking
Write-Host ""
Write-Host "Step 3: Creating booking..." -ForegroundColor Yellow

$bookingBody = @{
    user_id = $userId
    clientName = "Test Client"
    clientEmail = "client@example.com"
    clientPhone = "+92-3009876543"
    clientAddress = "123 Test Street"
    eventType = "wedding"
    eventDate = "2024-12-25"
    eventTime = "14:00"
    eventLocation = "Test Venue"
    package = "premium"
    guestsCount = 200
    venueType = "hall"
    hoursRequired = 8
    photographerName = "Lead Photographer"
    specialRequests = "Please capture candid moments"
    additionalServices = "Video editing"
    price = 450000
    depositAmount = 225000
} | ConvertTo-Json

try {
    $bookingResponse = Invoke-WebRequest "$BaseUrl/backend/booking.php" `
        -Method POST `
        -ContentType "application/json" `
        -Body $bookingBody
    
    $bookingData = $bookingResponse.Content | ConvertFrom-Json
    
    if ($bookingData.success) {
        Write-Host "✅ Booking created successfully!" -ForegroundColor Green
        Write-Host "   Booking ID: $($bookingData.data.booking_id)" -ForegroundColor Green
        Write-Host "   Reference: $($bookingData.data.reference_number)" -ForegroundColor Green
    } else {
        Write-Host "❌ Booking failed: $($bookingData.error)" -ForegroundColor Red
    }
} catch {
    $statusCode = $_.Exception.Response.StatusCode.Value
    Write-Host "❌ Booking request failed (Status: $statusCode)" -ForegroundColor Red
    Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Red
    
    # Try to get response content
    try {
        $stream = $_.Exception.Response.GetResponseStream()
        $reader = New-Object System.IO.StreamReader($stream)
        $content = $reader.ReadToEnd()
        Write-Host "   Response: $content" -ForegroundColor Yellow
    } catch {}
}

Write-Host ""
Write-Host "=======================" -ForegroundColor Cyan
Write-Host "✅ Test Complete!" -ForegroundColor Green
