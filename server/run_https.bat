<<<<<<< HEAD
@echo off
setlocal
cd /d "%~dp0"

REM Swagger UI renderer version (independent of /api/v1 and /api/v2).
REM You can change this to 5.29.0 or another published swagger-ui-dist release.
if not defined SWAGGER_UI_VERSION set "SWAGGER_UI_VERSION=5.17.14"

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

".venv\Scripts\python.exe" -c "import flask, jwt, cryptography" >nul 2>nul
if errorlevel 1 (
  echo Installing Flask dependencies...
  ".venv\Scripts\python.exe" -m pip install -r requirements.txt
  if errorlevel 1 (pause & exit /b 1)
)

if not exist "certs\server.crt" (
  echo Missing certs\server.crt
  echo Run: .venv\Scripts\python.exe generate_cert.py --ip YOUR_PC_IP
  pause
  exit /b 1
)
if not exist "certs\server.key" (
  echo Missing certs\server.key
  pause
  exit /b 1
)

echo Swagger UI version: %SWAGGER_UI_VERSION%
echo Open https://localhost:8443/docs
".venv\Scripts\python.exe" app.py
pause
=======
@echo off
setlocal
cd /d "%~dp0"

REM Swagger UI renderer version (independent of /api/v1 and /api/v2).
REM You can change this to 5.29.0 or another published swagger-ui-dist release.
if not defined SWAGGER_UI_VERSION set "SWAGGER_UI_VERSION=5.17.14"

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

".venv\Scripts\python.exe" -c "import flask, jwt, cryptography" >nul 2>nul
if errorlevel 1 (
  echo Installing Flask dependencies...
  ".venv\Scripts\python.exe" -m pip install -r requirements.txt
  if errorlevel 1 (pause & exit /b 1)
)

if not exist "certs\server.crt" (
  echo Missing certs\server.crt
  echo Run: .venv\Scripts\python.exe generate_cert.py --ip YOUR_PC_IP
  pause
  exit /b 1
)
if not exist "certs\server.key" (
  echo Missing certs\server.key
  pause
  exit /b 1
)

echo Swagger UI version: %SWAGGER_UI_VERSION%
echo Open https://localhost:8443/docs
".venv\Scripts\python.exe" app.py
pause
>>>>>>> 0824f17ea6aa8612dbcf43de518ec0f4fc733fe0
