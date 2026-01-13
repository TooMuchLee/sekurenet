Write-Host "🌍 Setting up ngrok for public access..." -ForegroundColor Cyan
Write-Host ""

$token = Read-Host "Enter your ngrok auth token (get it from https://dashboard.ngrok.com/get-started/your-authtoken)"

if ($token) {
    ngrok config add-authtoken $token
    Write-Host ""
    Write-Host "✅ ngrok configured!" -ForegroundColor Green
    Write-Host ""
    Write-Host "🚀 Starting ngrok tunnel for frontend (port 8080)..." -ForegroundColor Cyan
    Write-Host "Your public URL will appear in the ngrok window!" -ForegroundColor Yellow
    Write-Host ""
    
    # Start ngrok in a new window
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "ngrok http 8080"
    
    Write-Host "✅ ngrok tunnel started!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📋 Check the ngrok window for your public URL (e.g., https://abc123.ngrok.io)" -ForegroundColor Cyan
    Write-Host "🌍 Share that URL with anyone in the world!" -ForegroundColor Green
} else {
    Write-Host "❌ No token provided" -ForegroundColor Red
}
