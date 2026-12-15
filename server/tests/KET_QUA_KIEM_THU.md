## Kết quả kiểm thử hệ thống

Nhóm đã chạy kiểm thử trên bản cài đặt thật của mã nguồn: PostgreSQL 16 nạp lược đồ `qlxm_schema.sql` và dữ liệu mẫu `qlxm_seed.sql` (48 nhân viên, 132 lệnh sản xuất, 2.385 dòng sản lượng, 560 dòng chấm công, 118 phiếu nhập, 130 phiếu xuất, kỳ lương 11/2026 đã chốt và kỳ 12/2026 đang mở). Ngày chạy: 15/12/2026. Người chạy: {{TÊN THÀNH VIÊN}}.

### Bộ kiểm thử tự động có sẵn

| Bộ kiểm thử | Nội dung | Kết quả |
| ----- | ----- | ----- |
| `tests/run.js` | JWT, đăng nhập và khóa tài khoản, phân quyền theo vai trò, tính lương, truy vấn nhúng/lọc/sắp xếp, các thao tác an toàn dữ liệu | 75 đạt, 0 lỗi |
| `tests/client.js` | Các truy vấn mà giao diện gửi lên, quản lý tài khoản, phiên hết hạn | 22 đạt, 0 lỗi |
| `tests/security.js` | Giới hạn tần suất, tiêu đề bảo mật (CSP, HSTS), CORS, cấu hình JWT_SECRET | 4 nhóm đạt |

### Kiểm thử nghiệm thu trên dữ liệu mẫu

Script `tests/acceptance.py` đối chiếu kết quả của hệ thống với số liệu tính lại độc lập từ dữ liệu thô, rồi thử các thao tác trái quyền và dữ liệu sai.


**Chính xác nghiệp vụ**

| Mã | Nội dung kiểm tra | Kết quả mong đợi | Kết quả thực tế | Đánh giá |
| ----- | ----- | ----- | ----- | :---: |
| F1 | Lương tháng 11 của từng nhân viên khớp bảng tính độc lập từ sản lượng và chấm công thô | 0 sai lệch | 48 dòng, 0 sai lệch | Đạt |
| F2 | Tồn kho từng loại vải (v_stock_balance) khớp số tính lại từ phiếu nhập, xuất, điều chỉnh, bỏ phiếu hủy | 0 sai lệch | 13 loại vải, 0 sai lệch | Đạt |
| F3 | Không có loại vải nào tồn âm | 0 | 0 | Đạt |
| F4 | Đơn giá lưu trên từng dòng sản lượng khu may bằng đơn giá hiệu lực tại ngày làm (mã V01 đổi giá 16/11) | 0 dòng lệch | 1776 dòng, 0 lệch | Đạt |
| F5 | Trạng thái lệnh tính từ sản lượng (v_order_status) có đủ các trường hợp | có hoàn thành, đang làm, chờ | pending=3, in_progress=15, done=114 | Đạt |

**Dữ liệu không hợp lệ**

| Mã | Nội dung kiểm tra | Kết quả mong đợi | Kết quả thực tế | Đánh giá |
| ----- | ----- | ----- | ----- | :---: |
| D1 | Tổ trưởng khu may nhập sản lượng âm | bị từ chối | Bị từ chối: new row for relation "production_logs" violates check constraint "production_logs_ | Đạt |
| D2 | Sửa sản lượng của tháng lương đã chốt (11/2026) | bị từ chối | PL/pgSQL function trg_production_logs() line 10 at RAISE | Đạt |
| D3 | Phiếu xuất vải thiếu số lượng | bị từ chối | Bị từ chối: null value in column "quantity" of relation "stock_issue_items" violates not-null | Đạt |
| D4 | Tạo 2 kỳ lương cùng tháng | bị từ chối | Bị từ chối: duplicate key value violates unique constraint "payroll_periods_month_key" | Đạt |
| D5 | Tạo tài khoản trùng email | bị từ chối | Bị từ chối: duplicate key value violates unique constraint "credentials_email_key" | Đạt |

**Phân quyền**

| Mã | Nội dung kiểm tra | Kết quả mong đợi | Kết quả thực tế | Đánh giá |
| ----- | ----- | ----- | ----- | :---: |
| S1 | Tổ trưởng khu may chỉ thấy sản lượng khu mình | 1776 dòng | 1776 dòng (toàn bộ 2385) | Đạt |
| S2 | Tổ trưởng khu cắt đếm sản lượng khu khác | 0 | 0 | Đạt |
| S3 | Công nhân chỉ thấy sản lượng của chính mình | 58 dòng | 58 dòng | Đạt |
| S4 | Công nhân không xem được lương kỳ chưa chốt | 0 | 0 | Đạt |
| S5 | Tổ trưởng không xem được bảng lương | 0 | 0 | Đạt |
| S6 | Kế toán xem được toàn bộ bảng lương | 95 | 95 | Đạt |

**Dữ liệu không hợp lệ**

| Mã | Nội dung kiểm tra | Kết quả mong đợi | Kết quả thực tế | Đánh giá |
| ----- | ----- | ----- | ----- | :---: |
| S7 | Tổ trưởng lập phiếu nhập kho (trái quyền) | bị từ chối | Bị từ chối: new row violates row-level security policy for table "stock_receipts" | Đạt |

**Phân quyền**

| Mã | Nội dung kiểm tra | Kết quả mong đợi | Kết quả thực tế | Đánh giá |
| ----- | ----- | ----- | ----- | :---: |
| S8 | Tổ trưởng khu may sửa sản lượng của khu cắt | 0 dòng bị sửa | UPDATE 0 | Đạt |

**Dữ liệu không hợp lệ**

| Mã | Nội dung kiểm tra | Kết quả mong đợi | Kết quả thực tế | Đánh giá |
| ----- | ----- | ----- | ----- | :---: |
| S9 | Thủ kho sửa đơn giá | bị từ chối | Bị từ chối: new row violates row-level security policy for table "piece_rates" | Đạt |

**Bảo mật**

| Mã | Nội dung kiểm tra | Kết quả mong đợi | Kết quả thực tế | Đánh giá |
| ----- | ----- | ----- | ----- | :---: |
| S10 | Mật khẩu lưu dạng băm bcrypt, không lưu rõ | toàn bộ bắt đầu bằng $2a$ | $2a$ x10 | Đạt |
| S11 | Không có mật khẩu mẫu dạng rõ trong bảng tài khoản | 0 | 0 | Đạt |

**Hiệu năng**

| Mã | Nội dung kiểm tra | Kết quả mong đợi | Kết quả thực tế | Đánh giá |
| ----- | ----- | ----- | ----- | :---: |
| P1 | Danh sách lệnh sản xuất kèm trạng thái (5 lần đo, gồm cả mở kết nối) | < 5 giây | lớn nhất 0.04s | Đạt |
| P2 | Tồn kho vải (5 lần đo, gồm cả mở kết nối) | < 5 giây | lớn nhất 0.04s | Đạt |
| P3 | Bảng lương tháng 11 (5 lần đo, gồm cả mở kết nối) | < 5 giây | lớn nhất 0.03s | Đạt |
| P4 | Báo cáo sản lượng theo khu và ngày (5 lần đo, gồm cả mở kết nối) | < 5 giây | lớn nhất 0.04s | Đạt |
| P5 | Chấm công theo tháng (5 lần đo, gồm cả mở kết nối) | < 5 giây | lớn nhất 0.04s | Đạt |
| P6 | 20 phiên đồng thời cùng chạy truy vấn nặng | mỗi phiên < 5 giây | lớn nhất 0.31s, tổng 0.37s | Đạt |

**Sao lưu và khôi phục**

| Mã | Nội dung kiểm tra | Kết quả mong đợi | Kết quả thực tế | Đánh giá |
| ----- | ----- | ----- | ----- | :---: |
| B1 | Sao lưu pg_dump rồi khôi phục sang CSDL mới: số dòng từng bảng khớp | 0 bảng lệch | 25 bảng, 0 lệch | Đạt |
| B2 | Sau khôi phục, tổng tồn kho và tổng lương bằng bản gốc | bằng nhau | bằng nhau | Đạt |

Tổng cộng 29/29 kịch bản đạt. Chạy thử đưa một dòng lương sai 5.000 đồng vào bảng lương thì kịch bản F1 báo lỗi, nên kịch bản này phát hiện được sai lệch. Sau thử nghiệm dữ liệu đã được trả về nguyên trạng.

### Những mục chưa kiểm thử

| Mục trong kế hoạch | Tình trạng | Lý do |
| ----- | ----- | ----- |
| Chạy trên Chrome, Edge, Safari; điện thoại, tablet | Chưa thực hiện | Cần mở thủ công trên thiết bị thật, kèm ảnh chụp màn hình. {{CẦN NHÓM ĐIỀN}} |
| Quét mã QR bằng camera điện thoại | Chưa thực hiện | Cần thiết bị thật và kết nối HTTPS. {{CẦN NHÓM ĐIỀN}} |
| Thử tải 20 người dùng qua mạng trên bản triển khai | Chưa thực hiện | Mới đo ở mức CSDL (kịch bản P6), chưa đo qua máy chủ Render. Render gói miễn phí ngủ sau 15 phút không dùng và mất khoảng 1 phút để thức dậy, nên lần mở đầu có thể vượt 5 giây. |
| Sao lưu tự động hằng ngày, giữ 7 bản | Chưa thực hiện | Hệ thống chưa có chức năng này. Kịch bản B1, B2 chỉ chứng minh sao lưu và khôi phục thủ công bằng `pg_dump`. |
| Kiểm thử chấp nhận người dùng (UAT) | Chưa thực hiện | Cần đại diện xưởng thao tác và ký biên bản. {{CẦN NHÓM ĐIỀN}} |
| Kiểm thử trên cơ sở dữ liệu Neon thật | Chưa thực hiện | Chưa chạy lược đồ và dữ liệu mẫu trên Neon, tiện ích pgcrypto cần được bật. |

Trong các kịch bản đã chạy, nhóm không phát hiện lỗi nào của hệ thống. Danh sách lỗi (mã lỗi, bước tái hiện, mức ảnh hưởng) sẽ được lập khi có kết quả kiểm thử trên giao diện và UAT.
