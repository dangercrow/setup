:main
@echo off
REM Windows 10/11 LTSC customizer tweaks
REM Requires administrative privileges and an active internet connection.
setlocal EnableExtensions
net session >nul 2>&1
if errorlevel 1 (
  echo Administrator privileges are required to run these tweaks.
  exit /b 1
)
title Tweaks

REM Verify connectivity before running anything destructive.
:check
ping www.google.com -n 1 -w 1000>nul && cls
if errorlevel 1 (
  echo This script needs you to connect to internet
  wait 5
  goto check
) else (
  echo Starting
)

echo Hide Recommended Section and Recently Added Apps
call :run_command reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" ^
  /v "HideRecommendedSection" /t REG_DWORD /d "1" /f
call :run_command reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" ^
  /v "HideRecentlyAddedApps" /t REG_DWORD /d "1" /f
echo:

echo Switch to Dark mode system-wide
call :run_command powershell -command ^
  "Set-ItemProperty -Path HKCU:\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize -Name SystemUsesLightTheme -Value 0 -Type Dword -Force;"
call :run_command powershell -command ^
  "Set-ItemProperty -Path HKCU:\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize -Name AppsUseLightTheme -Value 0 -Type Dword -Force;"
call :run_command taskkill /im explorer.exe /f
call :run_command start explorer.exe
call :run_command rd /s /q "%SystemDrive%\Perflogs"

echo Set Sharing for unRAID
call :run_command netsh advfirewall firewall set rule group="Network Discovery" new enable=Yes
call :run_command powershell -command "Set-NetFirewallRule -Group '*-32752*' -Enabled 'True'"
call :run_command netsh advfirewall firewall set rule group="File and Printer Sharing" new enable=Yes
call :run_command reg.exe add HKLM\Software\Policies\Microsoft\Windows\LanmanWorkstation ^
  /v AllowInsecureGuestAuth /t REG_DWORD /d "1" /f
call :run_command reg.exe add HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters ^
  /v EnableSecuritySignature /t REG_DWORD /d "0" /f
call :run_command sc.exe config "LanmanWorkstation" start=automatic  REM Needed for Samba Share

echo Remove Gallery from Explorer
call :run_command reg.exe add HKEY_CURRENT_USER\Software\Classes\CLSID\{e88865ea-0e1c-4e20-9aa6-edcd0212c87c} ^
  /f /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d 0x00000000

echo Remove Home from Explorer and Pin to QuickAccess
call :run_command reg.exe delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Desktop\NameSpace\{f874310e-b6b7-47dc-bc84-b9e6b38f5903}" /f
call :run_command reg.exe delete "HKCR\AllFilesystemObjects\shell\pintohome" /f
call :run_command reg.exe delete "HKCR\Drive\shell\pintohome" /f
call :run_command reg.exe delete "HKCR\Folder\shell\pintohome" /f
call :run_command reg.exe delete "HKCR\Network\shell\pintohome" /f

echo Stop Explorer from showing external drives twice
call :run_command reg.exe delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Desktop\NameSpace\DelegateFolders\{F5FB2C77-0E2F-4A16-A381-3E560C68BC83}" /f
call :run_command reg.exe delete "HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Explorer\Desktop\NameSpace\DelegateFolders\{F5FB2C77-0E2F-4A16-A381-3E560C68BC83}" /f

echo Make sure Defender icon IS in tray
call :run_command reg.exe delete "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender Security Center\Systray" /v "HideSystray" /f

echo Remove Realtek Control Panel (will error if not present)
call :run_command reg.exe delete HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion\Run /v "RTHDVCPL" /f

echo Disable Taskbar Transparency (needed for NV 7 Series)
call :run_command reg.exe add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "EnableTransparency" /t REG_DWORD /d "0" /f

echo Enable Quick Machine Recovery
call :run_command reagentc.exe /enable

echo Set PageFile size
call :run_command wmic computersystem where name="NEW_INSTALL" set AutomaticManagedPagefile=false
call :run_command wmic pagefileset where name="C:\\pagefile.sys" set InitialSize=512,MaximumSize=2048

echo Disable System Restore
call :run_command reg.exe add "HKLM\Software\Policies\Microsoft\Windows NT\SystemRestore" /v "DisableSR" /t REG_DWORD /d "1" /f
call :run_command schtasks /Change /TN "Microsoft\Windows\SystemRestore\SR" /Disable
call :run_command vssadmin Resize ShadowStorage /For=C: /On=C: /Maxsize=320MB

if defined ERRORLEVEL_SUMMARY exit /b 1
exit /b 0

:run_command
%*
if errorlevel 1 (
  echo Command failed: %*
  set "ERRORLEVEL_SUMMARY=1"
)
exit /b %errorlevel%