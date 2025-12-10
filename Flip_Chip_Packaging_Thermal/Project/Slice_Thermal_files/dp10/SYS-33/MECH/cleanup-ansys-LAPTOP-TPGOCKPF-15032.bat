@echo off
set LOCALHOST=%COMPUTERNAME%
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 17688)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 12236)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 12324)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 15032)

del /F cleanup-ansys-LAPTOP-TPGOCKPF-15032.bat
