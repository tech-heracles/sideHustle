@echo off
rem Upgrade i AVEC te Fatos Bregu: databaza + sajti. Kliko me te djathten > Run as administrator.
net session >nul 2>&1
if errorlevel 1 (
  echo Duhet "Run as administrator". Po e hap perseri si administrator...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0UPGRADE-FatosBregu.ps1" %*
echo.
pause
