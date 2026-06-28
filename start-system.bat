@echo off
setlocal
cd /d "%~dp0"

set "BASE=%CD%"
set "JAVA_EXE=%BASE%\runtime\jdk11\bin\java.exe"
set "PG_CTL=%BASE%\runtime\postgresql12\bin\pg_ctl.exe"
set "PGDATA=%BASE%\data\pgdata"
set "PGPORT=15432"
set "SERVER_PORT=8080"
set "SERVER_PORT_FILE=%BASE%\runtime\server-port.txt"

if not exist "%JAVA_EXE%" (
  echo Missing Java 11 runtime: %JAVA_EXE%
  echo Put Java 11 runtime under runtime\jdk11 first.
  exit /b 1
)

if not exist "%PG_CTL%" (
  echo Missing PostgreSQL 12 runtime: %PG_CTL%
  echo Put PostgreSQL 12 runtime under runtime\postgresql12 first.
  exit /b 1
)

if not exist "%PGDATA%\PG_VERSION" (
  call "%BASE%\init-first-run.bat"
  if errorlevel 1 exit /b 1
)

if not exist "%BASE%\logs" mkdir "%BASE%\logs"

if exist "%SERVER_PORT_FILE%" del "%SERVER_PORT_FILE%" > nul 2> nul
for /L %%P in (8080,1,8120) do (
  netstat -ano | findstr /C:":%%P " | findstr /C:"LISTENING" > nul
  if errorlevel 1 (
    set "SERVER_PORT=%%P"
    goto :server_port_found
  )
)
echo No free backend port found in 8080-8120.
exit /b 1

:server_port_found
echo Using backend port %SERVER_PORT%.
echo %SERVER_PORT%>"%SERVER_PORT_FILE%"

echo Starting PostgreSQL...
"%PG_CTL%" -D "%PGDATA%" -l "%BASE%\logs\postgres.log" -o "-p %PGPORT% -h 127.0.0.1" -w start
if errorlevel 1 exit /b 1

set "DB_URL=jdbc:postgresql://127.0.0.1:%PGPORT%/harness_test"
set "DB_USER=harness"
set "DB_PASSWORD=harness"
set "SERVER_PORT=%SERVER_PORT%"
set "CORS_ALLOWED_ORIGINS=http://127.0.0.1:%SERVER_PORT%,http://localhost:%SERVER_PORT%"
set "APP_WEB_ROOT=%BASE%\app\web"

echo Starting backend...
start "modeling-demo-backend" /min cmd /c "title modeling-demo-backend && ""%JAVA_EXE%"" -jar ""%BASE%\app\uml-demo.jar"" >> ""%BASE%\logs\backend.log"" 2>&1"

echo Waiting for backend...
ping 127.0.0.1 -n 9 > nul
call "%BASE%\open-browser.bat"

echo Demo is starting at http://127.0.0.1:%SERVER_PORT%/
exit /b 0
