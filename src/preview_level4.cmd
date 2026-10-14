@echo off
cd /d "%~dp0"
start "" "..\pico-8\pico8.exe" -windowed 1 -width 640 -height 640 -run carts\level3_preview.p8 -p level4
