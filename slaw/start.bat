@echo off
rem Starts slaw@. on this PC (needs Docker Desktop running), then opens it.
cd /d "%~dp0"
docker info >nul 2>&1
if errorlevel 1 (
  echo Docker Desktop is not running. Open Docker Desktop, wait for it to start, and run this again.
  pause
  exit /b 1
)
if not exist .env powershell -NoProfile -Command "$k = -join ((48..57)+(65..90)+(97..122) | Get-Random -Count 62 | %% {[char]$_}); Set-Content -Path .env -Value ('SLAW_SECRET_KEY=' + $k)"
docker compose pull
docker compose up -d
if errorlevel 1 ( pause & exit /b 1 )
echo Waiting for slaw@. to start...
powershell -NoProfile -Command "for ($i=0; $i -lt 60; $i++) { try { Invoke-WebRequest -UseBasicParsing http://localhost:9001/ | Out-Null; break } catch { Start-Sleep 3 } }"
start "" http://localhost:9001/
