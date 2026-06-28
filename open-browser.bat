@echo off
setlocal
cd /d "%~dp0"
set "BASE=%CD%"
set "SERVER_PORT=8080"
if exist "%BASE%\runtime\server-port.txt" (
  set /p SERVER_PORT=<"%BASE%\runtime\server-port.txt"
)
start "" "http://127.0.0.1:%SERVER_PORT%/index.html"
exit /b 0
