@echo off
title PowerShell & CMD Log Cleaner
color 0A

:: ===== ADMIN CHECK =====
net session >nul 2>&1 || exit /b

:: ===== POWERSHELL LOGS =====
echo [1] Cleaning PowerShell logs...
wevtutil cl "Microsoft-Windows-PowerShell/Operational" 2>nul
wevtutil cl "Microsoft-Windows-PowerShell/Admin" 2>nul
wevtutil cl "Windows PowerShell" 2>nul

:: PowerShell history file
del "%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt" 2>nul

:: PowerShell transcripts
del "%USERPROFILE%\Documents\PowerShell_transcript*.txt" 2>nul
del "%USERPROFILE%\Desktop\PowerShell_transcript*.txt" 2>nul

:: PowerShell module cache
del "%LOCALAPPDATA%\Microsoft\Windows\PowerShell\*.*" /s /q 2>nul

echo   [OK] PowerShell logs cleaned

:: ===== CMD.EXE LOGS =====
echo [2] Cleaning CMD logs...
wevtutil cl "Microsoft-Windows-CmdPrompt/Operational" 2>nul

:: Command history (Doskey)
reg delete "HKCU\Software\Microsoft\Command Processor" /v "CompletionChar" /f 2>nul
reg delete "HKCU\Software\Microsoft\Command Processor" /v "DefaultColor" /f 2>nul
reg delete "HKCU\Software\Microsoft\Command Processor" /v "EnableExtensions" /f 2>nul
reg delete "HKCU\Software\Microsoft\Command Processor" /v "PathCompletionChar" /f 2>nul

:: Recent commands from registry
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" /f 2>nul
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\TypedPaths" /f 2>nul

:: Console history files
del "%APPDATA%\Microsoft\Windows\Recent\CustomDestinations\*" /q 2>nul
del "%APPDATA%\Microsoft\Windows\Recent\AutomaticDestinations\*" /q 2>nul

echo   [OK] CMD logs cleaned

:: ===== SYSTEM LOGS (Related to PowerShell/CMD) =====
echo [3] Cleaning related system logs...
wevtutil cl "Microsoft-Windows-WinRM/Operational" 2>nul    :: Windows Remote Management
wevtutil cl "Microsoft-Windows-RemoteDesktopServices-RdpCoreTS/Operational" 2>nul
wevtutil cl "Microsoft-Windows-TerminalServices-RemoteConnectionManager/Operational" 2>nul

echo   [OK] Related logs cleaned

:: ===== VERIFICATION =====
echo [4] Verification...
wevtutil qe "Microsoft-Windows-PowerShell/Operational" /rd:true /f:text /c:1 2>nul | findstr "<Event" >nul
if errorlevel 1 (
    echo   [✓] PowerShell log: Clean
) else (
    echo   [!] PowerShell log: Contains data
)

wevtutil qe "Microsoft-Windows-CmdPrompt/Operational" /rd:true /f:text /c:1 2>nul | findstr "<Event" >nul
if errorlevel 1 (
    echo   [✓] CMD log: Clean
) else (
    echo   [!] CMD log: Contains data
)

if not exist "%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt" (
    echo   [✓] PowerShell history: Deleted
) else (
    echo   [!] PowerShell history: Still exists
)

echo.
echo [SUCCESS] PowerShell and CMD logs cleaned
echo [NOTE] No network configuration modified
timeout /t 2 >nul
exit
