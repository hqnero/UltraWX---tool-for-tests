@echo off
setlocal EnableDelayedExpansion
title ULTRAWX
mode con: cols=84 lines=30

set "LOGFILE=%~dp0ultrawx_log.txt"
echo [%date% %time%] Session started >> "%LOGFILE%"

:MENU
cls
echo.
echo                     ---------------------------------------------
echo                     -                                           -
echo                     -                //ULTRAWX//                -
echo                     -           ULTRA TOOL FOR TESTS            -
echo                     -                                           -
echo                     ---------------------------------------------
echo       ========================================================================
echo       = 1] Test UAC (run prog.exe in path this app as admin rights)           =
echo       = 2] Test kill process (not recommended : killing system processes)    =
echo       = 3] Test sound (type word and narrator says it for test sound)        =
echo       = 4] Test network connection (type link and program pings it)          =
echo       = 5] Restart explorer (if you need)                                    =
echo       = 6] Check junk files (temp and like this)                             =
echo       = 7] Test blocks caused by a virus (cmd, task mgr and like this)       =
echo       = 8] Exit                                                              =
echo       ========================================================================
echo.
set /p "choice=                         Select an option [1-8]: "

if "%choice%"=="1" goto TEST_UAC
if "%choice%"=="2" goto TEST_KILL
if "%choice%"=="3" goto TEST_SOUND
if "%choice%"=="4" goto TEST_NET
if "%choice%"=="5" goto RESTART_EXP
if "%choice%"=="6" goto CHECK_JUNK
if "%choice%"=="7" goto TEST_BLOCKS
if "%choice%"=="8" goto EXIT_APP

echo.
echo                         [ERROR] Invalid option. Try again.
echo [%date% %time%] Invalid menu choice: %choice% >> "%LOGFILE%"
timeout /t 2 >nul
goto MENU

:TEST_UAC
cls
echo.
echo [LOG] Starting UAC elevation test...
echo [%date% %time%] [1] Test UAC initiated >> "%LOGFILE%"
if exist "%~dp0prog.exe" (
    echo [LOG] Found prog.exe. Requesting Administrator privileges...
    echo [%date% %time%] [1] Launching "%~dp0prog.exe" with elevation >> "%LOGFILE%"
    powershell -Command "Start-Process '%~dp0prog.exe' -Verb RunAs" 2>>"%LOGFILE%"
    if !errorlevel! equ 0 (
        echo [SUCCESS] Elevation request sent.
        echo [%date% %time%] [1] UAC prompt accepted / process started >> "%LOGFILE%"
    ) else (
        echo [FAILED] UAC prompt was canceled or an error occurred.
        echo [%date% %time%] [1] UAC elevation failed or canceled >> "%LOGFILE%"
    )
) else (
    echo [ERROR] "prog.exe" not found in "%~dp0"
    echo [%date% %time%] [1] Error: prog.exe not found in %~dp0 >> "%LOGFILE%"
)
echo.
pause
goto MENU

:TEST_KILL
cls
echo.
echo [WARNING] Killing critical processes may cause a BSOD or data loss.
set /p "proc=Enter process name to terminate (e.g., notepad.exe): "
if "%proc%"=="" goto MENU
echo [LOG] Attempting to kill process: %proc%...
echo [%date% %time%] [2] Attempting taskkill on %proc% >> "%LOGFILE%"
taskkill /F /IM "%proc%" >> "%LOGFILE%" 2>&1
if !errorlevel! equ 0 (
    echo [SUCCESS] Process "%proc%" terminated.
) else (
    echo [FAILED] Could not terminate "%proc%". Check logs for details.
)
echo.
pause
goto MENU

:TEST_SOUND
cls
echo.
set /p "speech=Enter text for Narrator/TTS to speak: "
if "%speech%"=="" goto MENU
echo [LOG] Initializing Speech Synthesizer...
echo [%date% %time%] [3] TTS Test triggered with text: "%speech%" >> "%LOGFILE%"
powershell -Command "Add-Type -AssemblyName System.Speech; $synth = New-Object System.Speech.Synthesis.SpeechSynthesizer; $synth.Speak('%speech%')" >> "%LOGFILE%" 2>&1
if !errorlevel! equ 0 (
    echo [SUCCESS] Audio playback finished.
    echo [%date% %time%] [3] TTS playback succeeded >> "%LOGFILE%"
) else (
    echo [FAILED] Audio playback error.
    echo [%date% %time%] [3] TTS playback failed >> "%LOGFILE%"
)
echo.
pause
goto MENU

:TEST_NET
cls
echo.
set /p "host=Enter domain or IP to ping (e.g., google.com): "
if "%host%"=="" goto MENU
echo [LOG] Pinging %host%...
echo [%date% %time%] [4] Pinging target: %host% >> "%LOGFILE%"
ping -n 4 "%host%"
ping -n 1 "%host%" >nul 2>&1
if !errorlevel! equ 0 (
    echo.
    echo [SUCCESS] Host %host% is reachable.
    echo [%date% %time%] [4] Ping to %host% succeeded >> "%LOGFILE%"
) else (
    echo.
    echo [FAILED] Host %host% is unreachable.
    echo [%date% %time%] [4] Ping to %host% failed >> "%LOGFILE%"
)
echo.
pause
goto MENU

:RESTART_EXP
cls
echo.
echo [LOG] Terminating explorer.exe...
echo [%date% %time%] [5] Restarting explorer.exe >> "%LOGFILE%"
taskkill /f /im explorer.exe >> "%LOGFILE%" 2>&1
timeout /t 2 >nul
echo [LOG] Starting explorer.exe...
start explorer.exe
echo [SUCCESS] Windows Explorer restarted.
echo [%date% %time%] [5] explorer.exe restarted successfully >> "%LOGFILE%"
echo.
pause
goto MENU

:CHECK_JUNK
cls
echo.
echo [LOG] Scanning temporary directories...
echo [%date% %time%] [6] Scanning temp directories >> "%LOGFILE%"
set "count=0"
for /f %%A in ('dir /b /a-d "%TEMP%" 2^>nul ^| find /c /v ""') do set "count=%%A"
echo [INFO] User Temp (%TEMP%): %count% files found.
echo [%date% %time%] [6] User Temp files count: %count% >> "%LOGFILE%"

set "wincount=0"
for /f %%A in ('dir /b /a-d "C:\Windows\Temp" 2^>nul ^| find /c /v ""') do set "wincount=%%A"
echo [INFO] Windows Temp (C:\Windows\Temp): %wincount% files found.
echo [%date% %time%] [6] Windows Temp files count: %wincount% >> "%LOGFILE%"
echo.
set /p "clean=Do you want to delete user temp files now? (Y/N): "
if /i "%clean%"=="Y" (
    echo [LOG] Cleaning %TEMP%...
    echo [%date% %time%] [6] Cleaning %TEMP% initiated >> "%LOGFILE%"
    del /q /f /s "%TEMP%\*" >> "%LOGFILE%" 2>&1
    echo [SUCCESS] Cleanup completed.
)
echo.
pause
goto MENU

:TEST_BLOCKS
cls
echo.
echo [LOG] Checking registry for common malware restrictions...
echo [%date% %time%] [7] Checking policy restrictions >> "%LOGFILE%"

reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v DisableTaskMgr >nul 2>&1
if !errorlevel! equ 0 (
    echo [ALERT] Task Manager restriction key found!
    echo [%date% %time%] [7] ALERT: DisableTaskMgr key exists >> "%LOGFILE%"
) else (
    echo [OK] Task Manager is not blocked by user policy.
    echo [%date% %time%] [7] Task Manager OK >> "%LOGFILE%"
)

reg query "HKCU\Software\Policies\Microsoft\Windows\System" /v DisableCMD >nul 2>&1
if !errorlevel! equ 0 (
    echo [ALERT] Command Prompt (CMD) restriction key found!
    echo [%date% %time%] [7] ALERT: DisableCMD key exists >> "%LOGFILE%"
) else (
    echo [OK] CMD is not blocked by user policy.
    echo [%date% %time%] [7] CMD OK >> "%LOGFILE%"
)

reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v DisableRegistryTools >nul 2>&1
if !errorlevel! equ 0 (
    echo [ALERT] Registry Editor (Regedit) restriction key found!
    echo [%date% %time%] [7] ALERT: DisableRegistryTools key exists >> "%LOGFILE%"
) else (
    echo [OK] Regedit is not blocked by user policy.
    echo [%date% %time%] [7] Regedit OK >> "%LOGFILE%"
)
echo.
pause
goto MENU

:EXIT_APP
echo [%date% %time%] Session ended by user >> "%LOGFILE%"
exit /b