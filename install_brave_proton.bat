@echo off
setlocal enabledelayedexpansion

:: Check for Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo This script requires Administrator privileges.
    echo Please right-click and select "Run as administrator"
    pause
    exit /b
)

cls
echo.
echo ========================================
echo Installing Brave, Proton VPN, GoLogin
echo ========================================
echo.

:: Install Brave Browser
echo [*] Installing Brave Browser...
winget install Brave.Brave -h --accept-source-agreements --accept-package-agreements
if %errorlevel% equ 0 (
    echo [SUCCESS] Brave Browser installed!
) else (
    echo [WARNING] Brave Browser installation may have failed
)
echo.

:: Install Proton VPN
echo [*] Installing Proton VPN...
winget install Proton.ProtonVPN -h --accept-source-agreements --accept-package-agreements
if %errorlevel% equ 0 (
    echo [SUCCESS] Proton VPN installed!
) else (
    echo [WARNING] Proton VPN installation may have failed
)
echo.

:: Download and Install GoLogin
echo [*] Downloading GoLogin...
set "gologinUrl=https://dld.gologin.com/gologin.exe?filename=gologin_.exe&response-content-disposition=attachment;filename=gologin_.exe"
set "gologinFile=%TEMP%\gologin.exe"

powershell -Command "Invoke-WebRequest -Uri '%gologinUrl%' -OutFile '%gologinFile%'"
if %errorlevel% equ 0 (
    echo [SUCCESS] GoLogin downloaded!
    echo [*] Installing GoLogin...
    start /wait "" "%gologinFile%" /S
    echo [SUCCESS] GoLogin installed!
    del "%gologinFile%"
) else (
    echo [WARNING] GoLogin download failed
)
echo.

:: Wait for installations to complete
echo [*] Waiting for all installations to complete...
timeout /t 5 /nobreak
echo.

:end
echo.
echo ========================================
echo Installation Complete!
echo ========================================
echo.
pause
