# Hợp đồng API giữa client và server

Mọi đường dẫn bắt đầu bằng `/api`, dữ liệu gửi và nhận là JSON. Trừ `/api/auth/login`, mọi yêu cầu phải có header `Authorization: Bearer <token>`.
Lỗi luôn có dạng `{ "error": { "code": "...", "message": "..." } }` với mã HTTP tương ứng.

| Mã HTTP | Khi nào |
|---|---|
| 400 | Dữ liệu không hợp lệ (thiếu trường, sai cột, vi phạm ràng buộc, trigger từ chối) |
| 401 | Chưa đăng nhập, token sai hoặc hết hạn, tài khoản bị khóa. Client quay về màn đăng nhập |
| 403 | Vai trò không được phép, hoặc ghi ngoài phạm vi khu/nhân viên của mình |
| 404 | Không có đường dẫn, hoặc không có tài khoản |
| 409 | Trùng dữ liệu (email, khóa duy nhất) hoặc khóa ngoại đang được dùng |
| 413, 429 | Dữ liệu quá lớn; đăng nhập sai quá 8 lần (khóa 15 phút) hoặc quá 600 yêu cầu mỗi IP mỗi phút (có header `Retry-After`) |

## Xác thực và tài khoản

| Phương thức, đường dẫn | Ai gọi | Gửi | Nhận |
|---|---|---|---|
| `POST /api/auth/login` | Mọi người | `{ email, password }` | `{ token, user }` (token sống 12 giờ) |
| `GET /api/auth/me` | Đã đăng nhập | | `{ user }` |
| `POST /api/auth/password` | Đã đăng nhập | `{ password }` (từ 8 ký tự) | `{ ok: true }` |
| `POST /api/users` | Chủ xưởng | `{ email, password, role, full_name?, employee_id? }` | `{ ok: true, id }` |
| `POST /api/users/:id/password` | Chủ xưởng | `{ password }` | `{ ok: true }` |

`user` gồm `id, role, isActive, employeeId, name, zoneId, email`. Vai trò: `owner, manager, storekeeper, accountant, leader, worker`.
Tổ trưởng (`leader`) và nhân viên (`worker`) phải gắn với một `employee_id`.

## Dữ liệu theo bảng

`/api/data/:table` với `:table` là tên bảng hoặc view trong database. Vai trò nào được đọc, thêm, sửa, xóa bảng nào, và phạm vi dòng (theo khu, theo nhân viên) do `server/src/services/permissions.js` quyết định (Bảng 15), và RLS trong database chặn thêm một lớp.

| Phương thức | Gửi | Nhận |
|---|---|---|
| `GET /api/data/:table?q=<json>` | `q = { select, filters, order, limit, offset }` | `{ rows }` |
| `POST /api/data/:table` | `{ values: {...} hoặc [...], onConflict? }` | `{ rows }` |
| `PATCH /api/data/:table?q=<json>` | `q = { filters }`, body `{ values }` | `{ rows }` |
| `DELETE /api/data/:table?q=<json>` | `q = { filters }` | `{ rows }` |

- `select`: chuỗi cột như `"*, zones(name)"`. Chỉ nhúng được quan hệ nhiều-một đã khai báo trong `models/query.js`.
- `filters`: danh sách `[phép, cột, giá trị]` với phép `eq, neq, gt, gte, lt, lte, in, is`, hoặc `["not", cột, phép, giá trị]`. Sửa và xóa **bắt buộc** có filters.
- `order`: danh sách `[cột, "asc" | "desc"]`. `limit` tối đa 5000.
- Tên bảng và cột chỉ được lấy từ danh sách có thật trong database; giá trị luôn đi qua tham số SQL.

## Tải ảnh

| `POST /api/upload` | Chủ xưởng, quản lý | Thân yêu cầu là file ảnh thô, `Content-Type` là `image/png`, `image/jpeg`, `image/gif` hoặc `image/webp`, tối đa 2 MB. Server kiểm chữ ký file | `{ url }` |

Biến `IMAGE_STORAGE=disk` lưu file trong `server/uploads` và trả đường dẫn `/uploads/...`; `inline` trả data URL (tối đa 300 KB) để lưu thẳng trong database.
