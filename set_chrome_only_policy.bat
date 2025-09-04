@echo off
setlocal enabledelayedexpansion

:: Admin privilege check
net session >nul 2>&1
if %errorlevel% NEQ 0 (
  echo [!] Please run this script as Administrator. Right-click and choose "Run as administrator".
  pause
  exit /b 1
)

echo Applying Chrome policy on this machine (HKLM): allow ONLY whitelist, block everything else...

:: Base key
reg add "HKLM\SOFTWARE\Policies\Google\Chrome" /f >nul

:: Clean up any existing lists (including legacy names)
for %%K in (
  "HKLM\SOFTWARE\Policies\Google\Chrome\URLBlocklist"
  "HKLM\SOFTWARE\Policies\Google\Chrome\URLAllowlist"
  "HKLM\SOFTWARE\Policies\Google\Chrome\URLBlacklist"
  "HKLM\SOFTWARE\Policies\Google\Chrome\URLWhitelist"
) do (
  reg delete %%~K /f >nul 2>&1
)

:: Blocklist: a single '*' means block all URLs
reg add "HKLM\SOFTWARE\Policies\Google\Chrome\URLBlocklist" /f >nul
reg add "HKLM\SOFTWARE\Policies\Google\Chrome\URLBlocklist" /v 1 /t REG_SZ /d "*" /f >nul

:: Allowlist: read from whitelist.txt and apply dynamically
reg add "HKLM\SOFTWARE\Policies\Google\Chrome\URLAllowlist" /f >nul
set /a index=1
for /f "tokens=*" %%a in (%~dp0whitelist.txt) do (
  reg add "HKLM\SOFTWARE\Policies\Google\Chrome\URLAllowlist" /v !index! /t REG_SZ /d "%%a" /f >nul
  set /a index+=1
)

:: Optional: chrome:// pages are not governed by URL matching; no need to allow explicitly

echo Refreshing Group Policy and prompting to restart Chrome...
gpupdate /force >nul

echo Done. Please restart Chrome or open chrome://policy to verify:
echo   - URLBlocklist = ["*"]   Status: OK
echo   - URLAllowlist loaded from whitelist.txt   Status: OK
pause