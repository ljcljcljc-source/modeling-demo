@echo off
setlocal
cd /d "%~dp0"

set "BASE=%CD%"
set "PG_CTL=%BASE%\runtime\postgresql12\bin\pg_ctl.exe"
set "PGDATA=%BASE%\data\pgdata"

echo Stopping backend...
wmic process where "Name='java.exe' and CommandLine like '%%uml-demo.jar%%'" call terminate > nul 2> nul
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-WmiObject Win32_Process | Where-Object { $_.Name -eq 'java.exe' -and $_.CommandLine -like '*uml-demo.jar*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }" > nul 2> nul

if exist "%PG_CTL%" (
  if exist "%PGDATA%\PG_VERSION" (
    echo Stopping PostgreSQL...
    "%PG_CTL%" -D "%PGDATA%" -m fast -w stop
  )
)

echo Demo stopped.
exit /b 0
