@echo off
setlocal
cd /d "%~dp0"

if not defined TASKS_PORT set "TASKS_PORT=8443"
if not defined TASKS_TLS_CERT set "TASKS_TLS_CERT=certs\local-server.crt"
if not defined TASKS_TLS_KEY set "TASKS_TLS_KEY=certs\local-server.key"

if not exist ".venv\Scripts\python.exe" (
  where py >nul 2>nul
  if errorlevel 1 (
    echo Python is missing. Install Python 3.10+ and enable py launcher.
    pause
    exit /b 1
  )
  echo Creating Python virtual environment...
  py -3 -m venv .venv
  if errorlevel 1 (pause & exit /b 1)
)

".venv\Scripts\python.exe" -c "import flask, jwt; from cryptography.x509 import Certificate; assert hasattr(Certificate, 'not_valid_after_utc')" >nul 2>nul
if errorlevel 1 (
  echo Installing Flask dependencies...
  ".venv\Scripts\python.exe" -m pip install -r requirements.txt
  if errorlevel 1 (pause & exit /b 1)
)

if not "%~1"=="" (
  ".venv\Scripts\python.exe" generate_cert.py --ip "%~1" --ensure
  if errorlevel 1 (pause & exit /b 1)
  echo Open on Aurora: https://%~1:%TASKS_PORT%/docs
)

if not exist "%TASKS_TLS_CERT%" (
  echo Run: run_https.bat YOUR_PC_IP
  pause
  exit /b 1
)
if not exist "%TASKS_TLS_KEY%" (
  echo Missing HTTPS private key.
  pause
  exit /b 1
)

echo Open on PC: https://localhost:%TASKS_PORT%/docs
".venv\Scripts\python.exe" app.py
set "SERVER_EXIT=%ERRORLEVEL%"
pause
exit /b %SERVER_EXIT%
