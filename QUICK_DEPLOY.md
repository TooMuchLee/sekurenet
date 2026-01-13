# Quick Public Access Setup 🚀

## Option 1: ngrok (Instant Public URL - 5 minutes) ⚡

I'm installing ngrok for you now. Once installed:

### Step 1: Get ngrok Auth Token
1. Sign up at https://dashboard.ngrok.com (free)
2. Copy your auth token from the dashboard

### Step 2: Configure ngrok
```bash
ngrok config add-authtoken YOUR_AUTH_TOKEN
```

### Step 3: Start Your Servers
```bash
# Terminal 1 - Frontend
npm run dev

# Terminal 2 - Backend  
cd server && npm run dev

# Terminal 3 - ngrok for Frontend
ngrok http 8080

# Terminal 4 - ngrok for Backend
ngrok http 3001
```

### Step 4: Update Frontend to Use Backend URL
Copy the backend ngrok URL (e.g., `https://abc123.ngrok.io`) and update:
- `vite.config.ts` proxy target
- Or set `VITE_API_URL` environment variable

**You'll get URLs like:**
- Frontend: `https://xyz789.ngrok.io` (share this!)
- Backend: `https://abc123.ngrok.io`

---

## Option 2: Vercel (Permanent - 10 minutes) 🌟

### Deploy Frontend:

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

4. **Follow the prompts** - it's that easy!

**Your site will be live at:** `https://your-project.vercel.app`

### Deploy Backend to Railway:

1. Go to https://railway.app
2. Click "New Project"
3. Click "Deploy from GitHub repo" (or use Railway CLI)
4. Select your repo
5. Railway auto-detects and deploys!

**Update Frontend:**
- Set `VITE_API_URL` to your Railway backend URL
- Redeploy frontend

---

## Option 3: One-Click Deploy Buttons

### Frontend - Deploy to Vercel:
[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new)

### Backend - Deploy to Railway:
[![Deploy on Railway](https://railway.app/button.svg)](https://railway.app/new)

---

## Which Should You Choose?

- **Need it NOW?** → Use ngrok (5 min setup)
- **Want permanent?** → Use Vercel + Railway (15 min setup)
- **Want everything free?** → Vercel + Railway (both have free tiers)

---

## After Deployment

1. Update CORS in backend to allow your frontend domain
2. Set production environment variables
3. Update frontend API URL to production backend
4. Share your public URL! 🎉
