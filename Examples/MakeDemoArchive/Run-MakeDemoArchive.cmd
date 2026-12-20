@echo off
setlocal

set "SCRIPT=%~dp0MakeDemoArchive.ps1"
if not exist "%SCRIPT%" (
    echo ERROR: MakeDemoArchive.ps1 was not found next to this launcher.
    echo Expected: "%SCRIPT%"
    pause
    exit /b 1
)

powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"
exit /b %ERRORLEVEL%
