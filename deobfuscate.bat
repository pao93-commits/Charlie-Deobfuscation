@echo off
REM Luraph-Deob interactive wrapper (Windows). Asks for the obfuscated script
REM path, validates it, runs the full pipeline, prints the final Luau path.
setlocal enabledelayedexpansion
:ask
set "SCRIPT="
echo ===============================================
echo   Luraph-Deob -- Luraph deobfuscator (v14.7-v15.2)
echo ===============================================
set /p "SCRIPT=Path to the obfuscated .lua script: "
if not defined SCRIPT goto ask
REM strip surrounding quotes/spaces
set "SCRIPT=!SCRIPT:"=!"
for /f "tokens=* delims= " %%a in ("!SCRIPT!") do set "SCRIPT=%%a"
if not exist "!SCRIPT!" (
  echo [!] File not found: "!SCRIPT!"
  goto ask
)
echo.
echo Running full pipeline on: !SCRIPT!
node "%~dp0deob.js" "!SCRIPT!" -o "!SCRIPT!.deobf.luau"
if errorlevel 1 (
  echo [!] Pipeline reported problems; check messages above.
)
echo.
echo Final deobfuscated Luau saved at:
echo   %~dp0
for %%A in ("!SCRIPT!.deobf.luau") do echo   %%~fA
echo.
pause
goto ask
