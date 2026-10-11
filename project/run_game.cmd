@echo off
setlocal
pushd "%~dp0"
start "" "%~dp0..\pico-8\pico8.exe" -windowed 1 -width 640 -height 640 -run practice.p8
popd
