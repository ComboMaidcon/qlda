// Header bảo mật, và CORS khi giao diện chạy ở địa chỉ khác máy chủ API.
// CSP chỉ cho nạp script từ chính máy chủ và hai CDN đang dùng (Excel, QR); chặn script chèn từ nơi khác nếu có lỗ hổng XSS.
// 'unsafe-inline' chỉ ở style vì giao diện có thuộc tính style; script thì không.
const CSP = [
  "default-src 'self'",
  "script-src 'self' https://cdn.jsdelivr.net https://cdnjs.cloudflare.com",
  "style-src 'self' 'unsafe-inline' https://fonts.googleapis.com",
  "font-src https://fonts.gstatic.com",
  "img-src 'self' data: blob:",
  "connect-src 'self'",
  "object-src 'none'",
  "base-uri 'self'",
  "form-action 'self'",
  "frame-ancestors 'none'",
].join('; ');

export const securityHeaders = config => (req, res, next) => {
  res.set({
    'X-Content-Type-Options': 'nosniff',
    'X-Frame-Options': 'DENY',
    'Referrer-Policy': 'same-origin',
    'Content-Security-Policy': CSP,
    'Permissions-Policy': 'camera=(self), microphone=(), geolocation=()',
  });
  // HSTS chỉ khi yêu cầu đến qua HTTPS (sau proxy thì cần TRUST_PROXY=1 để biết)
  if (req.secure) res.set('Strict-Transport-Security', 'max-age=15552000');
  // Phản hồi API chứa token và dữ liệu cá nhân: không cho trình duyệt hay proxy lưu lại
  if (req.path.startsWith('/api/')) res.set('Cache-Control', 'no-store');
  if (config.corsOrigin) {
    res.set({
      'Access-Control-Allow-Origin': config.corsOrigin,
      'Access-Control-Allow-Headers': 'authorization, content-type',
      'Access-Control-Allow-Methods': 'GET, POST, PATCH, DELETE, OPTIONS',
      Vary: 'Origin',
    });
    if (req.method === 'OPTIONS') return res.sendStatus(204);
  }
  next();
};
