@echo off
REM Service cleanup and post-install maintenance
setlocal EnableExtensions
net session >nul 2>&1
if errorlevel 1 (
  echo Administrator privileges are required to run the cleanup tasks.
  exit /b 1
)
cls
title More File Cleaning
:: Run applications (needs manual intervention)
"C:\Users\Administrator\AppData\Roaming\BleachBit\bleachbit_console.exe" -c --preset >nul 2>&1
"C:\Program Files\CCleaner\CCleaner64.exe" /REGISTRY             :: Opens CCleaner on Registry Screen
"C:\Program Files (x86)\Wise\Wise Disk Cleaner\WiseDiskCleaner.exe"
call :run_command del /f /q c:\inetpub >nul 2>&1
call :run_command reg.exe import c:\Restore_Photo_Viewer.reg.exe >nul 2>&1
call :run_command del /f /q c:\Restore_Photo_Viewer.reg.exe >nul 2>&1
call :run_command reg.exe import c:\BlockKeylogger.reg.exe >nul 2>&1
call :run_command del /f /q c:\BlockKeylogger.reg.exe >nul 2>&1
echo:

title Windows Updates
echo Installing Windows updates
call :run_command WUSA /QUIET /NORESTART c:\windows10.0-kb5066135-x64.MSU
call :run_command WUSA /QUIET /NORESTART c:\windows10.0-kb5071546-x64.MSU
c:\updateplatform.amd64.exe
call :run_command del c:\updateplatform.amd64.exe
call :run_command del /f /q c:\*.MSU >nul 2>&1

title Silence Any Telemetry
call :run_command move c:\ooshutup10.cfg "C:\Users\Administrator\AppData\Local\OO Software\OO ShutUp10\ooshutup10.cfg" -y  >nul 2>&1
shutup10 ooshutup10.cfg /quiet /force
echo:

title Services Tweaks
echo Service tweaks running
:: Services lifted from CTT
call :run_command sc.exe config "Audiosrv" start=automatic >nul 2>&1
call :run_command sc.exe config "BFE" start=automatic >nul 2>&1
call :run_command sc.exe config "BrokerInfrastructure" start=automatic >nul 2>&1
call :run_command sc.exe config "BthHFSrv" start=automatic >nul 2>&1
call :run_command sc.exe config "CDPUserSvc_*" start=automatic >nul 2>&1
call :run_command sc.exe config "CoreMessagingRegistrar" start=automatic >nul 2>&1
call :run_command sc.exe config "CryptSvc" start=automatic >nul 2>&1
call :run_command sc.exe config "DcomLaunch" start=automatic >nul 2>&1
call :run_command sc.exe config "Dhcp" start=automatic >nul 2>&1
call :run_command sc.exe config "DispBrokerDesktopSvc" start=automatic >nul 2>&1
call :run_command sc.exe config "Dnscache" start=automatic >nul 2>&1
call :run_command sc.exe config "DPS" start=automatic >nul 2>&1
call :run_command sc.exe config "DusmSvc" start=automatic >nul 2>&1
call :run_command sc.exe config "EventLog" start=automatic >nul 2>&1
call :run_command sc.exe config "EventSystem" start=automatic >nul 2>&1
call :run_command sc.exe config "FontCache" start=automatic >nul 2>&1
call :run_command sc.exe config "gpsvc" start=automatic >nul 2>&1
call :run_command sc.exe config "iphlpsvc" start=automatic >nul 2>&1
call :run_command sc.exe config "LanmanServer" start=automatic >nul 2>&1
call :run_command sc.exe config "LSM" start=automatic >nul 2>&1
call :run_command sc.exe config "MpsSvc" start=automatic >nul 2>&1
call :run_command sc.exe config "mpssvc" start=automatic >nul 2>&1
call :run_command sc.exe config "nsi" start=automatic >nul 2>&1
call :run_command sc.exe config "OneSyncSvc_*" start=automatic >nul 2>&1
call :run_command sc.exe config "Power" start=automatic >nul 2>&1
call :run_command sc.exe config "ProfSvc" start=automatic >nul 2>&1
call :run_command sc.exe config "RpcEptMapper" start=automatic >nul 2>&1
call :run_command sc.exe config "RpcSs" start=automatic >nul 2>&1
call :run_command sc.exe config "SamSs" start=automatic >nul 2>&1
call :run_command sc.exe config "Schedule" start=automatic >nul 2>&1
call :run_command sc.exe config "SENS" start=automatic >nul 2>&1
call :run_command sc.exe config "SgrmBroker" start=automatic >nul 2>&1
call :run_command sc.exe config "ShellHWDetection" start=automatic >nul 2>&1
call :run_command sc.exe config "Spooler" start=automatic >nul 2>&1
call :run_command sc.exe config "SysMain" start=automatic >nul 2>&1
call :run_command sc.exe config "SystemEventsBroker" start=automatic >nul 2>&1
call :run_command sc.exe config "Themes" start=automatic >nul 2>&1
call :run_command sc.exe config "tiledatamodelsvc" start=automatic >nul 2>&1
call :run_command sc.exe config "TrkWks" start=automatic >nul 2>&1
call :run_command sc.exe config "UserManager" start=automatic >nul 2>&1
call :run_command sc.exe config "VGAuthService" start=automatic >nul 2>&1
call :run_command sc.exe config "VMTools" start=automatic >nul 2>&1
call :run_command sc.exe config "Wcmsvc" start=automatic >nul 2>&1
call :run_command sc.exe config "webthreatdefUsersvc_*" start=automatic >nul 2>&1
call :run_command sc.exe config "WinDefend" start=automatic >nul 2>&1
call :run_command sc.exe config "Winmgmt" start=automatic >nul 2>&1
call :run_command sc.exe config "WpnUserService_*" start=automatic >nul 2>&1
call :run_command sc.exe config "DoSvc" start=delayed-auto >nul 2>&1
call :run_command sc.exe config "MapsBroker" start=delayed-auto >nul 2>&1
call :run_command sc.exe config "sppsvc" start=delayed-auto >nul 2>&1
call :run_command sc.exe config "wscsvc" start=delayed-auto >nul 2>&1
call :run_command sc.exe config "WSearch" start=delayed-auto >nul 2>&1
call :run_command sc.exe config "ALG" start=demand >nul 2>&1
call :run_command sc.exe config "AppIDSvc" start=demand >nul 2>&1
call :run_command sc.exe config "Appinfo" start=demand >nul 2>&1
call :run_command sc.exe config "AppMgmt" start=demand >nul 2>&1
call :run_command sc.exe config "AppReadiness" start=demand >nul 2>&1
call :run_command sc.exe config "AppXSvc" start=demand >nul 2>&1
call :run_command sc.exe config "autotimesvc" start=demand >nul 2>&1
call :run_command sc.exe config "AxInstSV" start=demand >nul 2>&1
call :run_command sc.exe config "BcastDVRUserService_*" start=demand >nul 2>&1
call :run_command sc.exe config "BDESVC" start=demand >nul 2>&1
call :run_command sc.exe config "BluetoothUserService_*" start=demand >nul 2>&1
call :run_command sc.exe config "Browser" start=demand >nul 2>&1
call :run_command sc.exe config "BTAGService" start=demand >nul 2>&1
call :run_command sc.exe config "bthserv" start=demand >nul 2>&1
call :run_command sc.exe config "camsvc" start=demand >nul 2>&1
call :run_command sc.exe config "CaptureService_*" start=demand >nul 2>&1
call :run_command sc.exe config "CDPSvc" start=demand >nul 2>&1
call :run_command sc.exe config "CertPropSvc" start=demand >nul 2>&1
call :run_command sc.exe config "ClipSVC" start=demand >nul 2>&1
call :run_command sc.exe config "cloudidsvc" start=demand >nul 2>&1
call :run_command sc.exe config "COMSysApp" start=demand >nul 2>&1
call :run_command sc.exe config "ConsentUxUserSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "CredentialEnrollmentManagerUserSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "CscService" start=demand >nul 2>&1
call :run_command sc.exe config "DcpSvc" start=demand >nul 2>&1
call :run_command sc.exe config "dcsvc" start=demand >nul 2>&1
call :run_command sc.exe config "defragsvc" start=demand >nul 2>&1
call :run_command sc.exe config "DeviceAssociationBrokerSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "DeviceInstall" start=demand >nul 2>&1
call :run_command sc.exe config "DevicePickerUserSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "DevicesFlowUserSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "DevQueryBroker" start=demand >nul 2>&1
call :run_command sc.exe config "diagnosticshub.standardcollector.service" start=demand >nul 2>&1
call :run_command sc.exe config "diagsvc" start=demand >nul 2>&1
call :run_command sc.exe config "DisplayEnhancementService" start=demand >nul 2>&1
call :run_command sc.exe config "DmEnrollmentSvc" start=demand >nul 2>&1
call :run_command sc.exe config "dmwappushservice" start=demand >nul 2>&1
call :run_command sc.exe config "dot3svc" start=demand >nul 2>&1
call :run_command sc.exe config "DsmSvc" start=demand >nul 2>&1
call :run_command sc.exe config "DsSvc" start=demand >nul 2>&1
call :run_command sc.exe config "EapHost" start=demand >nul 2>&1
call :run_command sc.exe config "edgeupdate" start=disabled >nul 2>&1
call :run_command sc.exe config "edgeupdatem" start=disabled >nul 2>&1
call :run_command sc.exe config "EFS" start=demand >nul 2>&1
call :run_command sc.exe config "embeddedmode" start=demand >nul 2>&1
call :run_command sc.exe config "EntAppSvc" start=demand >nul 2>&1
call :run_command sc.exe config "Fax" start=demand >nul 2>&1
call :run_command sc.exe config "fdPHost" start=demand >nul 2>&1
call :run_command sc.exe config "FDResPub" start=demand >nul 2>&1
call :run_command sc.exe config "fhsvc" start=demand >nul 2>&1
call :run_command sc.exe config "FrameServer" start=demand >nul 2>&1
call :run_command sc.exe config "FrameServerMonitor" start=demand >nul 2>&1
call :run_command sc.exe config "GraphicsPerfSvc" start=demand >nul 2>&1
call :run_command sc.exe config "hidserv" start=demand >nul 2>&1
call :run_command sc.exe config "HomeGroupListener" start=demand >nul 2>&1
call :run_command sc.exe config "HomeGroupProvider" start=demand >nul 2>&1
call :run_command sc.exe config "HvHost" start=demand >nul 2>&1
call :run_command sc.exe config "icssvc" start=demand >nul 2>&1
call :run_command sc.exe config "IEEtwCollectorService" start=demand >nul 2>&1
call :run_command sc.exe config "InstallService" start=demand >nul 2>&1
call :run_command sc.exe config "InventorySvc" start=demand >nul 2>&1
call :run_command sc.exe config "IpxlatCfgSvc" start=demand >nul 2>&1
call :run_command sc.exe config "KtmRm" start=demand >nul 2>&1
call :run_command sc.exe config "lfsvc" start=demand >nul 2>&1
call :run_command sc.exe config "LicenseManager" start=demand >nul 2>&1
call :run_command sc.exe config "lltdsvc" start=demand >nul 2>&1
call :run_command sc.exe config "lmhosts" start=demand >nul 2>&1
call :run_command sc.exe config "LxpSvc" start=demand >nul 2>&1
call :run_command sc.exe config "McpManagementService" start=demand >nul 2>&1
call :run_command sc.exe config "MessagingService_*" start=demand >nul 2>&1
call :run_command sc.exe config "MicrosoftEdgeElevationService" start=demand >nul 2>&1
call :run_command sc.exe config "MixedRealityOpenXRSvc" start=demand >nul 2>&1
call :run_command sc.exe config "MSDTC" start=demand >nul 2>&1
call :run_command sc.exe config "MSiSCSI" start=demand >nul 2>&1
call :run_command sc.exe config "msiserver" start=demand >nul 2>&1
call :run_command sc.exe config "MsKeyboardFilter" start=demand >nul 2>&1
call :run_command sc.exe config "NaturalAuthentication" start=demand >nul 2>&1
call :run_command sc.exe config "NcaSvc" start=demand >nul 2>&1
call :run_command sc.exe config "NcbService" start=demand >nul 2>&1
call :run_command sc.exe config "NcdAutoSetup" start=demand >nul 2>&1
call :run_command sc.exe config "Netman" start=demand >nul 2>&1
call :run_command sc.exe config "netprofm" start=demand >nul 2>&1
call :run_command sc.exe config "NetSetupSvc" start=demand >nul 2>&1
call :run_command sc.exe config "NgcCtnrSvc" start=demand >nul 2>&1
call :run_command sc.exe config "NgcSvc" start=demand >nul 2>&1
call :run_command sc.exe config "NPSMSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "p2pimsvc" start=demand >nul 2>&1
call :run_command sc.exe config "p2psvc" start=demand >nul 2>&1
call :run_command sc.exe config "P9RdrService_*" start=demand >nul 2>&1
call :run_command sc.exe config "PeerDistSvc" start=demand >nul 2>&1
call :run_command sc.exe config "PenService_*" start=demand >nul 2>&1
call :run_command sc.exe config "perceptionsimulation" start=demand >nul 2>&1
call :run_command sc.exe config "PerfHost" start=demand >nul 2>&1
call :run_command sc.exe config "PhoneSvc" start=demand >nul 2>&1
call :run_command sc.exe config "PimIndexMaintenanceSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "pla" start=demand >nul 2>&1
call :run_command sc.exe config "PlugPlay" start=demand >nul 2>&1
call :run_command sc.exe config "PNRPAutoReg" start=demand >nul 2>&1
call :run_command sc.exe config "PNRPsvc" start=demand >nul 2>&1
call :run_command sc.exe config "PolicyAgent" start=demand >nul 2>&1
call :run_command sc.exe config "PrintNotify" start=demand >nul 2>&1
call :run_command sc.exe config "PrintWorkflowUserSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "PushToInstall" start=demand >nul 2>&1
call :run_command sc.exe config "QWAVE" start=demand >nul 2>&1
call :run_command sc.exe config "RasAuto" start=demand >nul 2>&1
call :run_command sc.exe config "RetailDemo" start=demand >nul 2>&1
call :run_command sc.exe config "RmSvc" start=demand >nul 2>&1
call :run_command sc.exe config "RpcLocator" start=demand >nul 2>&1
call :run_command sc.exe config "SCardSvr" start=demand >nul 2>&1
call :run_command sc.exe config "ScDeviceEnum" start=demand >nul 2>&1
call :run_command sc.exe config "SCPolicySvc" start=demand >nul 2>&1
call :run_command sc.exe config "SDRSVC" start=demand >nul 2>&1
call :run_command sc.exe config "seclogon" start=demand >nul 2>&1
call :run_command sc.exe config "SecurityHealthService" start=demand >nul 2>&1
call :run_command sc.exe config "SEMgrSvc" start=demand >nul 2>&1
call :run_command sc.exe config "Sense" start=demand >nul 2>&1
call :run_command sc.exe config "SensorDataService" start=demand >nul 2>&1
call :run_command sc.exe config "SensorService" start=demand >nul 2>&1
call :run_command sc.exe config "SensrSvc" start=demand >nul 2>&1
call :run_command sc.exe config "SessionEnv" start=demand >nul 2>&1
call :run_command sc.exe config "SharedAccess" start=demand >nul 2>&1
call :run_command sc.exe config "SharedRealitySvc" start=demand >nul 2>&1
call :run_command sc.exe config "smphost" start=demand >nul 2>&1
call :run_command sc.exe config "SmsRouter" start=demand >nul 2>&1
call :run_command sc.exe config "SNMPTRAP" start=demand >nul 2>&1
call :run_command sc.exe config "SNMPTrap" start=demand >nul 2>&1
call :run_command sc.exe config "spectrum" start=demand >nul 2>&1
call :run_command sc.exe config "SSDPSRV" start=demand >nul 2>&1
call :run_command sc.exe config "StiSvc" start=demand >nul 2>&1
call :run_command sc.exe config "StorSvc" start=demand >nul 2>&1
call :run_command sc.exe config "svsvc" start=demand >nul 2>&1
call :run_command sc.exe config "swprv" start=demand >nul 2>&1
call :run_command sc.exe config "TabletInputService" start=demand >nul 2>&1
call :run_command sc.exe config "TapiSrv" start=demand >nul 2>&1
call :run_command sc.exe config "TextInputManagementService" start=demand >nul 2>&1
call :run_command sc.exe config "TieringEngineService" start=demand >nul 2>&1
call :run_command sc.exe config "TimeBroker" start=demand >nul 2>&1
call :run_command sc.exe config "TimeBrokerSvc" start=demand >nul 2>&1
call :run_command sc.exe config "TokenBroker" start=demand >nul 2>&1
call :run_command sc.exe config "TroubleshootingSvc" start=demand >nul 2>&1
call :run_command sc.exe config "TrustedInstaller" start=demand >nul 2>&1
call :run_command sc.exe config "UdkUserSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "UI0Detect" start=demand >nul 2>&1
call :run_command sc.exe config "UmRdpService" start=demand >nul 2>&1
call :run_command sc.exe config "UnistoreSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "upnphost" start=demand >nul 2>&1
call :run_command sc.exe config "UserDataSvc_*" start=demand >nul 2>&1
call :run_command sc.exe config "UsoSvc" start=demand >nul 2>&1
call :run_command sc.exe config "VacSvc" start=demand >nul 2>&1
call :run_command sc.exe config "vds" start=demand >nul 2>&1
call :run_command sc.exe config "vm3dservice" start=demand >nul 2>&1
call :run_command sc.exe config "vmicguestinterface" start=demand >nul 2>&1
call :run_command sc.exe config "vmicheartbeat" start=demand >nul 2>&1
call :run_command sc.exe config "vmickvpexchange" start=demand >nul 2>&1
call :run_command sc.exe config "vmicrdv" start=demand >nul 2>&1
call :run_command sc.exe config "vmicshutdown" start=demand >nul 2>&1
call :run_command sc.exe config "vmictimesync" start=demand >nul 2>&1
call :run_command sc.exe config "vmicvmsession" start=demand >nul 2>&1
call :run_command sc.exe config "vmicvss" start=demand >nul 2>&1
call :run_command sc.exe config "vmvss" start=demand >nul 2>&1
call :run_command sc.exe config "VSS" start=demand >nul 2>&1
call :run_command sc.exe config "W32Time" start=demand >nul 2>&1
call :run_command sc.exe config "WaaSMedicSvc" start=demand >nul 2>&1
call :run_command sc.exe config "WalletService" start=demand >nul 2>&1
call :run_command sc.exe config "WarpJITSvc" start=demand >nul 2>&1
call :run_command sc.exe config "wbengine" start=demand >nul 2>&1
call :run_command sc.exe config "WbioSrvc" start=demand >nul 2>&1
call :run_command sc.exe config "wcncsvc" start=demand >nul 2>&1
call :run_command sc.exe config "WcsPlugInService" start=demand >nul 2>&1
call :run_command sc.exe config "WdiServiceHost" start=demand >nul 2>&1
call :run_command sc.exe config "WdiSystemHost" start=demand >nul 2>&1
call :run_command sc.exe config "WdNisSvc" start=demand >nul 2>&1
call :run_command sc.exe config "WebClient" start=demand >nul 2>&1
call :run_command sc.exe config "webthreatdefsvc" start=demand >nul 2>&1
call :run_command sc.exe config "Wecsvc" start=demand >nul 2>&1
call :run_command sc.exe config "WEPHOSTSVC" start=demand >nul 2>&1
call :run_command sc.exe config "wercplsupport" start=demand >nul 2>&1
call :run_command sc.exe config "WerSvc" start=demand >nul 2>&1
call :run_command sc.exe config "WFDSConMgrSvc" start=demand >nul 2>&1
call :run_command sc.exe config "WiaRpc" start=demand >nul 2>&1
call :run_command sc.exe config "WinHttpAutoProxySvc" start=demand >nul 2>&1
call :run_command sc.exe config "WinRM" start=demand >nul 2>&1
call :run_command sc.exe config "wisvc" start=demand >nul 2>&1
call :run_command sc.exe config "wlidsvc" start=demand >nul 2>&1
call :run_command sc.exe config "wlpasvc" start=demand >nul 2>&1
call :run_command sc.exe config "WManSvc" start=demand >nul 2>&1
call :run_command sc.exe config "wmiApSrv" start=demand >nul 2>&1
call :run_command sc.exe config "WMPNetworkSvc" start=demand >nul 2>&1
call :run_command sc.exe config "workfolderssvc" start=demand >nul 2>&1
call :run_command sc.exe config "WpcMonSvc" start=demand >nul 2>&1
call :run_command sc.exe config "WPDBusEnum" start=demand >nul 2>&1
call :run_command sc.exe config "WpnService" start=demand >nul 2>&1
call :run_command sc.exe config "WSService" start=demand >nul 2>&1
call :run_command sc.exe config "wuauserv" start=demand >nul 2>&1
call :run_command sc.exe config "wudfsvc" start=demand >nul 2>&1
call :run_command sc.exe config "XblAuthManager" start=demand >nul 2>&1
call :run_command sc.exe config "XblGameSave" start=demand >nul 2>&1
call :run_command sc.exe config "XboxGipSvc" start=demand >nul 2>&1
call :run_command sc.exe config "XboxNetApiSvc" start=demand >nul 2>&1
call :run_command sc.exe config "AJRouter" start=disabled >nul 2>&1
call :run_command sc.exe config "AppVClient" start=disabled >nul 2>&1
call :run_command sc.exe config "AssignedAccessManagerSvc" start=disabled >nul 2>&1
call :run_command sc.exe config "DiagTrack" start=disabled >nul 2>&1
call :run_command sc.exe config "DialogBlockingService" start=disabled >nul 2>&1
call :run_command sc.exe config "NetTcpPortSharing" start=disabled >nul 2>&1
call :run_command sc.exe config "RemoteAccess" start=disabled >nul 2>&1
call :run_command sc.exe config "RemoteRegistry" start=disabled >nul 2>&1
call :run_command sc.exe config "shpamsvc" start=disabled >nul 2>&1
call :run_command sc.exe config "ssh-agent" start=disabled >nul 2>&1
call :run_command sc.exe config "tzautoupdate" start=disabled >nul 2>&1
call :run_command sc.exe config "UevAgentService" start=disabled >nul 2>&1
call :run_command sc.exe config "uhssvc" start=disabled >nul 2>&1

:: Related to installed Stuff

call :run_command sc.exe config "CCleaner*" start=disabled >nul 2>&1
call :run_command sc.exe config "CxAudioSvc" start=disabled >nul 2>&1
call :run_command sc.exe config "CxUIUSvc64" start=disabled >nul 2>&1
call :run_command sc.exe config "IntelCpHDCPSvc" start=disabled >nul 2>&1
call :run_command sc.exe config "IntelCpHeciSvc" start=disabled >nul 2>&1
call :run_command sc.exe config "jhi_service" start=disabled >nul 2>&1
call :run_command sc.exe config "OneApp.IGCC.WinService" start=disabled >nul 2>&1
call :run_command sc.exe config "igfxCUIService" start=disabled >nul 2>&1
call :run_command sc.exe config "WMIRegistrationService" start=disabled >nul 2>&1
call :run_command sc.exe config "RstMwService" start=disabled >nul 2>&1
call :run_command sc.exe config "XtuService" start=disabled >nul 2>&1
call :run_command sc.exe config "SECOMN64" start=disabled >nul 2>&1
call :run_command sc.exe config "igfxCUIService2.0.0.0" start=disabled >nul 2>&1
call :run_command sc.exe config "igccservice" start=disabled >nul 2>&1
call :run_command sc.exe config "cplspcon" start=disabled >nul 2>&1
call :run_command sc.exe config "XTUOCDriverService" start=disabled >nul 2>&1
call :run_command sc.exe config "SECOMNService" start=disabled >nul 2>&1

call :run_command powershell -command "Get-ScheduledTask 'MoveActiveHours*' | Unregister-ScheduledTask -Confirm:$false" >nul 2>&1
call :run_command powershell -command "Get-AppxPackage -Name 'Microsoft.MicrosoftEdge*' | Remove-AppxPackage" >nul 2>&1
call :run_command powershell -command "Get-AppxPackage -Name 'Microsoft.Windows.DevHome*' | Remove-AppxPackage" >nul 2>&1
echo:

echo "Hide MeetNow Icon"     REM Here cos it comes after a Windows update
call :run_command reg.exe add "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f >nul 2>&1
call :run_command reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer" /v "HideSCAMeetNow" /t REG_DWORD /d "1" /f >nul 2>&1

REM Search icon remove AGAIN!!!!

echo:

if defined ERRORLEVEL_SUMMARY exit /b 1
exit /b 0

:run_command
%*
if errorlevel 1 (
  echo Command failed: %*
  set "ERRORLEVEL_SUMMARY=1"
)
exit /b %errorlevel%