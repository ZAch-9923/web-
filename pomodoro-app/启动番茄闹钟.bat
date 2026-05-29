@echo off
chcp 65001 >nul
cd /d "C:\Users\76923\Desktop\frontend-demo"

:: Check if server is already running
powershell -Command "try { $r = Invoke-WebRequest -Uri http://127.0.0.1:5500/ -TimeoutSec 2 -UseBasicParsing; exit 1 } catch { exit 0 }" >nul 2>&1
if %errorlevel% equ 1 goto :launch

:: Start Perl HTTP server
echo Starting local server...
start /b perl server.pl 5500
timeout /t 2 /nobreak >nul

:launch
:: Try Chrome app mode first, then Edge
start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" --app=http://127.0.0.1:5500/pomodoro-app/ --window-size=440,680 2>nul
if %errorlevel% neq 0 (
  start "" "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --app=http://127.0.0.1:5500/pomodoro-app/ --window-size=440,680 2>nul
)

echo Pomodoro app launched!
timeout /t 2 /nobreak >nul
exit
