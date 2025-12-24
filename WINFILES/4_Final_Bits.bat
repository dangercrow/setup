@echo off
REM Final configuration steps for Windows deployment
setlocal EnableExtensions
net session >nul 2>&1
if errorlevel 1 (
  echo Administrator privileges are required for final configuration.
  exit /b 1
)
title Windows Activation
call :run_command powershell -command "& ([ScriptBlock]::Create((irm https://get.activated.win))) /hwid"
echo:

title Name PC
cls & set /p NUNAME=What name do you want this PC to be called? :
call :run_command reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\ComputerName\ActiveComputerName" /v "ComputerName" /t REG_SZ /d %NUNAME% /f >nul
call :run_command reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\ComputerName\ComputerName" /v "ComputerName" /t REG_SZ /d %NUNAME% /f >nul
call :run_command reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "Hostname" /t REG_SZ /d %NUNAME% /f >nul
call :run_command reg.exe add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "NV Hostname" /t REG_SZ /d %NUNAME% /f >nul
echo:

title Power Planning
:power_choice
cls & set /P c=Is this machine a (D)esktop, (L)aptop or (V)irtual Machine? [D/L/V]?
if /I "%c%" EQU "V" goto :vm
if /I "%c%" EQU "D" goto :desk
if /I "%c%" EQU "L" goto :laptop
goto :power_choice
:vm
echo Setting up for a VM & powercfg -setactive scheme_min
call :run_command reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\FlyoutMenuSettings" /v "ShowSleepOption" /t REG_SZ /d "0" /f >nul
goto done
:desk
echo Setting up for a Desktop & powercfg -setactive scheme_balanced
goto done
:laptop
echo Setting up for a Laptop & powercfg -setactive scheme_max
REM  Here perhaps add HP Laptop Hotkeys util ?
:done
echo:

title Gaming Installs
:game_choice
set /P c=Is this machine for Gaming? [Y/N]?
if /I "%c%" EQU "Y" goto :yes
if /I "%c%" EQU "N" goto :no
goto :game_choice
:yes
echo Installing clients - please wait
call :run_command winget install -e -h --id Valve.Steam HeroicGamesLauncher.HeroicGamesLauncher GOG.Galaxy Ubisoft.Connect ElectronicArts.EADesktop
:no
echo:

title Just in case
call :run_command powershell -command "Get-ScheduledTask 'MicrosoftEdge*' | Unregister-ScheduledTask -Confirm:$false" >nul 2>&1

powercfg -h off

cls & echo All Done! REBOOT TIME!
echo:
pause

if defined ERRORLEVEL_SUMMARY exit /b 1
exit /b 0

:run_command
%*
if errorlevel 1 (
  echo Command failed: %*
  set "ERRORLEVEL_SUMMARY=1"
)
exit /b %errorlevel%