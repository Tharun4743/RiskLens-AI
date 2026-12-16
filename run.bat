@echo off
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo [RiskLens AI] Creating Python virtual environment...
    python -m venv .venv
)
call ".venv\Scripts\activate.bat"

echo [RiskLens AI] Installing Python dependencies...
pip install -r requirements.txt
if errorlevel 1 (
    echo [RiskLens AI] Failed to install Python dependencies.
    pause
    exit /b 1
)

if not exist "frontend\dist\index.html" (
    echo [RiskLens AI] Building frontend distribution...
    pushd frontend
    if not exist "node_modules" call npm install
    call npm run build
    popd
)

echo [RiskLens AI] Starting server at http://localhost:8000 ...
python app.py
endlocal