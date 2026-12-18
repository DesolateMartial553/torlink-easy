@echo off
setlocal
title Torlink setup
echo.
echo  Setting up Torlink. This takes a minute or two. Please wait...
echo.

rem --- 1. Make sure Node.js (version 22 or newer) is installed ---
set "NODEOK=0"
where node >nul 2>nul && (
  for /f "tokens=1 delims=." %%v in ('node -p "process.versions.node"') do if %%v GEQ 22 set "NODEOK=1"
)
if "%NODEOK%"=="0" (
  echo  Installing Node.js ^(the one thing Torlink needs^)...
  winget install -e --id OpenJS.NodeJS.LTS --silent --accept-source-agreements --accept-package-agreements
  if errorlevel 1 (
    echo.
    echo  Automatic install did not work. Opening the Node.js website instead.
    echo  Download the big green LTS button, install it, then double-click this file again.
    start https://nodejs.org
    pause
    exit /b 1
  )
)

rem --- 2. Put the launcher somewhere permanent ---
set "DEST=%LOCALAPPDATA%\Torlink"
if not exist "%DEST%" mkdir "%DEST%"
copy /y "%~dp0Torlink.bat" "%DEST%\Torlink.bat" >nul

rem --- 3. Desktop shortcut ---
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Torlink.lnk'); $s.TargetPath='%DEST%\Torlink.bat'; $s.WorkingDirectory=[Environment]::GetFolderPath('UserProfile'); $s.IconLocation='%SystemRoot%\System32\shell32.dll,13'; $s.Save()"

echo.
echo  All done! There is now a "Torlink" icon on your Desktop.
echo  Starting it for the first time...
echo.
timeout /t 3 >nul
call "%DEST%\Torlink.bat"
