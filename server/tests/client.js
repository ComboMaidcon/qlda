// Kiểm thử phía giao diện: chạy ĐÚNG mã client/src/services/db.js và auth.js, nhưng thay fetch bằng cầu nối gọi thẳng
// services của máy chủ (cùng cách routes/ ánh xạ đường dẫn). Chạy sau tests/run.js:  node tests/client.js
import { execFileSync } from 'node:child_process';
import { createPsqlPool } from './psql-pool.js';
import { createDb, loadMeta } from '../src/models/db.js';
import { createServices } from '../src/services/index.js';
import { verifyToken } from '../src/utils/jwt.js';
import { toHttpError, HttpError } from '../src/utils/errors.js';

const opt = { host: process.env.PGHOST ?? '/tmp', port: Number(process.env.PGPORT ?? 5546), user: process.env.PGUSER ?? 'pgt' };
const config = { jwtSecret: 'x'.repeat(40), tokenTtlSeconds: 3600 };
const db = createDb(createPsqlPool({ database: 'qs', ...opt }));
const h = createServices({ db, meta: await loadMeta(db), config });

// ----- môi trường trình duyệt giả -----
const store = new Map();
globalThis.localStorage = { getItem: k => store.get(k) ?? null, setItem: (k, v) => store.set(k, String(v)), removeItem: k => store.delete(k) };
const events = [];
globalThis.window = Object.assign(new EventTarget(), {});
window.addEventListener('qlxm:signed-out', e => events.push(e.detail));

globalThis.fetch = async (url, init = {}) => {
  const u = new URL(url, 'http://x');
  const q = u.searchParams.get('q') ? JSON.parse(u.searchParams.get('q')) : {};
  const body = init.body ? JSON.parse(init.body) : {};
  let status = 200, payload;
  try {
    const m = /^Bearer (.+)$/.exec(init.headers?.Authorization ?? '');
    const authed = async () => {
      const p = m && verifyToken(m[1], config.jwtSecret);
      const user = p && await h.loadUser(p.sub);
      if (!user) throw new HttpError(401, 'Chưa đăng nhập hoặc phiên đã hết hạn', 'UNAUTHENTICATED');
      return user;
    };
    const table = u.pathname.split('/')[3];
    if (u.pathname === '/api/auth/login') payload = await h.login(body, '127.0.0.1');
    else if (u.pathname === '/api/auth/me') payload = { user: await authed() };
    else if (u.pathname === '/api/auth/password') payload = await h.changeOwnPassword(await authed(), body);
    else if (u.pathname === '/api/users') payload = await h.createUser(await authed(), body);
    else if (u.pathname.startsWith('/api/data/')) {
      const user = await authed();
      payload = init.method === 'GET' ? await h.read(user, table, q)
        : init.method === 'POST' ? await h.insert(user, table, body)
        : init.method === 'PATCH' ? await h.update(user, table, { values: body.values, filters: q.filters })
        : await h.remove(user, table, { filters: q.filters });
    } else throw new HttpError(404, 'Không có đường dẫn', 'NOT_FOUND');
  } catch (raw) {
    const e = toHttpError(raw); status = e.status; payload = { error: { code: e.code, message: e.message } };
  }
  return { ok: status < 400, status, json: async () => payload };
};

const { db: api, run, getToken } = await import('../../client/src/services/db.js');
const { signIn, currentUser, loadProfile, signOut } = await import('../../client/src/services/auth.js');

let pass = 0, fail = 0;
const ok = (c, label) => { c ? pass++ : fail++; console.log(`${c ? 'ok  ' : 'FAIL'}  ${label}`); };
const eq = (g, w, label) => ok(JSON.stringify(g) === JSON.stringify(w), `${label}${JSON.stringify(g) === JSON.stringify(w) ? '' : `  (được ${JSON.stringify(g)}, cần ${JSON.stringify(w)})`}`);

console.log('=== Đăng nhập phía giao diện');
eq(await signIn('chu@x.vn', 'sai'), false, 'sai mật khẩu -> false');
eq(await signIn('chu@x.vn', 'matkhau123'), true, 'đúng -> true');
ok(!!getToken(), 'token được lưu');
const user = await currentUser();
eq(await loadProfile(user), { role: 'owner', name: 'Chủ', zoneId: null, employeeId: null }, 'loadProfile');

console.log('=== Truy vấn như các module');
await run(api.from('products').insert({ code: 'AO02', name: 'Áo khoác' }));
const created = await run(api.from('production_orders').insert({ code: 'L50', product_id: 1, quantity: 20, due_date: '2027-02-01' }).select('id').single());
ok(typeof created.id === 'number', 'insert().select("id").single() trả id');
eq((await run(api.from('production_orders').select('*, products(code, name)').order('code'))).map(r => [r.code, r.products.code]), [['L1', 'AO01'], ['L50', 'AO01']], 'select kèm nhúng + order');
eq((await api.from('production_orders').select('id').eq('code', 'KHONG_CO').maybeSingle()).data, null, 'maybeSingle không có dòng -> null');
eq((await api.from('production_orders').select('id').eq('code', 'KHONG_CO').single()).error.code, 'PGRST116', 'single không có dòng -> lỗi PGRST116');
eq((await api.from('production_orders').select('id').eq('code', 'L1').single()).data.id, 1, 'single có dòng');
const page1 = (await api.from('production_orders').select('id').order('id').range(0, 0)).data;
const page2 = (await api.from('production_orders').select('id').order('id').range(1, 1)).data;
eq([page1.length, page2.length, page1[0].id < page2[0].id], [1, 1, true], 'range phân trang');
await run(api.from('production_orders').update({ quantity: 25 }).eq('id', created.id));
eq((await run(api.from('production_orders').select('quantity').eq('id', created.id).single())).quantity, 25, 'update().eq()');
await run(api.from('production_orders').delete().eq('id', created.id));
eq((await run(api.from('production_orders').select('id').eq('id', created.id))).length, 0, 'delete().eq()');
eq((await api.from('production_orders').insert({ code: 'L1', product_id: 1, quantity: 1, due_date: '2027-02-01' })).error.code, '23505', 'trùng mã -> lỗi 23505');
await run(api.from('production_orders').insert({ code: 'L1', product_id: 1, quantity: 1, due_date: '2027-02-01' })).catch(e => ok(/bị trùng/.test(e.message), 'run() đổi 23505 thành câu tiếng Việt dễ hiểu'));
eq((await api.from('credentials').select('*')).error.status, 403, 'bảng credentials bị chặn');
eq((await run(api.from('production_logs').select('quantity').not('employee_id', 'is', null).gte('log_date', '2027-01-01').lt('log_date', '2027-02-01'))).length, 1, 'not/gte/lt như payroll.js');

console.log('=== Quản lý tài khoản qua db.functions.invoke');
const made = await api.functions.invoke('manage-user', { body: { action: 'create', email: 'moi@x.vn', password: 'matkhau123', role: 'manager', full_name: 'Mới' } });
ok(made.data?.ok === true, 'tạo tài khoản');
const dup = await api.functions.invoke('manage-user', { body: { action: 'create', email: 'moi@x.vn', password: 'matkhau123', role: 'manager', full_name: 'Mới' } });
ok(dup.error?.status === 409, 'trùng email -> 409');

console.log('=== Phiên hết hạn');
await signOut();
eq(getToken(), null, 'đăng xuất xóa token');
const after = await api.from('products').select('*');
ok(after.error?.status === 401, 'không token -> 401');
store.set('qlxm.token', 'token.gia.mao');
const forged = await api.from('products').select('*');
ok(forged.error?.status === 401 && events.length >= 1 && getToken() === null, 'token giả -> 401, xóa token và báo về màn đăng nhập');
eq(await currentUser(), null, 'currentUser không token -> null');

console.log(`\n${pass} ok, ${fail} FAIL`);
process.exit(fail ? 1 : 0);
