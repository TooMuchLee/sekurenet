# Deploy Your Website - Make it Public Worldwide 🌍

## Quick Options

### Option 1: ngrok (Fastest - Temporary Public URL) ⚡

**Install ngrok:**
1. Download from: https://ngrok.com/download
2. Or use: `winget install ngrok` (Windows)
3. Sign up for free at https://dashboard.ngrok.com (get your auth token)

**Run ngrok:**
```bash
# For frontend (port 8080)
ngrok http 8080

# This will give you a public URL like: https://abc123.ngrok.io
```

**For backend (port 3001) - in another terminal:**
```bash
ngrok http 3001
```

**Update frontend to use backend ngrok URL:**
- Update `vite.config.ts` proxy target to your backend ngrok URL
- Or update API client base URL

---

### Option 2: Vercel (Recommended - Free & Easy) 🚀

**Deploy Frontend to Vercel:**

1. **Install Vercel CLI:**
   ```bash
   npm install -g vercel
   ```

2. **Login:**
   ```bash
   vercel login
   ```

3. **Deploy:**
   ```bash
   vercel
   ```

4. **Follow prompts:**
   - Link to existing project or create new
   - Deploy!

**Your site will be live at:** `https://your-project.vercel.app`

**For Backend:**
- Deploy backend separately to Railway or Render (see below)

---

### Option 3: Netlify (Free & Easy) 🎯

**Deploy Frontend to Netlify:**

1. **Install Netlify CLI:**
   ```bash
   npm install -g netlify-cli
   ```

2. **Login:**
   ```bash
   netlify login
   ```

3. **Deploy:**
   ```bash
   npm run build
   netlify deploy --prod --dir=dist
   ```

**Or use Netlify Dashboard:**
1. Go to https://app.netlify.com
2. Drag & drop your `dist` folder after running `npm run build`

---

### Option 4: Railway (Full Stack - Backend + Frontend) 🚂

**Deploy Everything to Railway:**

1. **Install Railway CLI:**
   ```bash
   npm install -g @railway/cli
   ```

2. **Login:**
   ```bash
   railway login
   ```

3. **Initialize:**
   ```bash
   railway init
   ```

4. **Deploy:**
   ```bash
   railway up
   ```

Railway can host both frontend and backend!

---

## Backend Deployment Options

### Railway (Recommended)
- Free tier available
- Easy PostgreSQL setup
- Automatic HTTPS
- Visit: https://railway.app

### Render
- Free tier available
- Easy setup
- Visit: https://render.com

### Fly.io
- Free tier available
- Global edge network
- Visit: https://fly.io

---

## Environment Variables for Production

### Frontend (.env.production)
```env
VITE_API_URL=https://your-backend-url.railway.app/api
```

### Backend (on hosting platform)
```env
PORT=3001
NODE_ENV=production
JWT_SECRET=your-production-secret-min-32-chars
JWT_REFRESH_SECRET=your-production-refresh-secret-min-32-chars
DATABASE_URL=postgresql://... (from hosting platform)
FRONTEND_URL=https://your-frontend-url.vercel.app
```

---

## Quick Start Commands

### Build for Production
```bash
# Frontend
npm run build

# Backend
cd server
npm run build
```

### Test Production Build Locally
```bash
# Frontend
npm run preview

# Backend
cd server
npm start
```

---

## Recommended Setup

1. **Frontend:** Deploy to Vercel (free, automatic HTTPS, fast CDN)
2. **Backend:** Deploy to Railway (free tier, easy PostgreSQL, automatic HTTPS)
3. **Database:** Use Railway's PostgreSQL (free tier)

This gives you:
- ✅ Free hosting
- ✅ Automatic HTTPS
- ✅ Global CDN
- ✅ Easy updates
- ✅ Production-ready

---

## Need Help?

- Vercel Docs: https://vercel.com/docs
- Railway Docs: https://docs.railway.app
- Netlify Docs: https://docs.netlify.com
