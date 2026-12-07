# Đề xuất cải thiện QLXM

## A. Cần làm trước khi đưa vào xưởng (ưu tiên cao)
1. **Chạy thử máy chủ thật.** Logic máy chủ và schema đã qua kiểm thử trên PostgreSQL, nhưng lớp Express và gói `pg` chưa chạy được ở môi trường phát triển. Sau `npm install`, tạo đủ các tài khoản vai trò, đi qua từng tab và tải một ảnh mẫu.
2. **Chốt với xưởng cách nhập sản lượng theo ngày hay theo ca.** Ràng buộc `one_log_per_day` chỉ cho một dòng mỗi ngày; nhập theo ca cần thêm cột `shift`.
3. **Tắt tài khoản demo** (`DEMO_ACCOUNT.enabled = false`) và bật HTTPS.
4. **Sao lưu hằng ngày, giữ 7 bản, khôi phục thử một lần** (yêu cầu phi chức năng). Dùng pg_dump theo lịch (cron) và sao chép thư mục server/uploads.
5. **Thử hiệu năng với dữ liệu 1 năm** (khoảng 20.000 dòng sản lượng, 15.000 dòng chấm công). Nếu báo cáo chậm hơn 5 giây, chuyển phép cộng nhóm sang view hoặc hàm SQL.
6. **Đối chiếu lương với bảng tính tay** của ít nhất một tháng thật (tiêu chí nghiệm thu). Dùng nút "Chi tiết" ở tab Lương để so từng dòng.

## B. Chức năng nên thêm (giá trị cao, công sức vừa)
1. **Phiếu nhập nhiều dòng.** Một chuyến hàng thường có nhiều loại vải; hiện mỗi phiếu một dòng.
2. ~~Định mức vải (M2.7)~~ Đã làm ở v1.3.
3. **Khu tính giờ: thêm tính khoán theo số lượng** nếu xưởng muốn thưởng năng suất khu cắt hoặc là.
4. ~~Nhân viên xem lương cá nhân (M6.8)~~ Đã làm ở v1.3.
5. **Hàng lỗi và làm lại thành quy trình**: lỗi ở khu nào, lỗi gì, ai làm, trừ vào lương hay không.
6. **Thông báo**: lệnh sắp trễ, vải dưới mức tối thiểu gửi qua Zalo hoặc email cho quản lý và thủ kho.
7. **Kiểm kê toàn kho một lần** (nhập số đếm của mọi loại vải trong một bảng) thay vì từng loại.
8. **Cho lượt quét bó tự ghi sản lượng** (phiếu bó QR M4.7 đã có ở v1.3 nhưng chỉ theo dõi tiến độ bó, chưa thay nhập tay sản lượng khu may). Cần chốt với xưởng: quét thay nhập tay hay song song, và cách đối chiếu hai số để không tính lương hai lần.

## C. Trải nghiệm trên xưởng
1. **Cài như ứng dụng trên điện thoại (PWA)**: thêm manifest và service worker để tổ trưởng mở bằng biểu tượng trên màn hình chính.
2. **Làm việc khi mất mạng**: lưu tạm bản nhập sản lượng, chấm công trong máy rồi đồng bộ khi có mạng.
3. **Nút lớn, ít bước**: lưu mặc định khu và ngày, nhớ lệnh sản xuất gần nhất của tổ trưởng.
4. **Cảnh báo nhập trùng và bất thường**: số lượng lớn gấp nhiều lần trung bình, giờ làm trên 16 giờ.
5. **Chế độ tối và cỡ chữ lớn** cho màn hình tablet đặt trong xưởng.

## D. Chất lượng kỹ thuật
1. **Kiểm thử tự động** cho phép tính lương (khoán, giờ, tăng ca, đổi đơn giá giữa tháng, chuyển khu giữa tháng). Đây là phần có tiền, nên có test.
2. **Chuyển phép tính lương xuống database** (hàm SQL hoặc RPC) để chạy trong một giao dịch; hiện giao diện đọc rồi ghi nhiều lần.
3. **Tạo phiếu nhập, xuất bằng một lệnh RPC** để phần đầu và dòng chi tiết luôn đi cùng nhau, kiểm tra tồn ở server (hiện kiểm ở trình duyệt, có thể sai khi hai người xuất cùng lúc).
4. **Tách các hằng số** (ngưỡng sắp trễ, giờ chuẩn 8 giờ) ra bảng cấu hình để chủ xưởng đổi mà không sửa mã.
5. **Phân trang phía server** khi dữ liệu lớn; hiện đọc hết trong khoảng ngày rồi phân trang ở trình duyệt.
6. **Nhật ký thao tác**: thêm tên cột tiếng Việt và hiển thị so sánh trước, sau dễ đọc hơn.

## E. Về báo cáo môn học (đối chiếu với tài liệu)
1. Bảng phân công ở đầu báo cáo và Bảng 17 lệch tên, mã sinh viên của Đỗ Tuấn Anh, Phạm Tuấn Anh, Phạm Văn Duy, Tạ Văn Duy; cần thống nhất.
2. Trạng thái dự án ghi đang ở giai đoạn thiết kế (B2) nhưng mã nguồn đã có đủ module; cập nhật tiến độ thực tế cho khớp.
3. Bảng 15 cho chủ xưởng chỉ xem kho, sản lượng, chấm công; nếu thực tế chủ xưởng cần sửa khi tổ trưởng vắng, đổi `PERMS` và cập nhật bảng.
