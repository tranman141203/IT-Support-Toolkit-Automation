# IT Support Quick Fix Tool
# Mục tiêu: Sửa lỗi nhanh các vấn đề thường gặp của người dùng cuối.

Write-Host "--- IT SUPPORT AUTOMATION TOOL ---" -ForegroundColor Yellow

# 1. Reset Network (Lỗi không vào được mạng)
Write-Host "[1] Resetting Network Adapter..." -ForegroundColor Cyan
ipconfig /release
ipconfig /renew
ipconfig /flushdns
netsh winsock reset

# 2. Clear Temporary Files (Lỗi máy chậm/hết ổ cứng)
Write-Host "[2] Cleaning Temporary Files..." -ForegroundColor Cyan
Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue

# 3. Restart Print Spooler (Lỗi không in được)
Write-Host "[3] Restarting Print Spooler..." -ForegroundColor Cyan
Restart-Service -Name Spooler -Force

# 4. Check System Integrity (Sửa lỗi Windows corrupt)
Write-Host "[4] Running System File Checker (SFC)..." -ForegroundColor Cyan
sfc /scannow

Write-Host "--- TẤT CẢ TÁC VỤ HOÀN TẤT ---" -ForegroundColor Green