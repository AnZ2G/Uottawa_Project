@echo off
set LOCALHOST=%COMPUTERNAME%
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 15608)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 13016)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 1068)
if /i "%LOCALHOST%"=="LAPTOP-TPGOCKPF" (taskkill /f /pid 8256)

del /F cleanup-ansys-LAPTOP-TPGOCKPF-8256.bat
