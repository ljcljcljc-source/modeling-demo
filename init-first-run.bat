@echo off
setlocal
cd /d "%~dp0"

set "BASE=%CD%"
set "PG_CTL=%BASE%\runtime\postgresql12\bin\pg_ctl.exe"
set "INITDB=%BASE%\runtime\postgresql12\bin\initdb.exe"
set "CREATEDB=%BASE%\runtime\postgresql12\bin\createdb.exe"
set "PSQL=%BASE%\runtime\postgresql12\bin\psql.exe"
set "PGDATA=%BASE%\data\pgdata"
set "PGPORT=15432"

if not exist "%INITDB%" (
  echo Missing PostgreSQL 12 runtime: %INITDB%
  echo Put PostgreSQL 12 runtime under runtime\postgresql12 first.
  exit /b 1
)

if exist "%PGDATA%\PG_VERSION" (
  echo Database already initialized.
  exit /b 0
)

if not exist "%BASE%\logs" mkdir "%BASE%\logs"

echo Initializing PostgreSQL data directory...
"%INITDB%" -D "%PGDATA%" -U harness -A trust -E UTF8 --locale=C
if errorlevel 1 exit /b 1

echo Starting PostgreSQL for database creation...
"%PG_CTL%" -D "%PGDATA%" -l "%BASE%\logs\postgres-init.log" -o "-p %PGPORT% -h 127.0.0.1" -w start
if errorlevel 1 exit /b 1

echo Creating application database...
"%CREATEDB%" -h 127.0.0.1 -p %PGPORT% -U harness harness_test
if errorlevel 1 (
  "%PG_CTL%" -D "%PGDATA%" -m fast -w stop
  exit /b 1
)

"%PSQL%" -h 127.0.0.1 -p %PGPORT% -U harness -d postgres -c "alter user harness password 'harness';"

echo Stopping PostgreSQL after initialization...
"%PG_CTL%" -D "%PGDATA%" -m fast -w stop

echo Initial setup finished.
exit /b 0
