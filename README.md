# 🎨 Muizza Ahmad - Professional Wedding Photography Website

A modern, scalable, and professional wedding photography portfolio website built with HTML5, CSS3, Bootstrap 5, and vanilla JavaScript. Features include smart search functionality, bulk image uploads, secure booking system, rate limiting, and third-party API integration.

---

## 📋 Table of Contents

- [Project Overview](#project-overview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Folder Structure](#folder-structure)
- [Setup Instructions](#setup-instructions)
- [Features Breakdown](#features-breakdown)
- [API Integration](#api-integration)
- [Security Implementation](#security-implementation)
- [Deployment Guide](#deployment-guide)
- [Production Checklist](#production-checklist)

---

## 🎯 Project Overview

This is a professional wedding photography portfolio website designed for photographers to showcase their work, manage client bookings, and handle image collections efficiently. Built with production-grade architecture principles, it emphasizes:

- **Performance**: Optimized image loading, lazy loading, and minimal bundle sizes
- **Scalability**: Modular code structure, separation of concerns
- **Security**: Input validation, rate limiting, authentication, CSRF protection
- **User Experience**: Smart search with auto-scroll, responsive design, fast uploads
- **Maintainability**: Well-organized code with comments, configuration management

---

## ✨ Features

### Core Features
- ✅ **Responsive Design** - Works seamlessly on desktop, tablet, and mobile devices
- ✅ **Portfolio Gallery** - Beautiful image grid with multiple photography categories:
  - Wedding Photography
  - Outdoor/Engagement Photography
  - Bridal Shoots
  - Event Coverage
- ✅ **Smart Search** - Intelligent search that automatically scrolls to relevant sections
- ✅ **Smooth Scrolling** - Enhanced UX with smooth navigation

### Advanced Features
- ✅ **Bulk Image Upload** - Users can upload multiple images with progress tracking
- ✅ **Upload Progress Feedback** - Real-time upload status with visual indicators
- ✅ **Booking System** - Complete booking form with client information collection
- ✅ **Form Validation** - Client-side and server-side validation
- ✅ **Email Integration** - Automated confirmation emails via EmailJS

### Security & Performance
- ✅ **JWT Authentication** - Token-based authentication for booking system
- ✅ **Rate Limiting** - Prevents spam and abuse (5 uploads/hour, 10 bookings/hour per IP)
- ✅ **Input Validation** - Protects against XSS and injection attacks
- ✅ **CORS Configuration** - Secure cross-origin requests
- ✅ **Environment Variables** - Sensitive data management

### API Integration
- ✅ **Unsplash API** - High-quality stock images for gallery fallback
- ✅ **EmailJS API** - Send emails without backend email server
- ✅ **Google Maps API** - Location display for event venues

---

## 🛠️ Tech Stack

### Frontend
| Technology | Purpose | Version |
|-----------|---------|---------|
| HTML5 | Semantic markup | 5 |
| CSS3 | Styling & animations | 3 |
| Bootstrap | Responsive framework | 5.3.0 |
| JavaScript (Vanilla) | Interactivity without jQuery | ES6+ |
| Font Awesome | Icons | 6.4.0 |
| Google Fonts | Typography | Poppins, Playfair Display |

### Backend
| Technology | Purpose | Package |
|-----------|---------|---------|
| Node.js | Server runtime | 18.x+ |
| Express.js | Web framework | 4.18.x |
| Multer | File upload handling | 1.4.x |
| dotenv | Environment variables | 16.x |
| Express-rate-limit | Rate limiting middleware | 6.x |
| jsonwebtoken | JWT authentication | 9.x |

### External Services
| Service | Purpose | Authentication |
|---------|---------|-----------------|
| EmailJS | Email notifications | API Key + Service ID |
| Unsplash API | Stock photos | API Key |
| Google Maps API | Location display | API Key |

### Deployment
- GitHub Pages (static frontend)
- Heroku/Vercel (backend API)
- Cloudinary (image hosting - optional upgrade)

---

## 📁 Folder Structure

```
wedding-photography-website/
│
├── index.html                          # Main landing page
├── portfolio.html                      # Portfolio/gallery page
├── booking.html                        # Booking form page
│
├── assets/                            # Static assets
│   ├── css/
│   │   ├── style.css                  # Main styles
│   │   ├── responsive.css             # Mobile-first responsive design
│   │   └── animations.css             # Keyframe animations
│   ├── js/
│   │   ├── main.js                    # Initialization & DOM setup
│   │   ├── search.js                  # Smart search functionality
│   │   ├── upload.js                  # Image upload handler
│   │   ├── booking.js                 # Booking form logic
│   │   ├── gallery.js                 # Gallery management
│   │   ├── api-client.js              # API request handler
│   │   ├── auth.js                    # Client-side auth utilities
│   │   └── utils.js                   # Helper functions
│   └── images/                        # Local images (logo, icons)
│
├── backend/                           # Node.js/Express Backend
│   ├── server.js                      # Main server entry point
│   ├── config.js                      # Configuration & env setup
│   ├── routes/
│   │   ├── uploads.js                 # Upload endpoints
│   │   ├── bookings.js                # Booking endpoints
│   │   └── auth.js                    # Authentication endpoints
│   ├── middleware/
│   │   ├── auth.js                    # JWT verification
│   │   ├── rateLimit.js               # Rate limiting
│   │   ├── validation.js              # Input validation
│   │   └── errorHandler.js            # Error handling
│   ├── controllers/
│   │   ├── uploadController.js        # Upload logic
│   │   ├── bookingController.js       # Booking logic
│   │   └── authController.js          # Auth logic
│   ├── utils/
│   │   ├── fileHandler.js             # File operations
│   │   ├── emailService.js            # Email sending
│   │   └── validators.js              # Validation helpers
│   └── uploads/                       # Temporary storage for user uploads
│
├── public/                            # Static files served by Express
│   └── (frontend files)
│
├── docs/                              # Documentation
│   ├── API.md                         # API documentation
│   ├── SECURITY.md                    # Security guidelines
│   ├── DEPLOYMENT.md                  # Deployment steps
│   └── ARCHITECTURE.md                # System architecture
│
├── .env.example                       # Environment variables template
├── .gitignore                         # Git ignore rules
├── package.json                       # Node.js dependencies
├── package-lock.json                  # Dependency lock file
├── README.md                          # This file
└── server.js                          # (Alternative: simple entry point)
```

---

## 🚀 Setup Instructions

### Prerequisites
- Node.js (v18 or higher) - [Download](https://nodejs.org/)
- npm or yarn package manager
- Git for version control
- Browser with ES6 support (modern Chrome, Firefox, Safari, Edge)

### Local Development Setup

#### 1. Clone the Repository
```bash
git clone https://github.com/yourusername/wedding-photography-website.git
cd wedding-photography-website
```

#### 2. Install Dependencies
```bash
npm install
```

#### 3. Configure Environment Variables
Create a `.env` file in the root directory:

```env
# Server
NODE_ENV=development
PORT=3000

# JWT Secret (generate with: node -e "console.log(require('crypto').randomBytes(32).toString('hex'))")
JWT_SECRET=your_secret_key_here_generate_random_32_chars

# Email Service (EmailJS)
EMAILJS_SERVICE_ID=service_xxxxxxx
EMAILJS_TEMPLATE_ID=template_xxxxxxx
EMAILJS_PUBLIC_KEY=your_public_key_here

# External APIs
UNSPLASH_API_KEY=your_unsplash_api_key
GOOGLE_MAPS_API_KEY=your_google_maps_api_key

# Upload Configuration
MAX_FILE_SIZE=5242880  # 5MB
ALLOWED_EXTENSIONS=jpg,jpeg,png,gif,webp

# Rate Limiting
RATE_LIMIT_WINDOW=60  # Minutes
RATE_LIMIT_MAX_UPLOADS=5  # Per hour
RATE_LIMIT_MAX_BOOKINGS=10  # Per day
```

#### 4. Obtain API Keys

**EmailJS:**
1. Visit [emailjs.com](https://emailjs.com)
2. Sign up for free account
3. Go to "Email Services" → Create new service
4. Go to "Email Templates" → Create template
5. Copy Service ID, Template ID, and Public Key

**Unsplash API:**
1. Visit [unsplash.com/developers](https://unsplash.com/developers)
2. Create developer account
3. Create application
4. Copy Access Key

**Google Maps API:**
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create new project
3. Enable Maps JavaScript API
4. Create API key

#### 5. Start Development Server
```bash
npm start
```
Server runs on: `http://localhost:3000`

#### 6. Start Frontend Development
No build step needed! Open index.html in browser or use a simple server:
```bash
npm run dev
```

---

## 🎨 Features Breakdown

### 1. Smart Search
**Location:** `assets/js/search.js`

Users can search for photography categories:
- "Wedding Photography" → Auto-scrolls to wedding section
- "Outdoor Photography" → Auto-scrolls to engagement/outdoor section
- "Bridal" → Auto-scrolls to bridal shoots section

**Implementation:**
- Debounced search input (300ms delay)
- Fuzzy matching for typos
- Smooth scroll-to-section animation
- Case-insensitive search
- URL hash updates for bookmarkability

**Code Example:**
```javascript
const searchSections = {
  'wedding': '#wedding-section',
  'outdoor': '#outdoor-section',
  'bridal': '#bridal-section',
  'event': '#event-section'
};

function performSearch(query) {
  const normalized = query.toLowerCase();
  for (let [key, selector] of Object.entries(searchSections)) {
    if (normalized.includes(key)) {
      document.querySelector(selector).scrollIntoView({ behavior: 'smooth' });
      break;
    }
  }
}
```

### 2. Bulk Image Upload
**Location:** `assets/js/upload.js` + `backend/routes/uploads.js`

Features:
- **Multi-file selection** - Select 1-50 images at once
- **Progress tracking** - Individual and aggregate progress bars
- **Real-time feedback** - File names, sizes, upload status
- **Validation** - File type, size, and count validation
- **Drag & drop** - Intuitive file selection
- **Error handling** - Detailed error messages per file

**Performance Optimizations:**
- Chunked uploads for large files (1MB chunks)
- Parallel uploads (3-5 concurrent uploads)
- Automatic retry on failure (3 attempts)
- Compression preview before upload

**Rate Limiting:**
```
- 5 uploads per hour per IP
- Max 50MB total upload per hour
- 100MB total file size limit
```

### 3. Booking System
**Location:** `booking.html` + `assets/js/booking.js` + `backend/routes/bookings.js`

Form Fields:
- Client Name (required, 2-50 chars)
- Email (required, valid email format)
- Phone (required, valid format)
- Event Date (required, must be future date)
- Event Type (dropdown: Wedding, Engagement, Bridal, Event)
- Package Selection (Basic, Premium, Deluxe)
- Special Requests (optional, max 500 chars)
- Payment Plan (optional, pay now or later)

**Validation:**
- Client-side: Instant feedback using HTML5 + custom validators
- Server-side: Double validation for security
- Email verification: Send confirmation link

**Booking Process:**
1. User fills form
2. Client-side validation
3. Submit to backend
4. Server-side validation + rate check
5. JWT token generation
6. Confirmation email via EmailJS
7. Booking saved to database/file

### 4. Rate Limiting
**Location:** `backend/middleware/rateLimit.js`

**Implementation:**
```
IP-based tracking using:
- In-memory store (development)
- Redis (production)

Limits:
- Image Uploads: 5 per hour per IP
- Bookings: 10 per day per IP
- Search: 100 per hour per IP
```

**Response:**
```json
{
  "status": "error",
  "message": "Rate limit exceeded",
  "retryAfter": 3600,
  "remaining": 0
}
```

### 5. Authentication & Authorization
**Location:** `backend/middleware/auth.js` + `backend/routes/auth.js`

**Method:** JWT (JSON Web Tokens)

**Flow:**
1. Client registers/logs in
2. Server returns JWT token
3. Client stores token (localStorage or sessionStorage)
4. Client includes token in Authorization header
5. Server verifies token on protected routes

**Token Structure:**
```javascript
{
  "iss": "wedding-photography-pro",
  "sub": "user_id",
  "iat": 1234567890,
  "exp": 1234571490,  // 1 hour expiry
  "email": "client@example.com"
}
```

**Protected Routes (requires JWT):**
- POST `/api/uploads` - Image upload
- POST `/api/bookings` - Create booking
- GET `/api/bookings/:id` - View booking details

### 6. Email Integration
**Location:** `backend/utils/emailService.js` + All forms

**EmailJS Template Variables:**
```
{{to_email}}
{{from_name}}
{{message}}
{{booking_reference}}
{{event_date}}
{{package_type}}
```

**Email Types:**
1. **Booking Confirmation** - Sent immediately after booking
2. **Upload Notification** - When user uploads images
3. **Payment Reminder** - Before event date
4. **Thank You Email** - After event completion

---

## 🔌 API Integration

### 1. EmailJS API
**Purpose:** Send transactional emails without backend email server

**Setup:**
```javascript
// Initialize in main.js
emailjs.init("YOUR_PUBLIC_KEY");

// Send email
emailjs.send(
  "SERVICE_ID",
  "TEMPLATE_ID",
  {
    to_email: "client@example.com",
    from_name: "Photography Team",
    message: "Your booking confirmed!",
    booking_reference: "BK-2024-001"
  }
);
```

**Cost:** Free tier = 200 emails/month

### 2. Unsplash API
**Purpose:** Fetch high-quality wedding photography images for gallery fallback

**Setup:**
```javascript
// Fetch wedding photos
async function fetchWeddingPhotos() {
  const response = await fetch(
    `https://api.unsplash.com/search/photos?query=wedding&per_page=12&client_id=${UNSPLASH_API_KEY}`
  );
  const data = await response.json();
  displayPhotos(data.results);
}
```

**Cost:** Free tier = 50 requests/hour

### 3. Google Maps API
**Purpose:** Display venue locations on interactive maps

**Setup:**
```html
<div id="map" style="width: 100%; height: 400px;"></div>

<script>
  function initMap() {
    const venue = { lat: 40.7128, lng: -74.0060 };
    const map = new google.maps.Map(document.getElementById('map'), {
      zoom: 15,
      center: venue
    });
  }
</script>
```

**Cost:** Free tier = $7 credit/month, ~$0.007 per request

### 4. Cloudinary (Optional Upgrade)
**Purpose:** Cloud-based image storage and optimization

**Benefits:**
- Automatic image resizing for different devices
- Format optimization (WebP, AVIF)
- CDN delivery (faster loading globally)
- Secure uploading with authentication

**Setup:**
```javascript
// In upload.js
cloudinary.v2.uploader.upload(file, {
  cloud_name: "YOUR_CLOUD_NAME",
  public_id: "wedding-photos/" + filename
});
```

---

## 🔒 Security Implementation

### 1. Input Validation

**Frontend Validation (assets/js/utils.js):**
```javascript
const validators = {
  email: (email) => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email),
  phone: (phone) => /^[\d\s\-\+\(\)]{10,}$/.test(phone),
  name: (name) => /^[a-zA-Z\s]{2,50}$/.test(name),
  filename: (name) => /^[a-zA-Z0-9_\-\.]{1,255}$/.test(name)
};
```

**Backend Validation (backend/middleware/validation.js):**
Double validation on server side - never trust client input!

### 2. File Upload Security

**Whitelist Approach:**
```javascript
const ALLOWED_TYPES = ['image/jpeg', 'image/png', 'image/gif', 'image/webp'];
const MAX_SIZE = 5 * 1024 * 1024; // 5MB
const MAX_FILES = 50;

// Validate each file
if (!ALLOWED_TYPES.includes(file.mimetype)) {
  throw new Error('Invalid file type');
}
if (file.size > MAX_SIZE) {
  throw new Error('File too large');
}
```

### 3. XSS Protection

**Content Security Policy (CSP):**
```javascript
app.use((req, res, next) => {
  res.setHeader(
    'Content-Security-Policy',
    "default-src 'self'; script-src 'self' 'unsafe-inline' cdnjs.cloudflare.com unpkg.com; img-src 'self' data: https:;"
  );
  next();
});
```

**Sanitization:**
```javascript
// Remove dangerous HTML tags
const sanitizeInput = (input) => {
  return input
    .replace(/[<>]/g, '')
    .trim()
    .substring(0, 500);
};
```

### 4. CORS Configuration

```javascript
const cors = require('cors');

const corsOptions = {
  origin: process.env.ALLOWED_ORIGINS?.split(',') || ['http://localhost:3000'],
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'DELETE'],
  allowedHeaders: ['Content-Type', 'Authorization']
};

app.use(cors(corsOptions));
```

### 5. Rate Limiting

**By IP Address:**
```javascript
const rateLimit = require('express-rate-limit');

const uploadLimiter = rateLimit({
  windowMs: 60 * 60 * 1000, // 1 hour
  max: 5, // 5 uploads per hour
  handler: (req, res) => {
    res.status(429).json({
      error: 'Too many uploads, please try again later'
    });
  }
});

app.post('/api/uploads', uploadLimiter, uploadController.handle);
```

### 6. JWT Security

**Best Practices:**
- Short expiration (1 hour)
- Secure signature algorithm (HS256 or RS256)
- Refresh tokens for extended sessions
- Store in httpOnly cookies (not localStorage)

```javascript
const token = jwt.sign(
  { email: user.email, id: user.id },
  process.env.JWT_SECRET,
  { expiresIn: '1h', algorithm: 'HS256' }
);
```

### 7. Environment Variables

**Never commit `.env` file!**

```
# .env (always gitignored)
EMAILJS_KEY=secret
JWT_SECRET=secret
UNSPLASH_KEY=key
```

```
# .env.example (commit this)
EMAILJS_KEY=your_key_here
JWT_SECRET=your_secret_here
UNSPLASH_KEY=your_key_here
```

---

## 📦 Deployment Guide

### Option 1: GitHub Pages + Heroku (Recommended for this project)

#### Step 1: Create GitHub Repository

```bash
git init
git add .
git commit -m "Initial commit: Wedding photography website"
git remote add origin https://github.com/yourusername/wedding-photography-website.git
git branch -M main
git push -u origin main
```

#### Step 2: Configure GitHub Pages (Frontend)

1. Go to Repository Settings → Pages
2. Select "Deploy from a branch"
3. Choose main branch, /root or /docs folder
4. Save

#### Step 3: Deploy Backend to Heroku

```bash
# Install Heroku CLI
# Create Heroku app
heroku create your-app-name

# Set environment variables
heroku config:set JWT_SECRET=your_secret
heroku config:set EMAILJS_SERVICE_ID=your_id

# Deploy
git push heroku main

# Check logs
heroku logs --tail
```

#### Step 4: Update Frontend API Calls

```javascript
// In api-client.js
const API_BASE_URL = process.env.NODE_ENV === 'production'
  ? 'https://your-heroku-app.herokuapp.com/api'
  : 'http://localhost:3000/api';
```

### Option 2: Netlify (Easiest for Frontend)

1. Sign up at [netlify.com](https://netlify.com)
2. Connect GitHub repository
3. Set build command: `npm run build`
4. Deploy!

### Option 3: Vercel (Best Performance)

1. Sign up at [vercel.com](https://vercel.com)
2. Import GitHub repo
3. Configure environment variables
4. Deploy!

---

## ✅ Production Checklist

Before deploying to production:

### Code Quality
- [ ] Remove console.log statements
- [ ] Remove commented-out code
- [ ] Review for hardcoded values
- [ ] Minify CSS/JavaScript
- [ ] Optimize images (compression)
- [ ] Check for 404 errors (broken links)

### Security
- [ ] Set strong JWT_SECRET
- [ ] Enable HTTPS only
- [ ] Configure CORS properly
- [ ] Set security headers (HSTS, X-Frame-Options)
- [ ] Rotate API keys regularly
- [ ] Set up HTTPS certificate (Let's Encrypt)

### Performance
- [ ] Enable gzip compression
- [ ] Implement caching headers
- [ ] Lazy load images
- [ ] Minify and bundle assets
- [ ] Test on slow networks
- [ ] Check Lighthouse score (target: >90)

### Database/Storage
- [ ] Set up persistent storage (not /tmp)
- [ ] Regular backups of user data
- [ ] Clean up old uploads periodically
- [ ] Monitor storage usage

### Monitoring
- [ ] Set up error tracking (Sentry)
- [ ] Monitor server uptime
- [ ] Track performance metrics
- [ ] Set up email alerts

### Testing
- [ ] Test on multiple browsers
- [ ] Test on mobile devices
- [ ] Test upload with various file sizes
- [ ] Test with no internet connection
- [ ] Test booking form validation
- [ ] Load testing (simulate 100+ concurrent users)

---

## 📚 Additional Documentation

- [API Documentation](docs/API.md) - Detailed API endpoints
- [Security Guidelines](docs/SECURITY.md) - Security best practices
- [Architecture Overview](docs/ARCHITECTURE.md) - System design details
- [Development Guide](docs/DEVELOPMENT.md) - Contributing guidelines

---

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/new-feature`)
3. Commit changes (`git commit -am 'Add new feature'`)
4. Push to branch (`git push origin feature/new-feature`)
5. Open Pull Request

---

## 📄 License

This project is licensed under the MIT License - see LICENSE file for details.

---

## 📞 Support

For issues, questions, or improvements:
- Open an issue on GitHub
- Email: support@yourwebsite.com
- Documentation: [Check wiki](../../wiki)

---

## 🎉 Acknowledgments

- Bootstrap Team for responsive framework
- Font Awesome for beautiful icons
- EmailJS for email service
- Unsplash for high-quality stock photos
- Google Maps for mapping API

---

**Version:** 1.0.0  
**Last Updated:** April 2026  
**Status:** Production Ready  

Happy photographing! 📸✨
