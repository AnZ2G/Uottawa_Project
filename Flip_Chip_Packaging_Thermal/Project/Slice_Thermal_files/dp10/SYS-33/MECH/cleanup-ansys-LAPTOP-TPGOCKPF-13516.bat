@echo off
set LOCALHOST=%COMPUTERNAME%
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 10000)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 9196)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 2024)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 13516)

del /F cleanup-ansys-LAPTOP-TPGOCKPF-13516.bat
