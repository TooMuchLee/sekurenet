# Deploy to Vercel - Step by Step Guide 🚀

## Quick Deploy (CLI Method)

### Step 1: Login to Vercel
```bash
vercel login
```
This will open your browser to authenticate.

### Step 2: Deploy
```bash
vercel
```
Follow the prompts:
- Set up and deploy? **Yes**
- Which scope? **Your account**
- Link to existing project? **No** (first time)
- Project name? **purple-pages** (or any name)
- Directory? **./** (current directory)
- Override settings? **No**

### Step 3: Deploy to Production
```bash
vercel --prod
```

**That's it!** You'll get a URL like: `https://purple-pages.vercel.app`

---

## Alternative: Web Interface (Easier!)

### Step 1: Go to Vercel
Visit: https://vercel.com/new

### Step 2: Sign up/Login
- Use GitHub, GitLab, or email

### Step 3: Import Project
- Click "Add New Project"
- Choose one:
  - **Option A:** Connect GitHub repo (if you have one)
  - **Option B:** Drag & drop your `dist` folder

### Step 4: Configure
- Framework Preset: **Vite**
- Root Directory: **./** (or leave default)
- Build Command: `npm run build`
- Output Directory: `dist`
- Install Command: `npm install`

### Step 5: Deploy!
Click "Deploy" and wait ~2 minutes.

**Your site will be live at:** `https://your-project.vercel.app`

---

## After Deployment

1. **Your frontend URL:** `https://your-project.vercel.app`
2. **Update backend CORS** to allow your Vercel domain
3. **Deploy backend** to Railway (see below)

---

## Backend Deployment (Railway)

### Step 1: Go to Railway
Visit: https://railway.app

### Step 2: Sign up/Login
- Use GitHub (easiest)

### Step 3: New Project
- Click "New Project"
- Choose "Deploy from GitHub repo" (if you have repo)
- OR choose "Empty Project" and upload manually

### Step 4: Configure
- Add PostgreSQL database (free tier)
- Set environment variables (see below)
- Deploy!

### Step 5: Get Backend URL
Railway will give you a URL like: `https://your-backend.railway.app`

### Step 6: Update Frontend
- Update `vercel.json` rewrite destination
- Or set `VITE_API_URL` environment variable in Vercel
- Redeploy frontend

---

## Environment Variables

### Frontend (Vercel Dashboard)
```
VITE_API_URL=https://your-backend.railway.app/api
```

### Backend (Railway Dashboard)
```
PORT=3001
NODE_ENV=production
JWT_SECRET=your-production-secret-min-32-chars
JWT_REFRESH_SECRET=your-production-refresh-secret-min-32-chars
DATABASE_URL=postgresql://... (from Railway)
FRONTEND_URL=https://your-project.vercel.app
```

---

## Need Help?

- Vercel Docs: https://vercel.com/docs
- Railway Docs: https://docs.railway.app
