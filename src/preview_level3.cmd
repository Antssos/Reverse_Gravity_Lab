@echo off
cd /d "%~dp0"
set "LEVEL3_PICO=..\pico-8\pico8.exe"
if not exist "%LEVEL3_PICO%" set "LEVEL3_PICO=..\..\..\pico-8\pico8.exe"
if defined PICO8_EXE set "LEVEL3_PICO=%PICO8_EXE%"
start "" "%LEVEL3_PICO%" -windowed 1 -width 640 -height 640 -run carts\level3_preview.p8
