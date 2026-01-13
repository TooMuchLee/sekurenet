# HTTPS Setup Guide

## ✅ HTTPS Enabled

Your website is now configured to run with HTTPS!

### Access Your Site

- **HTTPS Frontend**: https://localhost:8080
- **HTTP Backend API**: http://localhost:3001 (proxied through HTTPS frontend)

### Important Notes

1. **Self-Signed Certificate Warning**
   - Your browser will show a security warning because we're using self-signed certificates
   - This is normal for local development
   - Click "Advanced" → "Proceed to localhost" (or similar) to continue

2. **How It Works**
   - Vite automatically generates self-signed SSL certificates
   - The frontend runs on HTTPS (port 8080)
   - The backend API runs on HTTP (port 3001) but is proxied through the HTTPS frontend
   - All API requests from the frontend go through the HTTPS proxy

3. **CORS Configuration**
   - Backend CORS has been updated to allow HTTPS origins
   - Both HTTP and HTTPS localhost origins are allowed

### Browser Security Warning

When you first visit https://localhost:8080, you'll see a warning like:

```
Your connection is not private
NET::ERR_CERT_AUTHORITY_INVALID
```

**To proceed:**
- Click "Advanced" or "Show Details"
- Click "Proceed to localhost (unsafe)" or "Accept the Risk and Continue"
- The site will load normally

### Production Deployment

For production, you'll want to:
1. Use a proper SSL certificate (Let's Encrypt, Cloudflare, etc.)
2. Configure your hosting provider's HTTPS settings
3. Update CORS to only allow your production domain

### Troubleshooting

If HTTPS doesn't work:
1. Make sure port 8080 is not in use by another process
2. Check that the Vite dev server started successfully
3. Try clearing your browser cache
4. Check browser console for any errors
