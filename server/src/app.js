import express from 'express';
import { mkdirSync, writeFileSync } from 'node:fs';
import { randomBytes } from 'node:crypto';
import path from 'node:path';
import { verifyToken } from './jwt.js';
import { HttpError, toHttpError } from './errors.js';

// Chữ ký đầu file để chắc chắn đúng là ảnh, không tin vào Content-Type do người gửi khai.
const IMAGE_TYPES = [
  { ext: 'png', mime: 'image/png', magic: [0x89, 0x50, 0x4e, 0x47] },
  { ext: 'jpg', mime: 'image/jpeg', magic: [0xff, 0xd8, 0xff] },
  { ext: 'gif', mime: 'image/gif', magic: [0x47, 0x49, 0x46, 0x38] },
  { ext: 'webp', mime: 'image/webp', magic: [0x52, 0x49, 0x46, 0x46] },
];
const INLINE_MAX_BYTES = 300 * 1024;
const detectImage = buf => IMAGE_TYPES.find(t => t.magic.every((b, i) => buf[i] === b));

export function createApp({ handlers, config, webRoot, uploadDir }) {
  const app = express();
  app.disable('x-powered-by');
  mkdirSync(uploadDir, { recursive: true });

  app.use((req, res, next) => {
    res.set({ 'X-Content-Type-Options': 'nosniff', 'X-Frame-Options': 'DENY', 'Referrer-Policy': 'same-origin' });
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
  });
  app.use('/api', express.json({ limit: '1mb' }));

  // Gói hàm async để lỗi đi vào bộ xử lý lỗi (Express 4 không tự bắt).
  const wrap = fn => (req, res, next) => {
    Promise.resolve(fn(req, res)).then(result => { if (result !== undefined) res.json(result); }, next);
  };
  const authenticate = (req, res, next) => {
    (async () => {
      const match = /^Bearer (.+)$/.exec(req.get('authorization') ?? '');
      const payload = match && verifyToken(match[1], config.jwtSecret);
      if (!payload) throw new HttpError(401, 'Chưa đăng nhập hoặc phiên đã hết hạn', 'UNAUTHENTICATED');
      const user = await handlers.loadUser(payload.sub);
      if (!user) throw new HttpError(401, 'Tài khoản không còn hoạt động', 'UNAUTHENTICATED');
      req.user = user;
    })().then(() => next(), next);
  };
  // Bộ lọc, sắp xếp, phân trang đi trong tham số q (JSON) của URL
  const queryOf = req => {
    try { return req.query.q ? JSON.parse(String(req.query.q)) : {}; } catch { throw new HttpError(400, 'Tham số q không hợp lệ', 'BAD_QUERY'); }
  };

  app.post('/api/auth/login', wrap(req => handlers.login(req.body ?? {}, req.ip)));
  app.get('/api/auth/me', authenticate, wrap(req => ({ user: req.user })));
  app.post('/api/auth/password', authenticate, wrap(req => handlers.changeOwnPassword(req.user, req.body ?? {})));

  app.post('/api/users', authenticate, wrap(req => handlers.createUser(req.user, req.body ?? {})));
  app.post('/api/users/:id/password', authenticate, wrap(req => handlers.resetPassword(req.user, req.params.id, req.body ?? {})));

  app.get('/api/data/:table', authenticate, wrap(req => handlers.read(req.user, req.params.table, queryOf(req))));
  app.post('/api/data/:table', authenticate, wrap(req => handlers.insert(req.user, req.params.table, req.body ?? {})));
  app.patch('/api/data/:table', authenticate, wrap(req =>
    handlers.update(req.user, req.params.table, { values: req.body?.values, filters: queryOf(req).filters })));
  app.delete('/api/data/:table', authenticate, wrap(req =>
    handlers.remove(req.user, req.params.table, { filters: queryOf(req).filters })));

  // Ảnh mẫu mã hàng: chủ xưởng, quản lý tải lên, lưu thành file trong uploadDir
  app.post('/api/upload', authenticate,
    express.raw({ type: ['image/png', 'image/jpeg', 'image/gif', 'image/webp'], limit: '2mb' }),
    wrap(req => {
      if (!['owner', 'manager'].includes(req.user.role)) throw new HttpError(403, 'Bạn không có quyền tải ảnh', '42501');
      if (!Buffer.isBuffer(req.body) || !req.body.length) throw new HttpError(400, 'Chỉ nhận ảnh PNG, JPEG, GIF hoặc WebP tối đa 2 MB', 'BAD_IMAGE');
      const kind = detectImage(req.body);
      if (!kind) throw new HttpError(400, 'File không phải ảnh hợp lệ', 'BAD_IMAGE');
      if (config.imageStorage === 'inline') {
        if (req.body.length > INLINE_MAX_BYTES) throw new HttpError(400, 'Ảnh tối đa 300 KB khi lưu trong database. Hãy thu nhỏ ảnh rồi thử lại', 'BAD_IMAGE');
        return { url: `data:${kind.mime};base64,${req.body.toString('base64')}` };
      }
      const name = `${Date.now()}-${randomBytes(6).toString('hex')}.${kind.ext}`;
      writeFileSync(path.join(uploadDir, name), req.body);
      const base = config.publicUrl || `${req.protocol}://${req.get('host')}`;
      return { url: `${base}/uploads/${name}` };
    }));

  app.use('/api', (req, res, next) => next(new HttpError(404, 'Không có đường dẫn này', 'NOT_FOUND')));

  // Giao diện: chỉ phục vụ index.html, css, js. Không phục vụ server/, sql/ hay file cấu hình khác.
  app.use('/uploads', express.static(uploadDir, { dotfiles: 'ignore', index: false }));
  app.use('/css', express.static(path.join(webRoot, 'css'), { dotfiles: 'ignore' }));
  app.use('/js', express.static(path.join(webRoot, 'js'), { dotfiles: 'ignore' }));
  app.get('/', (req, res) => res.sendFile(path.join(webRoot, 'index.html')));

  // eslint-disable-next-line no-unused-vars
  app.use((error, req, res, next) => {
    const err = error?.type === 'entity.parse.failed' ? new HttpError(400, 'Dữ liệu gửi lên không phải JSON hợp lệ', 'BAD_JSON')
      : error?.type === 'entity.too.large' ? new HttpError(413, 'Dữ liệu quá lớn', 'TOO_LARGE')
      : toHttpError(error);
    res.status(err.status).json({ error: { code: err.code ?? 'ERROR', message: err.message } });
  });

  return app;
}
