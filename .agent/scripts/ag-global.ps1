# Antigravity Global Bootstrap (PowerShell)
# Source of Truth: C:\Users\admin\antigravity-master

$MasterPath = "C:\Users\admin\antigravity-master"
$OllamaUrl = "http://localhost:11434/api/tags"

Write-Host "🌌 Activating Antigravity Global Kit (PowerShell)..." -ForegroundColor Cyan

# 1. Check for Ollama
try {
    $Response = Invoke-WebRequest -Uri $OllamaUrl -Method Get -UseBasicParsing -ErrorAction Ignore
    if ($Response.StatusCode -ne 200) { throw }
} catch {
    Write-Host "⚠️  Ollama is not detected at $OllamaUrl." -ForegroundColor Yellow
    $Choice = Read-Host "❓ Would you like to launch Ollama now? (y/n)"
    if ($Choice -eq "y") {
        Write-Host "🚀 Launching Ollama (gpt-oss:120b:cloud)..."
        Start-Process ollama -ArgumentList "launch claude --model gpt-oss:120b:cloud"
        Start-Sleep -s 5
    }
}

# 2. Setup Project-Level Link
if (Test-Path ".agent") {
    Write-Host "ℹ️  Existing .agent detected. Refreshing link..."
    Remove-Item ".agent" -Recurse -Force -ErrorAction Ignore
}

# Use mklink for robust symbolic linking in Windows
try {
    $null = cmd /c mklink /D .agent "$MasterPath" 2>&1
    if ($LastExitCode -eq 0) {
        Write-Host "✅ Antigravity Specialists linked successfully (Symlink)." -ForegroundColor Green
    } else {
        throw "Missing Privileges"
    }
} catch {
    Write-Host "⚠️  Insufficient privileges for Symlink. Falling back to copy mode..." -ForegroundColor Yellow
    Copy-Item -Path "$MasterPath" -Destination ".agent" -Recurse -Force
    if (Test-Path ".agent") {
        Write-Host "✅ Antigravity Specialists copied successfully (Standalone Mode)!" -ForegroundColor Green
    } else {
        Write-Host "❌ Error: Failed to activate specialists." -ForegroundColor Red
    }
}

Write-Host "🤖 Use '@orchestrator' or '/plan' to begin." -ForegroundColor White
Write-Host "🤝 Run '/handshake' to verify your Ollama bridge and specialists." -ForegroundColor Cyan
