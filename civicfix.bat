@echo off
TITLE CivicFix Local Website
cd /d "%~dp0"
echo.
echo ==================================================
echo  CivicFix - Smart Complaint Management System
echo ==================================================
echo.

python --version >nul 2>&1
if errorlevel 1 (
    echo Python was not found. Please install Python and tick "Add python.exe to PATH".
    echo Download: https://www.python.org/downloads/
    pause
    exit /b 1
)

python -c "import flask, flask_sqlalchemy, flask_login" >nul 2>&1
if errorlevel 1 (
    echo Installing required local packages...
    python -m pip install -r requirements-local.txt
    if errorlevel 1 (
        echo.
        echo Package installation failed. Try running this manually:
        echo python -m pip install -r requirements-local.txt
        pause
        exit /b 1
    )
)

echo Starting CivicFix...
echo Opening http://127.0.0.1:5000 in your browser...
echo Keep this window open while using the website.
echo.
start "" cmd /c "timeout /t 3 >nul & start http://127.0.0.1:5000"
python app.py
pause
