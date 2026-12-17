# ERP SMART – Starter MVP

Bộ khung khởi đầu độc lập, không kết nối tới Nexupone Lộc Phát.

## Công nghệ
- Frontend: AngularJS 1.8.3, HTML5, CSS3
- Backend: ASP.NET Web API 2, .NET Framework 4.8
- Database: SQL Server
- Hosting: IIS

## Có sẵn
- Dashboard tổng quan (số liệu demo)
- Bảng kê cơm: chọn khách hàng/tháng, bảng ca trưa/ca chiều, tổng suất và thành tiền
- Menu khung: Bán hàng, Mua hàng, Đơn mua hàng, Tồn kho, Công nợ, Lãi lỗ theo bếp, Kết quả kinh doanh, Báo cáo
- API GET mẫu cho Dashboard và Bảng kê cơm
- SQL schema khởi đầu

## Lưu ý quan trọng
Đây là starter MVP dùng dữ liệu minh họa. Màn hình đăng nhập hiện là giao diện demo, CHƯA phải xác thực bảo mật. Không đưa lên Internet hoặc dùng dữ liệu thật trước khi bổ sung xác thực, phân quyền, kiểm tra đầu vào, audit log, HTTPS và cấu hình bảo mật production.

Các module nghiệp vụ khác hiện là trang khung; chưa có quy tắc nghiệp vụ đầy đủ vì cần được bạn bổ sung.

## Chạy Frontend nhanh
Mở `Frontend/index.html` bằng trình duyệt. Để gọi API, chạy Backend và sửa `apiBaseUrl` trong `Frontend/app/app.js` nếu cần.

## Build Backend
1. Mở `Backend/ERPSmart.Api.csproj` bằng Visual Studio 2022.
2. Restore NuGet packages.
3. Sửa connection string `ERPSmartDb` trong `Backend/Web.config`.
4. Build và publish lên IIS.
5. Chạy script `Database/001_InitialSchema.sql` trên SQL Server.

## IIS
- Publish Web API vào một IIS Application, ví dụ `/ERPSmartApi`.
- Đặt `apiBaseUrl` frontend thành URL API tương ứng, ví dụ `/ERPSmartApi/api`.
- Host frontend trong site IIS riêng hoặc cùng website.
- Bật HTTPS và cấu hình CORS nếu frontend/backend khác origin.

## Chưa triển khai
- Đăng nhập thật, mật khẩu băm, refresh token, RBAC
- CRUD và workflow nghiệp vụ
- Upload file, xuất Excel/PDF
- Audit log đầy đủ
- Ràng buộc dữ liệu và stored procedures thực tế
