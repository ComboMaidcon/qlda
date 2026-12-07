import { verifyToken } from '../utils/jwt.js';
import { HttpError } from '../utils/errors.js';

// Xác thực JWT, rồi nạp lại hồ sơ từ database để khóa tài khoản có hiệu lực ngay. Gắn vào req.user.
export const authenticate = (services, config) => (req, res, next) => {
  (async () => {
    const match = /^Bearer (.+)$/.exec(req.get('authorization') ?? '');
    const payload = match && verifyToken(match[1], config.jwtSecret);
    if (!payload) throw new HttpError(401, 'Chưa đăng nhập hoặc phiên đã hết hạn', 'UNAUTHENTICATED');
    const user = await services.loadUser(payload.sub);
    if (!user) throw new HttpError(401, 'Tài khoản không còn hoạt động', 'UNAUTHENTICATED');
    req.user = user;
  })().then(() => next(), next);
};
