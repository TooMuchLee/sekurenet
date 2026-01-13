# Quick Public Access Script
# This will start ngrok tunnels for both frontend and backend

Write-Host "🌍 Setting up public access..." -ForegroundColor Cyan
Write-Host ""

# Check if ngrok is installed
$ngrokInstalled = Get-Command ngrok -ErrorAction SilentlyContinue
if (-not $ngrokInstalled) {
    Write-Host "❌ ngrok is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please restart your terminal or add ngrok to PATH" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ ngrok is installed" -ForegroundColor Green
Write-Host ""

# Check if auth token is configured
Write-Host "📝 Checking ngrok configuration..." -ForegroundColor Cyan
$ngrokConfig = "$env:USERPROFILE\.ngrok2\ngrok.yml"
if (-not (Test-Path $ngrokConfig)) {
    Write-Host ""
    Write-Host "⚠️  ngrok auth token not configured!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To get your auth token:" -ForegroundColor Cyan
    Write-Host "1. Sign up at: https://dashboard.ngrok.com" -ForegroundColor White
    Write-Host "2. Copy your auth token from the dashboard" -ForegroundColor White
    Write-Host "3. Run: ngrok config add-authtoken YOUR_TOKEN" -ForegroundColor White
    Write-Host ""
    $continue = Read-Host "Do you want to configure it now? (y/n)"
    if ($continue -eq "y" -or $continue -eq "Y") {
        $token = Read-Host "Enter your ngrok auth token"
        if ($token) {
            ngrok config add-authtoken $token
            Write-Host "✅ Auth token configured!" -ForegroundColor Green
        }
    } else {
        Write-Host "Please configure ngrok auth token first" -ForegroundColor Yellow
        exit 1
    }
}

Write-Host ""
Write-Host "🚀 Starting ngrok tunnels..." -ForegroundColor Cyan
Write-Host ""
Write-Host "Frontend will be available at: https://xxxxx.ngrok.io" -ForegroundColor Green
Write-Host "Backend will be available at: https://xxxxx.ngrok.io" -ForegroundColor Green
Write-Host ""
Write-Host "⚠️  Keep these windows open to keep tunnels active" -ForegroundColor Yellow
Write-Host ""

# Start ngrok tunnels in separate windows
Start-Process powershell -ArgumentList "-NoExit", "-Command", "ngrok http 8080"
Start-Sleep -Seconds 2
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\server'; ngrok http 3001"

Write-Host "✅ ngrok tunnels started!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Next steps:" -ForegroundColor Cyan
Write-Host "1. Copy the frontend ngrok URL (from the ngrok window)" -ForegroundColor White
Write-Host "2. Copy the backend ngrok URL (from the other ngrok window)" -ForegroundColor White
Write-Host "3. Update vite.config.ts proxy target to use backend ngrok URL" -ForegroundColor White
Write-Host "4. Share your frontend ngrok URL with the world! 🌍" -ForegroundColor White
