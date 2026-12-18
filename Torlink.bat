@echo off
title Torlink
rem Node may have just been installed, so add its usual folder to PATH
set "PATH=%PATH%;%ProgramFiles%\nodejs;%APPDATA%\npm"
cd /d "%USERPROFILE%"
rem Try for the newest version; if offline, use the copy already downloaded
call npx --yes torlnk@latest || call npx --yes --prefer-offline torlnk
if errorlevel 1 (
  echo.
  echo  Torlink could not start. Check your internet connection and try again.
  pause
)
