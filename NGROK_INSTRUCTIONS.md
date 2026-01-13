# ngrok Setup - Your Public URLs 🌍

## ✅ ngrok Tunnels Started!

Two PowerShell windows should have opened with ngrok running:

### Window 1: Frontend Tunnel (Port 8080)
- Look for a URL like: `https://abc123.ngrok.io`
- **This is your public frontend URL!** Share this with anyone!

### Window 2: Backend Tunnel (Port 3001)  
- Look for a URL like: `https://xyz789.ngrok.io`
- This is your backend API URL

---

## If You See an Auth Error

If the ngrok windows show an authentication error:

1. **Get your free auth token:**
   - Go to: https://dashboard.ngrok.com/get-started/your-authtoken
   - Sign up (free) if you haven't
   - Copy your auth token

2. **Configure ngrok:**
   ```bash
   ngrok config add-authtoken YOUR_TOKEN_HERE
   ```

3. **Restart the tunnels:**
   - Close the ngrok windows
   - Run the setup script again or manually:
     ```bash
     # Terminal 1
     ngrok http 8080
     
     # Terminal 2  
     ngrok http 3001
     ```

---

## Update Frontend to Use Backend URL

Once you have both URLs:

1. **Copy your backend ngrok URL** (from Window 2)

2. **Update `vite.config.ts`:**
   - Change the proxy target from `http://localhost:3001` to your backend ngrok URL
   - Example: `target: "https://xyz789.ngrok.io"`

3. **Restart your frontend dev server** (if running)

---

## Your Public Domain

**Frontend URL:** Check Window 1 for your public URL
- Format: `https://random-string.ngrok.io`
- This is what you share with the world! 🌍

**Backend URL:** Check Window 2 for your backend URL
- Format: `https://random-string.ngrok.io`
- Keep this private (it's your API)

---

## Keep Tunnels Running

- **Keep both PowerShell windows open** to keep tunnels active
- If you close them, the URLs will stop working
- URLs change each time you restart ngrok (unless you have a paid plan)

---

## Next Steps

1. ✅ Copy your frontend ngrok URL
2. ✅ Share it with anyone in the world!
3. ✅ Update vite.config.ts with backend URL (if needed)
4. ✅ Test your site at the public URL

**Your site is now accessible worldwide!** 🎉
