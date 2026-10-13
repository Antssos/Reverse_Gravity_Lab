@echo off
cd /d "%~dp0"
set "LEVEL3_ART_PICO=%USERPROFILE%\Desktop\GameJam\pico-8\pico8.exe"
if defined PICO8_EXE set "LEVEL3_ART_PICO=%PICO8_EXE%"
start "" "%LEVEL3_ART_PICO%" -windowed 1 -width 640 -height 640 -run carts\level3_preview.p8
