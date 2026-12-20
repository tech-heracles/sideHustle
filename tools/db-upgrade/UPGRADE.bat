@echo off
rem Upgrade i AVEC (databaza + sajti) ne serverin e klientit. Kliko me te djathten > Run as administrator.
rem Vetem kontroll pa ndryshime: UPGRADE.bat -Kontrollo
net session >nul 2>&1
if errorlevel 1 (
  echo Duhet "Run as administrator". Po e hap perseri si administrator...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -ArgumentList '%*' -Verb RunAs"
  exit /b
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0UPGRADE.ps1" %*
echo.
pause
