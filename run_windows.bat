@echo off
cd /d "%~dp0"
echo ========================================
echo          HIREQURIO LOCAL SETUP
echo ========================================
where py >nul 2>nul
if %errorlevel%==0 (set PY=py) else (set PY=python)
if not exist .venv (
  echo Creating Python virtual environment...
  %PY% -m venv .venv
)
call .venv\Scripts\activate.bat
echo Installing required packages...
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
echo.
echo Starting HIREQURIO at http://127.0.0.1:8000
echo Demo recruiter: demo.recruiter@hirequrio.local / Demo@12345
echo Press CTRL+C to stop the server.
python -m uvicorn backend.main:app --host 127.0.0.1 --port 8000
pause
