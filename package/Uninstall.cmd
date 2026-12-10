@echo off
setlocal
if exist "%~dp0unins000.exe" (
  "%~dp0unins000.exe" %*
  exit /b
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Deinstallieren.ps1" %*
set "result=%errorlevel%"
if not "%result%"=="0" if "%~1"=="" pause
exit /b %result%
