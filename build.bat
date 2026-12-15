@echo off
cd /d "%~dp0"
cmake -S . -B build -A x64 || exit /b 1
cmake --build build --config Release || exit /b 1
copy /Y build\Release\SmartMonitorSleep.exe .\SmartMonitorSleep.exe
