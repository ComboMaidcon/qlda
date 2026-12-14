// Kiểm thử logic máy chủ trên PostgreSQL thật (qua psql). Cần: psql trong PATH, cụm Postgres đang chạy (xem biến PG* bên dưới).
// Chạy:  PGHOST=/tmp PGPORT=5546 PGUSER=pgt node tests/run.js  rồi  node tests/client.js
import { execFileSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';
import { createPsqlPool } from './psql-pool.js';
import { createDb, loadMeta } from '../src/models/db.js';
import { createServices } from '../src/services/index.js';
import { signToken, verifyToken } from '../src/utils/jwt.js';
import { toHttpError } from '../src/utils/errors.js';

const schema = process.argv[2] ?? fileURLToPath(new URL('../src/models/qlxm_schema.sql', import.meta.url));
const opt = { host: process.env.PGHOST ?? '/tmp', port: Number(process.env.PGPORT ?? 5546), user: process.env.PGUSER ?? 'pgt' };
const psql = (database, ...args) => execFileSync('psql', ['-X', '-q', '-h', opt.host, '-p', String(opt.port), '-U', opt.user, '-d', database, '-v', 'ON_ERROR_STOP=1', ...args], { encoding: 'utf8' });

psql('template1', '-c', 'drop database if exists qs', '-c', 'create database qs');
psql('qs', '-f', schema);
psql('qs', '-c', `
  insert into employees(full_name, zone_id, is_leader) values ('Bình',2,true),('Cúc',2,false),('An',1,true),('Dũng',4,false);
  insert into profiles(id, full_name, role) values ('00000000-0000-0000-0000-00000000000a','Chủ','owner');
  insert into credentials(profile_id, email, password_hash) values ('00000000-0000-0000-0000-00000000000a','chu@x.vn', crypt('matkhau123', gen_salt('bf', 4)));`);

const config = { jwtSecret: 'x'.repeat(40), tokenTtlSeconds: 3600 };
const db = createDb(createPsqlPool({ database: 'qs', ...opt }));
const meta = await loadMeta(db);
let clock = Date.now();
const h = createServices({ db, meta, config, now: () => clock });

let pass = 0, fail = 0;
const ok = (cond, label) => { cond ? pass++ : fail++; console.log(`${cond ? 'ok  ' : 'FAIL'}  ${label}`); };
const eq = (got, want, label) => ok(JSON.stringify(got) === JSON.stringify(want), `${label}${JSON.stringify(got) === JSON.stringify(want) ? '' : `  (được ${JSON.stringify(got)}, cần ${JSON.stringify(want)})`}`);
const fails = async (fn, status, label, pat) => {
  try { await fn(); ok(false, `${label} (lẽ ra phải lỗi ${status})`); }
  catch (raw) { const e = toHttpError(raw); ok(e.status === status && (!pat || pat.test(e.message)), `${label} -> ${e.status} ${e.message}`.slice(0, 150)); }
};

console.log('=== JWT');
const tok = signToken({ sub: 'abc' }, config.jwtSecret, 60, 1000);
eq(verifyToken(tok, config.jwtSecret, 1001)?.sub, 'abc', 'token đúng được chấp nhận');
eq(verifyToken(tok, config.jwtSecret, 1100), null, 'token hết hạn bị từ chối');
eq(verifyToken(tok.slice(0, -2) + 'xx', config.jwtSecret, 1001), null, 'token sai chữ ký bị từ chối');
eq(verifyToken(tok, 'khac'.repeat(10), 1001), null, 'token ký bằng khóa khác bị từ chối');
const [hd, bd] = tok.split('.');
eq(verifyToken(`${hd}.${Buffer.from(JSON.stringify({ sub: 'abc', exp: 9e9 })).toString('base64url')}.${tok.split('.')[2]}`, config.jwtSecret, 1001), null, 'sửa payload bị từ chối');

console.log('=== Đăng nhập');
await fails(() => h.login({ email: 'chu@x.vn', password: 'sai' }, '1.1.1.1'), 401, 'sai mật khẩu');
await fails(() => h.login({ email: 'khong@x.vn', password: 'matkhau123' }, '1.1.1.1'), 401, 'email không tồn tại');
const login = await h.login({ email: ' CHU@x.vn ', password: 'matkhau123' }, '1.1.1.1');
eq([login.user.role, login.user.name, login.user.email], ['owner', 'Chủ', 'chu@x.vn'], 'đăng nhập đúng (email không phân biệt hoa thường)');
ok(!!verifyToken(login.token, config.jwtSecret), 'token cấp ra hợp lệ');
for (let i = 0; i < 8; i++) await h.login({ email: 'chu@x.vn', password: 'sai' }, '9.9.9.9').catch(() => {});
await fails(() => h.login({ email: 'chu@x.vn', password: 'matkhau123' }, '9.9.9.9'), 429, 'khóa sau 8 lần sai (cùng IP)');
ok((await h.login({ email: 'chu@x.vn', password: 'matkhau123' }, '2.2.2.2')).token.length > 20, 'IP khác không bị khóa');
clock += 16 * 60 * 1000;
ok((await h.login({ email: 'chu@x.vn', password: 'matkhau123' }, '9.9.9.9')).token.length > 20, 'hết hạn khóa sau 15 phút');

console.log('=== Tạo tài khoản');
const owner = await h.loadUser('00000000-0000-0000-0000-00000000000a');
const mk = (email, role, extra = {}) => h.createUser(owner, { email, password: 'matkhau123', role, ...extra });
const manager = (await mk('ql@x.vn', 'manager', { full_name: 'Quản lý' })).id;
const store = (await mk('kho@x.vn', 'storekeeper', { full_name: 'Thủ kho' })).id;
const acct = (await mk('kt@x.vn', 'accountant', { full_name: 'Kế toán' })).id;
const leaderMay = (await mk('tt@x.vn', 'leader', { employee_id: 1 })).id;
const leaderCat = (await mk('tc@x.vn', 'leader', { employee_id: 3 })).id;
const worker = (await mk('nv@x.vn', 'worker', { employee_id: 2 })).id;
const U = async id => h.loadUser(id);
const [uMgr, uStore, uAcct, uLead, uLeadCat, uWorker] = await Promise.all([manager, store, acct, leaderMay, leaderCat, worker].map(U));
eq([uLead.zoneId, uWorker.employeeId, uWorker.name], [2, 2, 'Cúc'], 'hồ sơ lấy khu và tên từ nhân viên');
await fails(() => mk('ql@x.vn', 'manager', { full_name: 'Trùng' }), 409, 'email trùng', /Email/);
await fails(() => mk('a@x.vn', 'leader', { full_name: 'Thiếu NV' }), 400, 'tổ trưởng phải liên kết nhân viên');
await fails(() => mk('b@x.vn', 'manager'), 400, 'thiếu họ tên');
await fails(() => mk('c@x.vn', 'hacker', { full_name: 'X' }), 400, 'vai trò lạ');
await fails(() => h.createUser(owner, { email: 'd@x.vn', password: 'ngan', role: 'manager', full_name: 'X' }), 400, 'mật khẩu quá ngắn');
await fails(() => h.createUser(uMgr, { email: 'e@x.vn', password: 'matkhau123', role: 'manager', full_name: 'X' }), 403, 'quản lý không tạo được tài khoản');
eq((await h.login({ email: 'tt@x.vn', password: 'matkhau123' })).user.role, 'leader', 'tài khoản mới đăng nhập được');
await h.resetPassword(owner, manager, { password: 'matkhaumoi1' });
eq((await h.login({ email: 'ql@x.vn', password: 'matkhaumoi1' })).user.role, 'manager', 'đặt lại mật khẩu');
await fails(() => h.resetPassword(uMgr, store, { password: 'matkhaumoi1' }), 403, 'quản lý không đặt lại được mật khẩu người khác');
await h.changeOwnPassword(uStore, { password: 'doimatkhau1' });
eq((await h.login({ email: 'kho@x.vn', password: 'doimatkhau1' })).user.role, 'storekeeper', 'tự đổi mật khẩu');

console.log('=== Dữ liệu nền (chủ xưởng, quản lý)');
const ins = (u, t, values, extra = {}) => h.insert(u, t, { values, ...extra });
await ins(owner, 'products', [{ code: 'AO01', name: 'Áo sơ mi' }, { code: 'QU01', name: 'Quần' }]);
await ins(owner, 'piece_rates', { product_id: 1, rate: 3500, effective_from: '2026-01-01' });
await ins(owner, 'hourly_rates', [{ zone_id: 1, rate: 25000, overtime_factor: 1.5, effective_from: '2026-01-01' }, { zone_id: 4, rate: 24000, overtime_factor: 1.5, effective_from: '2026-01-01' }]);
const o = await ins(uMgr, 'production_orders', { code: 'L1', product_id: 1, quantity: 100, due_date: '2027-01-10' });
eq(typeof o.rows[0].quantity, 'number', 'số trả về là number, không phải chuỗi');
await fails(() => ins(uStore, 'production_orders', { code: 'L9', product_id: 1, quantity: 1, due_date: '2027-01-10' }), 403, 'thủ kho không tạo được lệnh');
await fails(() => ins(uMgr, 'piece_rates', { product_id: 2, rate: 1, effective_from: '2026-01-01' }), 403, 'quản lý không sửa đơn giá');
eq((await h.read(uMgr, 'piece_rates', {})).rows.length, 1, 'quản lý xem được đơn giá');

console.log('=== Phạm vi theo khu và theo nhân viên');
const log = await ins(uLead, 'production_logs', { order_id: 1, zone_id: 2, employee_id: 2, quantity: 10, log_date: '2027-01-05' });
eq(log.rows[0].unit_rate, 3500, 'đơn giá tự điền');
await fails(() => ins(uLead, 'production_logs', { order_id: 1, zone_id: 1, quantity: 10, log_date: '2027-01-05' }), 403, 'tổ trưởng May không ghi vào khu Cắt (máy chủ chặn)');
await fails(() => ins(uLead, 'production_logs', { order_id: 1, employee_id: 2, quantity: 10 }), 403, 'thiếu zone_id bị chặn');
await fails(() => ins(uLead, 'production_logs', { order_id: 1, zone_id: 2, employee_id: 2, quantity: 5, log_date: '2027-01-05' }), 409, 'ghi trùng ngày -> 409');
await ins(uLeadCat, 'production_logs', { order_id: 1, zone_id: 1, quantity: 70, log_date: '2027-01-05' });
eq((await h.read(uLead, 'production_logs', {})).rows.map(r => r.zone_id), [2], 'tổ trưởng May chỉ thấy khu May');
eq((await h.read(uLeadCat, 'production_logs', {})).rows.map(r => r.zone_id), [1], 'tổ trưởng Cắt chỉ thấy khu Cắt');
eq((await h.read(owner, 'production_logs', {})).rows.length, 2, 'chủ xưởng thấy hết');
eq((await h.read(uWorker, 'production_logs', {})).rows.map(r => r.employee_id), [2], 'nhân viên chỉ thấy dòng của mình');
await fails(() => ins(uWorker, 'production_logs', { order_id: 1, zone_id: 2, employee_id: 2, quantity: 1 }), 403, 'nhân viên không ghi sản lượng');
const upd = await h.update(uLead, 'production_logs', { values: { quantity: 12 }, filters: [['eq', 'id', 2]] });
eq(upd.rows.length, 0, 'tổ trưởng May sửa dòng của khu Cắt: 0 dòng (không lộ có tồn tại)');
eq((await h.update(uLead, 'production_logs', { values: { quantity: 12 }, filters: [['eq', 'id', 1]] })).rows[0].quantity, 12, 'tổ trưởng sửa dòng khu mình');
await fails(() => h.update(uLead, 'production_logs', { values: { zone_id: 1 }, filters: [['eq', 'id', 1]] }), 403, 'không chuyển dòng sang khu khác');
eq((await h.remove(uLeadCat, 'production_logs', { filters: [['eq', 'id', 1]] })).rows.length, 0, 'tổ trưởng Cắt không xóa được dòng khu May');
eq((await h.read(uWorker, 'employees', {})).rows.map(r => r.full_name), ['Cúc'], 'nhân viên chỉ thấy hồ sơ của mình');
eq((await h.read(uLead, 'employees', {})).rows.map(r => r.full_name).sort(), ['Bình', 'Cúc'], 'tổ trưởng May thấy nhân viên khu May');
eq((await h.read(uAcct, 'employees', {})).rows.length, 4, 'kế toán thấy mọi nhân viên');
eq((await h.read(uStore, 'employees', {})).rows.length, 0, 'thủ kho không có hồ sơ nhân viên: không thấy ai');

console.log('=== Lương');
await fails(() => ins(uMgr, 'payroll_periods', { month: '2027-01-01' }), 403, 'quản lý không tạo kỳ lương');
await ins(uAcct, 'payroll_periods', { month: '2027-01-01' });
await ins(uAcct, 'payroll_items', [{ period_id: 1, employee_id: 2, piece_amount: 42000, hourly_amount: 0 }]);
await ins(uAcct, 'payroll_items', [{ period_id: 1, employee_id: 2, piece_amount: 50000, hourly_amount: 0 }], { onConflict: 'period_id,employee_id' });
eq((await h.read(uAcct, 'payroll_items', {})).rows.map(r => r.piece_amount), [50000], 'upsert cập nhật, không nhân đôi dòng');
eq((await h.read(uWorker, 'payroll_items', {})).rows.length, 0, 'nhân viên không thấy lương của kỳ đang mở');
eq((await h.read(uWorker, 'payroll_periods', {})).rows.length, 0, 'nhân viên không thấy kỳ đang mở');
await fails(() => h.update(uAcct, 'payroll_periods', { values: { status: 'closed' }, filters: [['eq', 'id', 1]] }), 403, 'kế toán không chốt kỳ');
await h.update(owner, 'payroll_periods', { values: { status: 'closed' }, filters: [['eq', 'id', 1]] });
const mine = await h.read(uWorker, 'payroll_items', { select: '*, payroll_periods(month, status)' });
eq(mine.rows.map(r => [r.piece_amount, r.payroll_periods.status]), [[50000, 'closed']], 'nhân viên thấy lương của mình sau khi chốt, kèm kỳ nhúng');
await fails(() => h.update(uAcct, 'payroll_items', { values: { bonus: 1 }, filters: [['eq', 'id', 1]] }), 400, 'kỳ đã chốt: trigger khóa sửa', /chốt|khóa|closed/i);

console.log('=== Truy vấn: nhúng, lọc, sắp xếp');
const emb = await h.read(owner, 'production_logs', { select: '*, production_orders(code), zones(name)', order: [['zone_id', 'desc']] });
eq(emb.rows.map(r => [r.production_orders.code, r.zones.name]), [['L1', 'May'], ['L1', 'Cắt']], 'nhúng 2 quan hệ + order desc');
const supplier = await ins(uStore, 'suppliers', { name: 'Nhà cung cấp thử' });
const accessory = await ins(uStore, 'accessories', { code: 'PL01', name: 'Chỉ', unit: 'cuộn' });
await ins(uStore, 'accessory_moves', {
  accessory_id: accessory.rows[0].id, kind: 'receipt', quantity: 5, move_date: '2026-12-10',
  order_id: o.rows[0].id, supplier_id: supplier.rows[0].id,
});
const accessoryMoves = await h.read(owner, 'accessory_moves', {
  select: '*, accessories(code, name, unit), production_orders(code), suppliers(name)',
  filters: [['gte', 'move_date', '2026-12-01'], ['lte', 'move_date', '2026-12-14']],
  order: [['move_date', 'desc'], ['id', 'desc']], offset: 0, limit: 1000,
});
eq(accessoryMoves.rows.map(r => [r.accessories.code, r.production_orders.code, r.suppliers.name]), [['PL01', 'L1', 'Nhà cung cấp thử']], 'lịch sử phụ liệu nhúng phụ liệu, lệnh và nhà cung cấp');
eq((await h.read(owner, 'production_logs', { select: 'id, quantity', filters: [['in', 'id', [1, 2]]], order: [['id', 'asc']], limit: 1 })).rows, [{ id: 1, quantity: 12 }], 'chọn cột, in, limit');
eq((await h.read(owner, 'production_logs', { filters: [['gte', 'log_date', '2027-01-05'], ['lt', 'log_date', '2027-01-06']] })).rows.length, 2, 'gte và lt theo ngày');
eq((await h.read(owner, 'production_logs', { filters: [['not', 'employee_id', 'is', null]] })).rows.length, 1, 'not is null');
eq((await h.read(owner, 'production_logs', { filters: [['eq', 'employee_id', null]] })).rows.length, 1, 'eq null thành is null');
const allIds = (await h.read(owner, 'production_logs', { order: [['id', 'asc']] })).rows.map(r => r.id);
eq((await h.read(owner, 'production_logs', { limit: 1, offset: 1, order: [['id', 'asc']] })).rows[0].id, allIds[1], 'offset');
eq((await h.read(owner, 'v_order_status', {})).rows[0].status, 'in_progress', 'đọc view');
ok((await h.read(owner, 'v_stock_balance', {})).rows.length === 0, 'view kho rỗng');

console.log('=== An toàn');
await fails(() => h.read(owner, 'credentials', {}), 403, 'không bảng nào lộ credentials');
await fails(() => h.read(owner, 'pg_user', {}), 403, 'bảng hệ thống bị chặn');
await fails(() => h.insert(owner, 'profiles', { values: { role: 'owner', full_name: 'Lậu' } }), 403, 'không tạo profile qua API dữ liệu');
ok(!JSON.stringify((await h.read(owner, 'profiles', {})).rows).includes('password'), 'profiles không có mật khẩu');
await fails(() => h.read(owner, 'products', { filters: [['eq', 'id; drop table products', 1]] }), 400, 'tên cột chèn SQL bị từ chối');
await fails(() => h.read(owner, 'products', { select: 'code, (select 1)' }), 400, 'select chèn SQL bị từ chối');
eq((await h.read(owner, 'products', { filters: [['eq', 'code', "x' or '1'='1"]] })).rows.length, 0, 'giá trị chèn SQL chỉ là chuỗi thường (không khớp dòng nào)');
await fails(() => h.read(owner, 'products', { order: [['code; --', 'asc']] }), 400, 'order chèn SQL bị từ chối');
await fails(() => h.read(owner, 'products', { select: 'code, nhamtable(x)' }), 400, 'nhúng quan hệ lạ bị từ chối');
await fails(() => h.update(owner, 'products', { values: { name: 'x' }, filters: [] }), 400, 'cập nhật không điều kiện bị từ chối');
await fails(() => h.remove(owner, 'products', { filters: [] }), 400, 'xóa không điều kiện bị từ chối');
await fails(() => h.update(owner, 'products', { values: { khong_co: 1 }, filters: [['eq', 'id', 1]] }), 400, 'cột không tồn tại');
await fails(() => h.read(owner, 'products', { filters: [['in', 'id', Array(1001).fill(1)]] }), 400, 'in quá 1000 giá trị');
await h.update(owner, 'profiles', { values: { is_active: false }, filters: [['eq', 'id', worker]] });
eq(await h.loadUser(worker), null, 'tài khoản bị khóa mất hiệu lực ngay');
await fails(() => h.login({ email: 'nv@x.vn', password: 'matkhau123' }), 401, 'tài khoản bị khóa không đăng nhập được');
await fails(() => h.update(owner, 'profiles', { values: { is_active: false }, filters: [['eq', 'id', owner.id]] }), 400, 'không khóa được chủ xưởng cuối cùng (trigger)', /ít nhất một chủ xưởng/);

console.log(`\n${pass} ok, ${fail} FAIL`);
process.exit(fail ? 1 : 0);
