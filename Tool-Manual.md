\# 📘 Hướng dẫn vận hành bộ công cụ IT Support Toolkit



Tài liệu này cung cấp quy trình vận hành chuẩn (SOP) cho kỹ thuật viên IT khi sử dụng bộ công cụ tự động hóa để xử lý ticket và bảo trì hệ thống máy trạm.



---



\## 1. Chuẩn bị hệ thống (Prerequisites)

Để đảm bảo script chạy ổn định, kỹ thuật viên cần kiểm tra:

\* \*\*Hệ điều hành:\*\* Windows 10/11 hoặc Windows Server 2016 trở lên.

\* \*\*Quyền hạn:\*\* Bắt buộc chạy bằng quyền \*\*Administrator\*\*.

\* \*\*Môi trường:\*\* PowerShell 5.1 trở lên.

\* \*\*Mở khóa Script:\*\* Nếu máy mới setup, chạy lệnh sau để cấp quyền thực thi:

&nbsp; ```powershell

&nbsp; Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force

