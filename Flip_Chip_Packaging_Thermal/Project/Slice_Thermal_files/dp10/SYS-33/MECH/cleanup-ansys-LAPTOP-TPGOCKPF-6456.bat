@echo off
set LOCALHOST=%COMPUTERNAME%
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 13556)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 14760)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 1064)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 6456)

del /F cleanup-ansys-LAPTOP-TPGOCKPF-6456.bat
