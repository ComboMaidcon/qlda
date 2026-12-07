import { HttpError } from '../utils/errors.js';

// Giới hạn số yêu cầu mỗi IP trong một phút. shortcut: bộ đếm nằm trong bộ nhớ một tiến trình, chạy nhiều máy chủ thì chuyển sang Redis.
export function rateLimit({ max, windowMs = 60_000, now = Date.now }) {
  const hits = new Map();   // ip -> { n, reset }
  return (req, res, next) => {
    const t = now();
    let e = hits.get(req.ip);
    if (!e || e.reset <= t) {
      e = { n: 0, reset: t + windowMs };
      hits.set(req.ip, e);
      if (hits.size > 10_000) for (const [ip, v] of hits) if (v.reset <= t) hits.delete(ip);
    }
    if (++e.n > max) {
      res.set('Retry-After', String(Math.ceil((e.reset - t) / 1000)));
      return next(new HttpError(429, 'Gửi yêu cầu quá nhanh, hãy thử lại sau ít phút.', 'RATE_LIMIT'));
    }
    next();
  };
}
