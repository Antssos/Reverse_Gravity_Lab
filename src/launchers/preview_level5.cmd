@echo off
cd /d "%~dp0..\.."
set "GAMEJAM_PICO=pico-8\pico8.exe"
if not exist "%GAMEJAM_PICO%" set "GAMEJAM_PICO=%USERPROFILE%\Desktop\GameJam\pico-8\pico8.exe"
if defined PICO8_EXE set "GAMEJAM_PICO=%PICO8_EXE%"
start "" "%GAMEJAM_PICO%" -windowed 1 -width 768 -height 768 -run "src\carts\level5_preview.p8" -p "%~1"
