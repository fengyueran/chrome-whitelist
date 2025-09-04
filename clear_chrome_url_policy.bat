@echo off
setlocal

:: Admin privilege check
net session >nul 2>&1
if %errorlevel% NEQ 0 (
  echo [!] Please run this script as Administrator. Right-click and choose "Run as administrator".
  pause
  exit /b 1
)

echo [1/4] Removing Chrome URL access policies (HKLM and HKCU)...

:: Remove existing machine-level URL allow/block lists (new + legacy keys)
for %%K in (
  "HKLM\SOFTWARE\Policies\Google\Chrome\URLBlocklist"
  "HKLM\SOFTWARE\Policies\Google\Chrome\URLAllowlist"
  "HKLM\SOFTWARE\Policies\Google\Chrome\URLBlacklist"
  "HKLM\SOFTWARE\Policies\Google\Chrome\URLWhitelist"
) do (
  reg delete %%~K /f >nul 2>&1
)

:: Remove existing user-level URL allow/block lists (new + legacy keys)
for %%K in (
  "HKCU\SOFTWARE\Policies\Google\Chrome\URLBlocklist"
  "HKCU\SOFTWARE\Policies\Google\Chrome\URLAllowlist"
  "HKCU\SOFTWARE\Policies\Google\Chrome\URLBlacklist"
  "HKCU\SOFTWARE\Policies\Google\Chrome\URLWhitelist"
) do (
  reg delete %%~K /f >nul 2>&1
)

:: ALSO remove value-based policies set directly on the Chrome policy key
for %%V in (URLBlocklist URLAllowlist URLBlacklist URLWhitelist) do (
  reg delete "HKLM\SOFTWARE\Policies\Google\Chrome" /v %%V /f >nul 2>&1
  reg delete "HKCU\SOFTWARE\Policies\Google\Chrome" /v %%V /f >nul 2>&1
)

echo [2/4] Setting Local Group Policy to "Not Configured" by resetting local policy store (affects ALL local admin template policies)...
set "GP_DIR=%SystemRoot%\System32\GroupPolicy"
for /f %%I in ('powershell -NoProfile -Command "(Get-Date).ToString('yyyyMMdd_HHmmss')"') do set "TS=%%I"
set "BACKUP_DIR=%GP_DIR%-backup-%TS%"

echo Backing up %GP_DIR% to %BACKUP_DIR% ...
xcopy /E /I /H /Y "%GP_DIR%" "%BACKUP_DIR%" >nul

:: Delete Registry.pol (Machine/User). This effectively makes policies Not Configured.
del /F /Q "%GP_DIR%\Machine\Registry.pol" 2>nul
del /F /Q "%GP_DIR%\User\Registry.pol" 2>nul

:: On some systems SysWOW64 may contain a mirror (rare); delete if present.
if exist "%SystemRoot%\SysWOW64\GroupPolicy" (
  del /F /Q "%SystemRoot%\SysWOW64\GroupPolicy\Machine\Registry.pol" 2>nul
  del /F /Q "%SystemRoot%\SysWOW64\GroupPolicy\User\Registry.pol" 2>nul
)

echo [3/4] Refreshing Group Policy...
gpupdate /force >nul

echo [4/4] Done.

pause
exit /b 0