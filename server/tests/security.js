// Kiểm thử middleware bảo mật, không cần Express hay database:  node tests/security.js
import assert from 'node:assert/strict';
import { rateLimit } from '../src/middlewares/rateLimit.js';
import { securityHeaders } from '../src/middlewares/security.js';
import { loadConfig } from '../src/config/index.js';

const res = () => { const r = { h: {}, set(x, v) { Object.assign(r.h, typeof x === 'string' ? { [x]: v } : x); return r; } }; return r; };
let n = 0;
const ok = (name, fn) => { fn(); n++; console.log('ok   ' + name); };

ok('rateLimit: vượt ngưỡng thì 429 kèm Retry-After, IP khác không bị ảnh hưởng, hết cửa sổ thì dùng lại được', () => {
  let t = 1000;
  const mw = rateLimit({ max: 3, windowMs: 60_000, now: () => t });
  const hit = ip => { const r = res(); let err = null; mw({ ip }, r, e => { err = e; }); return { err, r }; };
  for (let i = 0; i < 3; i++) assert.equal(hit('1.1.1.1').err, undefined);
  const blocked = hit('1.1.1.1');
  assert.equal(blocked.err.status, 429);
  assert.equal(blocked.r.h['Retry-After'], '60');
  assert.equal(hit('2.2.2.2').err, undefined);
  t += 60_001;
  assert.equal(hit('1.1.1.1').err, undefined);
});

ok('securityHeaders: CSP chặn script lạ và nhúng khung; HSTS chỉ qua HTTPS; API không được lưu cache', () => {
  const mw = securityHeaders({ corsOrigin: '' });
  const run = req => { const r = res(); mw(req, r, () => {}); return r.h; };
  const page = run({ path: '/', secure: false });
  assert.match(page['Content-Security-Policy'], /script-src 'self' https:\/\/cdn\.jsdelivr\.net/);
  assert.doesNotMatch(page['Content-Security-Policy'], /script-src[^;]*unsafe/);
  assert.match(page['Content-Security-Policy'], /frame-ancestors 'none'/);
  assert.equal(page['Strict-Transport-Security'], undefined);
  assert.equal(page['Cache-Control'], undefined);
  const api = run({ path: '/api/data/products', secure: true });
  assert.ok(api['Strict-Transport-Security']);
  assert.equal(api['Cache-Control'], 'no-store');
});

ok('securityHeaders: chỉ bật CORS khi đặt CORS_ORIGIN, và trả 204 cho OPTIONS', () => {
  const r = res(); let status = null; r.sendStatus = s => { status = s; };
  securityHeaders({ corsOrigin: 'https://a.example' })({ path: '/api/x', method: 'OPTIONS' }, r, () => assert.fail('không được đi tiếp'));
  assert.equal(r.h['Access-Control-Allow-Origin'], 'https://a.example');
  assert.equal(status, 204);
  const none = res(); securityHeaders({ corsOrigin: '' })({ path: '/api/x', method: 'GET' }, none, () => {});
  assert.equal(none.h['Access-Control-Allow-Origin'], undefined);
});

ok('config: JWT_SECRET ngắn bị từ chối, TRUST_PROXY và RATE_LIMIT_PER_MIN có mặc định', () => {
  Object.assign(process.env, { DATABASE_URL: 'postgres://x', JWT_SECRET: 'a'.repeat(32) });
  delete process.env.TRUST_PROXY; delete process.env.RATE_LIMIT_PER_MIN;
  const c = loadConfig();
  assert.equal(c.trustProxy, 0);
  assert.equal(c.rateLimitPerMin, 600);
  process.env.TRUST_PROXY = '1';
  assert.equal(loadConfig().trustProxy, 1);
  process.env.JWT_SECRET = 'ngan';
  assert.throws(() => loadConfig());
});

console.log(`${n} nhóm kiểm tra đạt`);
