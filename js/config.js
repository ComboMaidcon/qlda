// Địa chỉ máy chủ API. Để trống khi máy chủ Express phục vụ luôn cả giao diện (cách chạy mặc định).
// Nếu mở giao diện từ địa chỉ khác (ví dụ http://localhost:5500), điền địa chỉ máy chủ, ví dụ 'http://localhost:3000',
// và đặt CORS_ORIGIN tương ứng trong server/.env.
export const API_URL = '';

// Tài khoản thử: đăng nhập không cần máy chủ. Dữ liệu mẫu nằm trong bộ nhớ trình duyệt,
// mất khi tải lại trang. Đặt enabled: false khi triển khai thật.
export const DEMO_ACCOUNT = { enabled: true, email: 'demo@qlxm.local', password: 'demo1234' };
