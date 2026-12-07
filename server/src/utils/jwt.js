// JWT HS256 tối thiểu bằng node:crypto, đủ cho một máy chủ duy nhất tự cấp và tự kiểm token.
import { createHmac, timingSafeEqual } from 'node:crypto';

const b64u = value => Buffer.from(value).toString('base64url');
const mac = (data, secret) => createHmac('sha256', secret).update(data).digest();

export function signToken(payload, secret, ttlSeconds, now = Math.floor(Date.now() / 1000)) {
  const head = b64u(JSON.stringify({ alg: 'HS256', typ: 'JWT' }));
  const body = b64u(JSON.stringify({ ...payload, iat: now, exp: now + ttlSeconds }));
  return `${head}.${body}.${mac(`${head}.${body}`, secret).toString('base64url')}`;
}

// Trả về payload nếu token đúng chữ ký và còn hạn, ngược lại null.
export function verifyToken(token, secret, now = Math.floor(Date.now() / 1000)) {
  const parts = String(token ?? '').split('.');
  if (parts.length !== 3) return null;
  const [head, body, sig] = parts;
  const expected = mac(`${head}.${body}`, secret);
  const given = Buffer.from(sig, 'base64url');
  if (given.length !== expected.length || !timingSafeEqual(given, expected)) return null;
  try {
    const header = JSON.parse(Buffer.from(head, 'base64url').toString());
    if (header.alg !== 'HS256') return null;
    const payload = JSON.parse(Buffer.from(body, 'base64url').toString());
    return typeof payload.exp === 'number' && payload.exp > now ? payload : null;
  } catch {
    return null;
  }
}
