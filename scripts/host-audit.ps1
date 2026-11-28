# DeskDroid M0 Windows host audit
# Read-only diagnostics. Does not install software or change Windows settings.

$ErrorActionPreference = "Continue"

Write-Host "`n=== WINDOWS ===" -ForegroundColor Cyan
Get-CimInstance Win32_OperatingSystem |
  Select-Object Caption, Version, BuildNumber, OSArchitecture |
  Format-List

Write-Host "`n=== CPU / VIRTUALIZATION ===" -ForegroundColor Cyan
Get-CimInstance Win32_Processor |
  Select-Object Name, NumberOfCores, NumberOfLogicalProcessors,
    VirtualizationFirmwareEnabled, SecondLevelAddressTranslationExtensions |
  Format-List

Write-Host "`n=== MEMORY ===" -ForegroundColor Cyan
$computer = Get-CimInstance Win32_ComputerSystem
[pscustomobject]@{
  TotalRAM_GB = [math]::Round($computer.TotalPhysicalMemory / 1GB, 2)
} | Format-List

Write-Host "`n=== GPU ===" -ForegroundColor Cyan
Get-CimInstance Win32_VideoController |
  Select-Object Name, DriverVersion, AdapterRAM |
  Format-Table -AutoSize

Write-Host "`n=== STORAGE ===" -ForegroundColor Cyan
Get-Volume |
  Where-Object DriveLetter |
  Select-Object DriveLetter, FileSystem, FileSystemLabel,
    @{Name="Size_GB";Expression={[math]::Round($_.Size / 1GB, 2)}},
    @{Name="Free_GB";Expression={[math]::Round($_.SizeRemaining / 1GB, 2)}} |
  Format-Table -AutoSize

Write-Host "`n=== WINDOWS FEATURES ===" -ForegroundColor Cyan
Get-WindowsOptionalFeature -Online |
  Where-Object FeatureName -Match 'HypervisorPlatform|VirtualMachinePlatform|Microsoft-Hyper-V' |
  Select-Object FeatureName, State |
  Format-Table -AutoSize

Write-Host "`n=== SYSTEMINFO VIRTUALIZATION SUMMARY ===" -ForegroundColor Cyan
systeminfo.exe | Select-String -Pattern 'Hyper-V Requirements|Virtualization Enabled|Second Level Address|Data Execution Prevention|A hypervisor has been detected'

Write-Host "`nAudit complete. Save this output with the M0 hardware record." -ForegroundColor Green
