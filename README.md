# DaNest – Apartment Rental Platform in Da Nang

**DaNest – Nền tảng tìm kiếm và kết nối căn hộ cho thuê dài hạn dành cho người nước ngoài tại Đà Nẵng**

## 1. Project Overview

DaNest là dự án website thương mại điện tử hỗ trợ người nước ngoài tìm kiếm và kết nối với chủ căn hộ cho thuê dài hạn tại thành phố Đà Nẵng.

Dự án hướng đến việc cải thiện khả năng tiếp cận thông tin căn hộ, chuẩn hóa nội dung tin đăng, hỗ trợ tìm kiếm và tạo kênh kết nối giữa người thuê với chủ căn hộ.

DaNest được phát triển trong khuôn khổ học phần **Quản trị dự án thương mại điện tử**.

## 2. Project Objectives

- Hỗ trợ người thuê tìm kiếm và xem thông tin căn hộ.
- Cung cấp thông tin tin đăng theo cấu trúc thống nhất.
- Hỗ trợ người thuê gửi yêu cầu xem căn hộ.
- Hỗ trợ chủ căn hộ quản lý tin đăng và yêu cầu.
- Hỗ trợ quản trị viên kiểm soát tài khoản và nội dung trên hệ thống.
- Xây dựng phiên bản MVP để kiểm thử và đánh giá khả năng triển khai.

## 3. User Roles

**Guest:** Khách truy cập chưa đăng nhập, có thể xem các thông tin công khai được hệ thống cho phép.

**Renter:** Người tìm thuê căn hộ, có thể sử dụng các chức năng tìm kiếm, xem thông tin và gửi yêu cầu theo quyền được cấp.

**Landlord:** Chủ căn hộ, có thể quản lý tin đăng, yêu cầu xem căn hộ và lịch hẹn theo các chức năng đã triển khai.

**Admin:** Quản trị viên, thực hiện các nghiệp vụ quản lý và kiểm duyệt theo quyền hệ thống.

## 4. Technology Stack

| Component | Technology |
|---|---|
| Frontend | React, TypeScript, Vite |
| Styling | Tailwind CSS, shadcn/ui |
| Backend Services | Supabase |
| Database | PostgreSQL |
| Authentication | Supabase Auth |
| Data Access Control | Row Level Security (RLS) |
| Deployment | Vercel (nếu đúng với bản triển khai cuối cùng) |
| Version Control | Git, GitHub |

## 5. Source Code Repository

GitHub Repository:

https://github.com/dangthanhnhanvalt-lgtm/danest-apartment-rental

## 6. Installation and Local Development

### Prerequisites

- Node.js phiên bản tương thích với dự án.
- npm.
- Git.
- Quyền truy cập vào dự án Supabase hoặc môi trường thử nghiệm tương ứng.

### Clone Repository

```bash
git clone https://github.com/dangthanhnhanvalt-lgtm/danest-apartment-rental.git
```

### Install Dependencies

Di chuyển đến thư mục chứa `package.json`, sau đó chạy:

```bash
npm install
```

### Configure Environment Variables

Tạo tệp `.env` theo cấu hình mà ứng dụng yêu cầu.

Ví dụ:

```env
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_PUBLISHABLE_KEY=your_supabase_publishable_key
```

Tên biến môi trường phải khớp với mã nguồn hiện tại.

Không đưa mật khẩu, service role key hoặc các khóa bí mật lên GitHub.

### Run Development Server

```bash
npm run dev
```

Mở địa chỉ localhost do Vite hiển thị trong terminal, thông thường là:

http://localhost:5173

### Production Build

```bash
npm run build
```

Có thể kiểm tra bản build bằng:

```bash
npm run preview
```

## 7. Database

DaNest sử dụng Supabase PostgreSQL để quản lý dữ liệu ứng dụng.

Các nhóm dữ liệu chính bao gồm:

- Tài khoản và hồ sơ người dùng.
- Thông tin căn hộ.
- Tin đăng cho thuê.
- Yêu cầu xem căn hộ.
- Các dữ liệu quản trị liên quan.

Các bảng, quan hệ, chính sách RLS và tệp migration cần được đối chiếu với database thực tế.

Thư mục migration dự kiến trong repository:

`supabase/migrations/`

## 8. Deployment

Quy trình triển khai gồm:

1. Chuẩn bị mã nguồn và dependencies.
2. Cấu hình dự án Supabase.
3. Thiết lập database và chính sách truy cập.
4. Cấu hình biến môi trường.
5. Build ứng dụng.
6. Triển khai frontend lên nền tảng hosting.
7. Kiểm tra các chức năng chính sau triển khai.

Hướng dẫn chi tiết được trình bày trong tài liệu **Deployment Guide**.

## 9. User Documentation

Tài liệu **User Guide** hướng dẫn sử dụng các chức năng theo vai trò:

- Guest / Renter
- Landlord
- Admin

Các thao tác được minh họa bằng ảnh chụp giao diện thực tế.

## 10. Testing and Project Status

DaNest là sản phẩm MVP được phát triển phục vụ mục tiêu học tập, kiểm thử và đánh giá.

Trạng thái hoàn thành của từng yêu cầu chức năng được theo dõi trong các tài liệu:

- Functional Requirements
- Requirements Traceability Matrix (RTM)
- Test Cases / Test Report
- UAT Report
- Project Closure Report

Các chức năng chưa hoàn thiện hoặc chưa được kiểm thử đầy đủ cần được ghi nhận trong tài liệu bàn giao.

## 11. Development Team

Dự án được thực hiện bởi nhóm sinh viên:

- Đặng Thành Nhân
- Dương Thị Khánh Nhi
- Lê Thị Tường Vi

**Học phần:** Quản trị dự án thương mại điện tử

**Đơn vị:** Trường Đại học Kinh tế – Đại học Đà Nẵng

## 12. Notes

DaNest được phát triển với mục đích học thuật. Một số dữ liệu có thể được tạo để phục vụ demo và kiểm thử.

Dữ liệu mô phỏng không được xem là dữ liệu giao dịch hoặc dữ liệu người dùng thực tế.
