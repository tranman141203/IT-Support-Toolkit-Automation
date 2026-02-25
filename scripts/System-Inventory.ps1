# Script lấy thông tin cấu hình máy nhanh
$computerName = hostname
$os = Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version
$cpu = Get-CimInstance Win32_Processor | Select-Object Name
$ram = [Math]::Round((Get-CimInstance Win32_PhysicalMemory | Measure-Object Capacity -Sum).Sum / 1GB)
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'" | Select-Object @{n='FreeGB';e={[Math]::Round($_.FreeSpace / 1GB, 2)}}

$report = "
REPORT CHO MÁY: $computerName
---------------------------
Hệ điều hành: $($os.Caption)
CPU: $($cpu.Name)
RAM: $ram GB
Dung lượng trống ổ C: $($disk.FreeGB) GB
---------------------------"

$report | Out-File -FilePath "..\System_Report.txt"
Write-Host $report -ForegroundColor Green