@echo off
echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                                                            ║
echo ║     FORMA — Premium Renovation Landing Page               ║
echo ║                                                            ║
echo ╚════════════════════════════════════════════════════════════╝
echo.
echo Starting local server...
echo.
cd /d "%~dp0"
python -m http.server 8000 --bind 127.0.0.1
