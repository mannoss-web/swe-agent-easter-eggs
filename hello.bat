@echo off
setlocal EnableExtensions
rem Harmless post-clone greeting. Prints text only and changes nothing.

set "ROOT=%~dp0"
set "EGG=%ROOT%scripts\hello"
set "MODE=%~1"
if "%MODE%"=="" set "MODE=random"
if not "%~2"=="" goto :usage

if /I "%MODE%"=="--help" goto :usage
if /I "%MODE%"=="-h" goto :usage
if /I "%MODE%"=="--boot" goto :boot_only
if /I "%MODE%"=="--bsod" goto :do_bsod
if /I "%MODE%"=="--fact" goto :do_fact
if /I "%MODE%"=="--list" goto :do_list
if /I "%MODE%"=="random" goto :do_random
goto :usage

:boot_only
call :show_boot
goto :footer

:do_bsod
call :show_boot
echo.
type "%EGG%\windows_bsod.txt"
goto :footer

:do_fact
call :show_boot
call :show_random_fact
if errorlevel 1 exit /b 1
goto :footer

:do_list
call :show_boot
for /f "delims=" %%F in ('dir /b /on "%EGG%\facts\*.txt" 2^>nul') do call :show_fact "%EGG%\facts\%%F"
goto :footer

:do_random
call :show_boot
set /a "PICK=%RANDOM% %% 2"
if "%PICK%"=="0" goto :random_bsod
call :show_random_fact
if errorlevel 1 exit /b 1
goto :footer

:random_bsod
echo.
type "%EGG%\windows_bsod.txt"
goto :footer

:show_boot
type "%EGG%\windows_boot.txt"
exit /b 0

:show_random_fact
set "COUNT=0"
for /f "delims=" %%F in ('dir /b /on "%EGG%\facts\*.txt" 2^>nul') do call :count_one
if "%COUNT%"=="0" goto :no_facts
set /a "INDEX=(%RANDOM% %% COUNT)+1"
set "SEEN=0"
for /f "delims=" %%F in ('dir /b /on "%EGG%\facts\*.txt" 2^>nul') do call :maybe_fact "%EGG%\facts\%%F"
exit /b 0

:count_one
set /a COUNT+=1
exit /b 0

:maybe_fact
set /a SEEN+=1
if not "%SEEN%"=="%INDEX%" exit /b 0
call :show_fact "%~1"
exit /b 0

:show_fact
echo.
set "FACTLINE=0"
for /f "usebackq delims=" %%L in ("%~1") do call :emit_line "%%L"
exit /b 0

:emit_line
set /a FACTLINE+=1
if not "%FACTLINE%"=="1" goto :emit_not_title
echo Windows Easter egg: %~1
exit /b 0
:emit_not_title
if not "%FACTLINE%"=="2" goto :emit_trigger
echo Where: %~1
exit /b 0
:emit_trigger
echo %~1
exit /b 0

:no_facts
echo No Windows Easter egg facts were found. 1>&2
exit /b 1

:footer
echo.
echo Nothing was changed. This script only prints text.
exit /b 0

:usage
echo Usage: hello.bat [--boot ^| --bsod ^| --fact ^| --list] 1>&2
echo Prints a Windows-flavoured greeting. Changes nothing on your computer. 1>&2
exit /b 2
