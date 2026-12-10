@echo off
chcp 65001 >nul
title Antigravity - Model Diagnostics
pushd "%~dp0"
set "PS_CMD=powershell.exe"
where pwsh.exe >nul 2>&1
if %errorlevel% equ 0 set "PS_CMD=pwsh.exe"

%PS_CMD% -NoProfile -ExecutionPolicy Bypass -File "%~dp0test-models.ps1" %*
set "EXIT_CODE=%errorlevel%"
popd
pause
exit /b %EXIT_CODE%
