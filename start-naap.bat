@echo off
title Naap - local server
cd /d "%~dp0"
echo.
echo   Naap is running at http://localhost:8000
echo   Keep this window open while you test. Close it to stop.
echo.
start "" "http://localhost:8000"
where python >nul 2>nul && (python -m http.server 8000 & goto :eof)
where py >nul 2>nul && (py -m http.server 8000 & goto :eof)
where npx >nul 2>nul && (npx --yes http-server -p 8000 -c-1 & goto :eof)
echo Could not find Python or Node. Install Python from python.org and run this again.
pause
