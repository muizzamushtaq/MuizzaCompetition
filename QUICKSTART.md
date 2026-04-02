# ⚡ Quick Start Guide

Get the wedding photography website running in 5 minutes.

---

## Prerequisites (2 minutes)

**Install Required Software:**
1. Download & Install [Node.js v18+](https://nodejs.org/) (comes with npm)
2. Download & Install [Git](https://git-scm.com/)
3. Create free account on [GitHub](https://github.com)

**Verify Installation:**
```bash
node -v    # Should show v18.0.0 or higher
npm -v     # Should show 9.0.0 or higher
git -v     # Should show version number
```

---

## Step 1: Get the Code (1 minute)

### Option A: Using Git (Recommended)
```bash
# Clone the repository
git clone https://github.com/yourusername/wedding-photography-website.git
cd wedding-photography-website

# Or download from GitHub as ZIP and extract
```

### Option B: Download ZIP
1. Go to [GitHub repository](https://github.com/yourusername/wedding-photography-website)
2. Click "Code" → "Download ZIP"
3. Unzip the folder
4. Open terminal/cmd in that folder

---

## Step 2: Setup (1 minute)

```bash
# Install dependencies (run once)
npm install

# Copy environment template
cp .env.example .env

# Create uploads folder
mkdir -p backend/uploads
```

---

## Step 3: Configure (30 seconds)

**Edit `.env` file** with your settings:

```bash
# Minimum required settings:
NODE_ENV=development
PORT=3000
JWT_SECRET=your_random_secret_here_min_32_chars

# Optional (for production):
DATABASE_URL=your_mongodb_connection_string
EMAILJS_SERVICE_ID=your_service_id
EMAILJS_TEMPLATE_ID=your_template_id
EMAILJS_PUBLIC_KEY=your_public_key
```

**Get free API keys:**
- [EmailJS](https://www.emailjs.com/) - Free 200 emails/month
- [Unsplash API](https://unsplash.com/oauth/applications) - Free 50 requests/hour

---

## Step 4: Start! (30 seconds)

```bash
# Start development server
npm run dev

# OR use npm start for production mode
npm start
```

**You should see:**
```
🚀 Server running on http://localhost:3000
✅ Database connected (if configured)
📝 Requests logging enabled
```

---

## Step 5: Test (1 minute)

### In Browser
1. Open http://localhost:3000
2. You should see the wedding photography website
3. Try features:
   - **Search**: Type in search bar (top right)
   - **Scroll**: Click "Explore Portfolio"
   - **Booking**: Click "Book Now" button
   - **Upload**: Scroll to "Upload Section"

### Test API Endpoints
```bash
# Health check
curl http://localhost:3000/api/health

# Create test booking
curl -X POST http://localhost:3000/api/bookings \
  -H "Content-Type: application/json" \
  -d '{
    "clientName": "John Doe",
    "clientEmail": "john@example.com",
    "clientPhone": "+1 555-0000",
    "eventType": "wedding",
    "eventDate": "2024-12-25",
    "package": "Premium",
    "eventDetails": "Test booking"
  }'
```

---

## You're Done! 🎉

**What's working:**
- ✅ Frontend website with all pages
- ✅ Smart search function
- ✅ Image upload feature
- ✅ Booking form with validation
- ✅ API backend
- ✅ Security (CORS, rate limiting, input validation)

---

## Next Steps

### To Deploy (for real users):
1. Read [DEPLOYMENT.md](./docs/DEPLOYMENT.md)
2. Choose hosting (Heroku, Vercel, AWS)
3. Setup domain name
4. Configure environment variables
5. Deploy!

### To Customize:
1. Edit colors in `assets/css/style.css` (search for CSS variables)
2. Edit text in `index.html` and `booking.html`
3. Add your logo and images to `media/` folder
4. Update package prices in booking.js

### To Add Features:
- Database integration: See [README.md](./README.md#database-setup)
- Payment processing: Add Stripe integration
- Email notifications: Configure EmailJS
- Admin dashboard: Create new page with admin auth

---

## Common Commands

```bash
# Development (with auto-reload)
npm run dev

# Production mode
npm start

# Run tests
npm test

# Update dependencies
npm update

# Check for security issues
npm audit

# Stop server (Ctrl+C)
```

---

## File Structure Quick Reference

```
project/
├── index.html                 # Main landing page
├── booking.html               # Booking page
├── assets/
│   ├── css/
│   │   ├── style.css         # Main styling
│   │   ├── responsive.css    # Mobile design
│   │   └── animations.css    # Animations
│   └── js/
│       ├── utils.js          # Helper functions
│       ├── api-client.js     # API calls
│       ├── search.js         # Search feature
│       ├── upload.js         # Image uploads
│       ├── booking.js        # Booking form
│       ├── gallery.js        # Gallery management
│       └── main.js           # App initialization
├── backend/
│   ├── server.js             # Express server
│   ├── config.js             # Configuration
│   ├── middleware/           # Security middleware
│   └── routes/               # API endpoints
├── media/                     # Images go here
├── package.json              # Dependencies
├── .env.example              # Settings template
└── docs/
    ├── README.md             # Full documentation
    ├── DEPLOYMENT.md         # Deployment guide
    ├── API.md                # API reference
    ├── SECURITY.md           # Security guide
    └── TROUBLESHOOTING.md    # Troubleshooting
```

---

## Troubleshooting Quick Fixes

| Issue | Solution |
|-------|----------|
| Port 3000 already in use | `PORT=3001 npm start` |
| Module not found | `npm install` |
| Can't connect to database | Check DATABASE_URL in .env |
| CORS error | Check API_CONFIG in api-client.js |
| Images not showing | Check image paths and media/ folder |
| Search not working | Check section IDs in HTML match search.js |
| Upload fails | Check file size (<5MB) and type (JPEG/PNG) |

**More help:** See [TROUBLESHOOTING.md](./docs/TROUBLESHOOTING.md)

---

## Video Walkthrough

For visual learners, check out the deployment guide with screenshots at [DEPLOYMENT.md](./docs/DEPLOYMENT.md)

---

## Get Help

- 📖 [Full README](./README.md)
- 📚 [API Documentation](./docs/API.md)
- 🔒 [Security Guide](./docs/SECURITY.md)
- 🚀 [Deployment Guide](./docs/DEPLOYMENT.md)
- 🆘 [Troubleshooting](./docs/TROUBLESHOOTING.md)
- 💬 Stack Overflow: Tag your question with `node.js` and `express`
- 🐛 GitHub Issues: Report bugs at repository

---

## What You Have

✅ **Complete Website**
- Professional photography portfolio
- Smart search that auto-scrolls
- Image gallery with modal viewing
- Contact and service information

✅ **Booking System**
- Full booking form with validation
- Price calculation
- Email notifications
- Booking tracking

✅ **Image Management**
- Bulk upload (50 files at once)
- Drag-and-drop support
- Progress tracking
- File validation

✅ **Security**
- Password-less or JWT authentication
- Rate limiting
- Input validation
- CORS protection
- Security headers

✅ **Ready to Deploy**
- Heroku ready
- Vercel ready
- AWS ready
- Docker ready
- Email integration ready

---

## 5-Minute Breakdown

| Time | Task | Done |
|------|------|------|
| 0-1 min | Install Node.js & Git | ✓ |
| 1-2 min | Clone code & npm install | ✓ |
| 2-2.5 min | Copy .env.example to .env | ✓ |
| 2.5-3 min | npm run dev | ✓ |
| 3-5 min | Test in browser | ✓ |

**Total: ~5 minutes to running system!**

---

## Next: Read These Files

**Want to know more?**
1. **[README.md](./README.md)** - Full documentation (30 min read)
2. **[DEPLOYMENT.md](./docs/DEPLOYMENT.md)** - Deploy to production (15 min read)
3. **[API.md](./docs/API.md)** - API endpoints reference (10 min read)
4. **[SECURITY.md](./docs/SECURITY.md)** - Security best practices (20 min read)

---

**Ready? Start with:** `npm install && npm run dev`

**Questions?** Check [TROUBLESHOOTING.md](./docs/TROUBLESHOOTING.md)

**Stuck?** Google the error message or check Stack Overflow

---

**Last Updated:** April 2024  
**Version:** 1.0.0
