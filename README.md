# seb crack by teddy

## Giới thiệu

Repository lưu trữ gói tệp nhị phân tùy chỉnh dựa trên **Safe Exam Browser 3.10.3 (x64)** (FileVersion: `3.10.3.960`) cùng script cập nhật tự động vào thư mục cài đặt mặc định trên Windows.

> **LƯU Ý BÃI BỎ TRÁCH NHIỆM & MỤC ĐÍCH HỌC TẬP (DISCLAIMER)**
>
> - Dự án này được chia sẻ **chỉ phục vụ mục đích học tập, nghiên cứu kỹ thuật phần mềm (reverse engineering, kiểm thử cơ chế bảo vệ, phân tích ứng dụng .NET/CefSharp)**.
> - Tác giả và người lưu trữ **không khuyến khích, không ủng hộ và không chịu bất kỳ trách nhiệm nào** đối với việc sử dụng công cụ này để gian lận thi cử, vi phạm nội quy kỳ thi, vi phạm điều khoản sử dụng của bất kỳ tổ chức, trường học hay nền tảng khảo thí nào.
> - Người sử dụng hoàn toàn tự chịu mọi trách nhiệm pháp lý, học thuật và kỹ thuật (bao gồm rủi ro mất dữ liệu, xung đột hệ thống hoặc bị khóa tài khoản/hủy kết quả thi) khi tải về, cài đặt hoặc thực thi bất kỳ tệp nào trong repository này.
> - Nếu bạn không đồng ý với các điều khoản trên, vui lòng không tải về hoặc sử dụng.

---

## Cấu trúc thư mục

- `Application/` — Các tệp thực thi và thư viện chính của Safe Exam Browser (`SafeExamBrowser.exe`, `SafeExamBrowser.Client.exe`, CefSharp/CEF runtime, các module UI/Monitoring/WindowsApi/Configuration/Browser).
- `Configuration/` — Công cụ cấu hình (`SEBConfigTool.exe`) và `SafeExamBrowser.Configuration.dll`.
- `Service/` — Dịch vụ nền (`SafeExamBrowser.Service.exe`) và `SafeExamBrowser.Lockdown.dll`.
- `Reset/` — Tiện ích khôi phục thiết lập (`SafeExamBrowser.ResetUtility.exe`).
- `CapNhat_Vao_ProgramFiles_Admin.bat` — Script tự động xin quyền Administrator và ghi đè 11 tệp đã chỉnh sửa vào `C:\Program Files\SafeExamBrowser\`.

---

## Hướng dẫn sử dụng

### Yêu cầu trước khi thực hiện

1. Hệ điều hành Windows x64 đã cài đặt **Safe Exam Browser 3.10.3 (x64)** tại đường dẫn mặc định:
   `C:\Program Files\SafeExamBrowser\`
2. Đóng hoàn toàn các tiến trình Safe Exam Browser đang chạy (bao gồm `SafeExamBrowser.exe`, `SafeExamBrowser.Client.exe` và service nền nếu đang hoạt động).

### Bước 1: Sao lưu thư mục gốc (Khuyến nghị)

Trước khi ghi đè tệp, sao chép toàn bộ thư mục `C:\Program Files\SafeExamBrowser\` sang một vị trí khác (ví dụ `C:\Backup\SafeExamBrowser\`) để có thể khôi phục về nguyên trạng khi cần.

### Bước 2: Chạy script cập nhật

1. Nhấp đúp vào tệp `CapNhat_Vao_ProgramFiles_Admin.bat` (hoặc chuột phải chọn **Run as administrator**).
2. Khi hộp thoại UAC hiện lên, chọn **Yes** để cấp quyền Administrator.
3. Script sẽ tự động sao chép (`copy /Y`) 11 tệp sau từ gói hiện tại vào `C:\Program Files\SafeExamBrowser\`:
   - `Application\SafeExamBrowser.exe`
   - `Application\SafeExamBrowser.Client.exe`
   - `Application\SafeExamBrowser.Configuration.dll`
   - `Application\SafeExamBrowser.Monitoring.dll`
   - `Application\SafeExamBrowser.WindowsApi.dll`
   - `Application\SafeExamBrowser.UserInterface.Shared.dll`
   - `Application\SafeExamBrowser.UserInterface.Desktop.dll`
   - `Application\SafeExamBrowser.UserInterface.Mobile.dll`
   - `Application\SafeExamBrowser.Browser.dll`
   - `Configuration\SafeExamBrowser.Configuration.dll`
   - `Service\SafeExamBrowser.Lockdown.dll`
4. Khi màn hình hiển thị `Da cap nhat toan bo file mod vao C:\Program Files\SafeExamBrowser thanh cong!`, nhấn phím bất kỳ để đóng cửa sổ.

### Bước 3: Khởi chạy hoặc khôi phục

- **Khởi chạy:** Mở Safe Exam Browser như bình thường từ menu Start hoặc tệp cấu hình `.seb`.
- **Khôi phục bản gốc:** Copy đè lại thư mục đã sao lưu ở Bước 1 vào `C:\Program Files\SafeExamBrowser\`, hoặc chạy bộ cài gốc của Safe Exam Browser 3.10.3 để sửa chữa (Repair). Nếu gặp kẹt thiết lập hệ thống do SEB gây ra, có thể tham khảo công cụ tại `Reset\SafeExamBrowser.ResetUtility.exe`.

---

## Lưu ý cấu trúc repository

- Repository này chỉ lưu trữ **11 tệp nhị phân mod**, script `CapNhat_Vao_ProgramFiles_Admin.bat` và tài liệu hướng dẫn này (không đính kèm runtime CefSharp/CEF gốc như `libcef.dll`). Vì vậy bạn cần cài đặt sẵn **Safe Exam Browser 3.10.3 (x64)** bản gốc trước khi chạy script cập nhật.
