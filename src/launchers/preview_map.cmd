@echo off
cd /d "%~dp0.."
set "GAMEJAM_PICO=..\pico-8\pico8.exe"
if defined PICO8_EXE set "GAMEJAM_PICO=%PICO8_EXE%"
start "" "%GAMEJAM_PICO%" -windowed 1 -width 640 -height 640 -run "carts\archive\map_preview.p8" -p level2
