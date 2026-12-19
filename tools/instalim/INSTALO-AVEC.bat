@echo off
rem AVEC Accounting: instalimi i plote ne kete server (IIS, SQL, databaza, backup, desktop). Shiko docs\instalimi.md.
net session >nul 2>&1
if errorlevel 1 (
  echo Kerkohet administrator: pranoje dritaren e Windows-it.
  powershell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0'"
  exit /b
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0instalo\instalo-avec.ps1"
echo.
pause
