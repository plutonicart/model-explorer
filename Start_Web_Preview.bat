@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is required for local preview. The published GitHub site does not require Node.js.
  pause
  exit /b 1
)
node preview.mjs
pause
