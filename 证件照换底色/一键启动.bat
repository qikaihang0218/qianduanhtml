@echo off
title ID Photo Background - Local Server
cd /d "%~dp0"
echo ============================================
echo    ID Photo Background Changer
echo    Local server on http://127.0.0.1:8000
echo ============================================
echo.
echo   Browser will open automatically.
echo   Keep this window open while using the tool.
echo   Press Ctrl+C to stop the server.
echo.
start "" http://127.0.0.1:8000
python -m http.server 8000 --bind 127.0.0.1
if errorlevel 1 (
  echo.
  echo [ERROR] Failed to start. Port 8000 may be in use.
  echo Close other servers or edit the port in this file.
  pause
)
