@echo off
title Apache & WebLogic Log Cleaner - MAXIMUM
color 0A
mode con: cols=100 lines=40

:: ===== COMPLETE APACHE LOG CLEANUP =====
echo =======================================================
echo               COMPLETE APACHE LOG CLEANUP
echo =======================================================
echo.

echo [1] XAMPP Apache (most common)...
if exist "C:\xampp\apache\logs\*" (
    echo   Found: C:\xampp\apache\logs\
    dir "C:\xampp\apache\logs\*.*" | find "Fichier(s)"
    del /f /s /q "C:\xampp\apache\logs\*" 2>nul
    echo   [DELETED] XAMPP Apache logs
)

echo [2] Apache 2.4 Standard Installations...
for %%d in (C D E F) do (
    if exist "%%d:\Apache24\logs\*" (
        echo   Found: %%d:\Apache24\logs\
        dir "%%d:\Apache24\logs\*.*" | find "Fichier(s)"
        del /f /s /q "%%d:\Apache24\logs\*" 2>nul
        echo   [DELETED] Apache24 logs on %%d:
    )
    if exist "%%d:\Apache2.4\logs\*" (
        echo   Found: %%d:\Apache2.4\logs\
        dir "%%d:\Apache2.4\logs\*.*" | find "Fichier(s)"
        del /f /s /q "%%d:\Apache2.4\logs\*" 2>nul
        echo   [DELETED] Apache2.4 logs on %%d:
    )
)

echo [3] WAMP Servers...
if exist "C:\wamp64\bin\apache\apache*\logs\*" (
    for /d %%d in ("C:\wamp64\bin\apache\apache*") do (
        if exist "%%d\logs\*" (
            echo   Found: %%d\logs\
            dir "%%d\logs\*.*" | find "Fichier(s)"
            del /f /s /q "%%d\logs\*" 2>nul
            echo   [DELETED] WAMP Apache logs
        )
    )
)

echo [4] Program Files Apache...
if exist "%PROGRAMFILES%\Apache Software Foundation\Apache*\logs\*" (
    for /d %%d in ("%PROGRAMFILES%\Apache Software Foundation\Apache*") do (
        if exist "%%d\logs\*" (
            echo   Found: %%d\logs\
            dir "%%d\logs\*.*" | find "Fichier(s)"
            del /f /s /q "%%d\logs\*" 2>nul
            echo   [DELETED] Program Files Apache logs
        )
    )
)

echo [5] Apache in Program Files (x86)...
if exist "%PROGRAMFILES(x86)%\Apache Software Foundation\Apache*\logs\*" (
    for /d %%d in ("%PROGRAMFILES(x86)%\Apache Software Foundation\Apache*") do (
        if exist "%%d\logs\*" (
            echo   Found: %%d\logs\
            dir "%%d\logs\*.*" | find "Fichier(s)"
            del /f /s /q "%%d\logs\*" 2>nul
            echo   [DELETED] Program Files (x86) Apache logs
        )
    )
)

echo [6] Apache Service Logs (Windows Event Log)...
wevtutil cl "Apache HTTP Server" 2>nul && echo   [DELETED] Apache Event Log

echo [7] Apache in all drives root...
for %%d in (C D E F G H) do (
    if exist "%%d:\Apache\logs\*" (
        echo   Found: %%d:\Apache\logs\
        dir "%%d:\Apache\logs\*.*" | find "Fichier(s)"
        del /f /s /q "%%d:\Apache\logs\*" 2>nul
        echo   [DELETED] Apache logs on %%d:
    )
)

:: ===== COMPLETE WEBLOGIC LOG CLEANUP =====
echo.
echo =======================================================
echo              COMPLETE WEBLOGIC LOG CLEANUP
echo =======================================================
echo.

echo [1] Standard Oracle Middleware Structure...
for %%d in (C D E F) do (
    if exist "%%d:\Oracle\Middleware\user_projects\domains\*" (
        echo   Found WebLogic domains on %%d:\
        for /f "delims=" %%i in ('dir /b /ad "%%d:\Oracle\Middleware\user_projects\domains\*" 2^>nul') do (
            echo   Checking domain: %%i
            if exist "%%d:\Oracle\Middleware\user_projects\domains\%%i\servers\*\logs\*" (
                dir "%%d:\Oracle\Middleware\user_projects\domains\%%i\servers\*\logs\*.*" | find "Fichier(s)"
                del /f /s /q "%%d:\Oracle\Middleware\user_projects\domains\%%i\servers\*\logs\*" 2>nul
                echo   [DELETED] Server logs in domain %%i
            )
        )
    )
)

echo [2] WebLogic Server Logs...
for %%d in (C D E F) do (
    if exist "%%d:\Oracle\Middleware\wlserver\*\logs\*" (
        echo   Found: %%d:\Oracle\Middleware\wlserver\*\logs\
        dir "%%d:\Oracle\Middleware\wlserver\*\logs\*.*" | find "Fichier(s)"
        del /f /s /q "%%d:\Oracle\Middleware\wlserver\*\logs\*" 2>nul
        echo   [DELETED] WebLogic server logs
    )
)

echo [3] WebLogic in all possible locations...
for %%d in (C D E F) do (
    if exist "%%d:\Oracle\*\user_projects\domains\*\servers\*\logs\*" (
        echo   Found alternative Oracle path on %%d:\
        dir "%%d:\Oracle\*\user_projects\domains\*\servers\*\logs\*.*" | find "Fichier(s)"
        del /f /s /q "%%d:\Oracle\*\user_projects\domains\*\servers\*\logs\*" 2>nul
        echo   [DELETED] Alternative Oracle logs
    )
)

echo [4] Old BEA WebLogic...
for %%d in (C D E F) do (
    if exist "%%d:\bea\user_projects\domains\*\servers\*\logs\*" (
        echo   Found old BEA WebLogic on %%d:\
        dir "%%d:\bea\user_projects\domains\*\servers\*\logs\*.*" | find "Fichier(s)"
        del /f /s /q "%%d:\bea\user_projects\domains\*\servers\*\logs\*" 2>nul
        echo   [DELETED] BEA WebLogic logs
    )
)

echo [5] AdminServer.log everywhere...
for %%d in (C D E F) do (
    dir /s /b "%%d:\AdminServer.log" 2>nul > "%TEMP%\adminserver.tmp"
    if exist "%TEMP%\adminserver.tmp" (
        for /f "delims=" %%f in ('type "%TEMP%\adminserver.tmp"') do (
            echo   Found: %%f
            del /f /q "%%f" 2>nul
            echo   [DELETED] AdminServer.log
        )
        del "%TEMP%\adminserver.tmp" 2>nul
    )
)

echo [6] WebLogic in Temp directories...
del /f /q "%USERPROFILE%\AppData\Local\Temp\AdminServer.log" 2>nul && echo   [DELETED] Temp AdminServer.log
del /f /q "%TEMP%\AdminServer.log" 2>nul && echo   [DELETED] System Temp AdminServer.log
del /f /q "C:\Windows\Temp\AdminServer.log" 2>nul && echo   [DELETED] Windows Temp AdminServer.log

echo [7] WebLogic log files in all drives...
for %%d in (C D E F G H) do (
    for %%f in (access.log diagnostics.log *.out *.log) do (
        dir /s /b "%%d:\%%f" 2>nul | findstr /i "weblogic\\\|oracle\\\|bea\\" > "%TEMP%\weblogic_%%f.tmp"
        if exist "%TEMP%\weblogic_%%f.tmp" (
            for /f "delims=" %%l in ('type "%TEMP%\weblogic_%%f.tmp"') do (
                echo   Found WebLogic: %%l
                del /f /q "%%l" 2>nul
                echo   [DELETED] WebLogic file
            )
            del "%TEMP%\weblogic_%%f.tmp" 2>nul
        )
    )
)

:: ===== VERIFICATION AND REPORT =====
echo.
echo =======================================================
echo                   VERIFICATION REPORT
echo =======================================================
echo.

set "apache_remaining="
set "weblogic_remaining="

echo [APACHE LOGS CHECK]
for %%d in (C D E F) do (
    dir /s /b "%%d:\access.log" "%%d:\error.log" "%%d:\httpd.log" 2>nul | findstr /i "apache\\\|xampp\\\|wamp\\" >nul
    if not errorlevel 1 (
        set "apache_remaining=YES"
        echo   [!] Apache logs still found on %%d:\
    )
)

echo.
echo [WEBLOGIC LOGS CHECK]
for %%d in (C D E F) do (
    dir /s /b "%%d:\AdminServer.log" "%%d:\access.log" "%%d:\*.out" 2>nul | findstr /i "weblogic\\\|oracle\\\|bea\\" >nul
    if not errorlevel 1 (
        set "weblogic_remaining=YES"
        echo   [!] WebLogic logs still found on %%d:\
    )
)

echo.
echo =======================================================
echo                     FINAL STATUS
echo =======================================================
echo.

if not defined apache_remaining (
    echo [✓] ALL Apache logs cleaned successfully
) else (
    echo [!] Some Apache logs may remain
)

if not defined weblogic_remaining (
    echo [✓] ALL WebLogic logs cleaned successfully
) else (
    echo [!] Some WebLogic logs may remain
)

echo.
echo [STATISTICS]
for /f "tokens=3" %%a in ('dir /s "C:\xampp\apache\logs\*.log" 2^>nul ^| find "Fichier(s)"') do echo   XAMPP: %%a log files deleted
for /f "tokens=3" %%a in ('dir /s "C:\Apache24\logs\*.log" 2^>nul ^| find "Fichier(s)"') do echo   Apache24: %%a log files deleted
for /f "tokens=3" %%a in ('dir /s "C:\Oracle\Middleware\user_projects\domains\*\servers\*\logs\*.log" 2^>nul ^| find "Fichier(s)"') do echo   WebLogic: %%a log files deleted

echo.
echo =======================================================
echo        Apache & WebLogic Log Cleanup COMPLETE
echo =======================================================
echo.

timeout /t 5 >nul
exit

