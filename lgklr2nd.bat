@echo off
title Minimal Log Cleaner - Network Safe
color 0A

:: ===== NETWORK LOGS CLEANUP ONLY =====
echo [1/4] Cleaning DNS logs...
wevtutil cl "Microsoft-Windows-DNS-Client/Operational" >nul 2>&1

echo [2/4] Cleaning TCP/IP logs...
wevtutil cl "Microsoft-Windows-TCPIP/Operational" >nul 2>&1

echo [3/4] Cleaning connection logs...
wevtutil cl "Microsoft-Windows-NCSI/Operational" >nul 2>&1
wevtutil cl "Microsoft-Windows-Netlogon/Operational" >nul 2>&1

echo [4/4] Cleaning SMB logs...
wevtutil cl "Microsoft-Windows-SMBClient/Operational" >nul 2>&1
wevtutil cl "Microsoft-Windows-SMBServer/Operational" >nul 2>&1

echo.
echo [OK] Network logs cleaned
echo [INFO] Network configuration not modified
timeout /t 2 >nul
exit
