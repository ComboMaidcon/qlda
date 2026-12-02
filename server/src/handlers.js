// Toàn bộ logic yêu cầu, không phụ thuộc Express, để kiểm thử trực tiếp. Mỗi hàm nhận ngữ cảnh đã xác thực.
import { signToken } from './jwt.js';
import { HttpError, badRequest } from './errors.js';
import { rowsOf } from './db.js';
import { ROLES, ruleFor, violatesScope } from './permissions.js';
import { buildSelect, buildInsert, buildUpdate, buildDelete } from './query.js';

const FORBIDDEN = new HttpError(403, 'Bạn không có quyền thực hiện thao tác này.', '42501');
const MIN_PASSWORD = 8;
const MAX_FAILS = 8;
const LOCK_MS = 15 * 60 * 1000;

export function createHandlers({ db, meta, config, now = () => Date.now() }) {
  const fails = new Map();   // "ip|email" -> { count, until }

  const PROFILE_SQL = `select jsonb_build_object('id', p.id, 'role', p.role, 'isActive', p.is_active, 'employeeId', p.employee_id,
      'name', coalesce(p.full_name, e.full_name), 'zoneId', e.zone_id, 'email', c.email) as r
    from profiles p left join employees e on e.id = p.employee_id left join credentials c on c.profile_id = p.id
    where p.id = $1`;

  // Hồ sơ hiện tại nạp từ database ở MỖI yêu cầu: khóa tài khoản hay đổi vai trò có hiệu lực ngay.
  async function loadUser(userId) {
    const rows = await db.asOwner(c => rowsOf(c, PROFILE_SQL, [userId]));
    const user = rows[0];
    return user && user.isActive ? user : null;
  }

  function checkLock(key) {
    const entry = fails.get(key);
    if (entry && entry.count >= MAX_FAILS && entry.until > now()) {
      throw new HttpError(429, 'Đăng nhập sai quá nhiều lần, hãy thử lại sau 15 phút.', 'RATE_LIMIT');
    }
  }
  function recordFail(key) {
    const entry = fails.get(key);
    const fresh = !entry || entry.until <= now();
    fails.set(key, { count: fresh ? 1 : entry.count + 1, until: now() + LOCK_MS });
  }

  return {
    loadUser,

    async login({ email, password }, ip = '') {
      const mail = String(email ?? '').trim().toLowerCase();
      const key = `${ip}|${mail}`;
      checkLock(key);
      const rows = await db.asOwner(c => rowsOf(c,
        `select to_jsonb(x) as r from (select c.profile_id as id from credentials c join profiles p on p.id = c.profile_id
          where c.email = $1 and c.password_hash = crypt($2, c.password_hash) and p.is_active) x`,
        [mail, String(password ?? '')]));
      if (!rows.length) {
        recordFail(key);
        throw new HttpError(401, 'Email hoặc mật khẩu không đúng', 'BAD_LOGIN');
      }
      fails.delete(key);
      const token = signToken({ sub: rows[0].id }, config.jwtSecret, config.tokenTtlSeconds);
      return { token, user: await loadUser(rows[0].id) };
    },

    async changeOwnPassword(user, { password }) {
      if (String(password ?? '').length < MIN_PASSWORD) throw badRequest(`Mật khẩu tối thiểu ${MIN_PASSWORD} ký tự`);
      await db.asOwner(c => c.query(
        'update credentials set password_hash = crypt($2, gen_salt(\'bf\', 10)), updated_at = now() where profile_id = $1',
        [user.id, password]));
      return { ok: true };
    },

    // Chủ xưởng tạo tài khoản (thay cho Edge Function manage-user)
    async createUser(user, body) {
      if (user.role !== 'owner') throw new HttpError(403, 'Chỉ chủ xưởng được quản lý tài khoản', '42501');
      const email = String(body.email ?? '').trim().toLowerCase();
      const employeeId = body.employee_id ?? null;
      const fullName = employeeId ? null : String(body.full_name ?? '').trim() || null;
      if (!email.includes('@')) throw badRequest('Email không hợp lệ');
      if (!employeeId && !fullName) throw badRequest('Nhập họ tên hoặc liên kết với một nhân viên');
      if (String(body.password ?? '').length < MIN_PASSWORD) throw badRequest(`Mật khẩu tối thiểu ${MIN_PASSWORD} ký tự`);
      if (!ROLES.includes(body.role)) throw badRequest('Vai trò không hợp lệ');
      if ((body.role === 'leader' || body.role === 'worker') && !employeeId) {
        throw badRequest('Tổ trưởng và nhân viên phải liên kết với một hồ sơ nhân viên');
      }
      try {
        const rows = await db.asOwner(async c => {
          const created = await rowsOf(c,
            `insert into profiles (role, full_name, employee_id) values ($1, $2, $3) returning to_jsonb(profiles.*) as r`,
            [body.role, fullName, employeeId]);
          await c.query(
            `insert into credentials (profile_id, email, password_hash) values ($1, $2, crypt($3, gen_salt('bf', 10)))`,
            [created[0].id, email, body.password]);
          return created;
        }, user.id);
        return { ok: true, id: rows[0].id };
      } catch (error) {
        if (error.code === '23505' && /credentials_email_key/.test(error.message)) throw new HttpError(409, 'Email này đã có tài khoản', '23505');
        throw error;
      }
    },

    async resetPassword(user, targetId, { password }) {
      if (user.role !== 'owner') throw new HttpError(403, 'Chỉ chủ xưởng được quản lý tài khoản', '42501');
      if (String(password ?? '').length < MIN_PASSWORD) throw badRequest(`Mật khẩu tối thiểu ${MIN_PASSWORD} ký tự`);
      const updated = await db.asOwner(c => rowsOf(c,
        `update credentials set password_hash = crypt($2, gen_salt('bf', 10)), updated_at = now() where profile_id = $1
         returning jsonb_build_object('id', profile_id) as r`,
        [targetId, password]));
      if (!updated.length) throw new HttpError(404, 'Không tìm thấy tài khoản', 'NOT_FOUND');
      return { ok: true };
    },

    // ----- Dữ liệu: đọc, thêm, sửa, xóa theo bảng -----
    async read(user, table, spec = {}) {
      const scope = ruleFor(table, 'read', user);
      if (!scope) throw FORBIDDEN;
      const { text, values } = buildSelect(table, spec, meta, scope);
      const rows = await db.asUser(user.id, c => rowsOf(c, text, values));
      return { rows };
    },

    async insert(user, table, body = {}) {
      const scope = ruleFor(table, 'insert', user);
      if (!scope) throw FORBIDDEN;
      const list = Array.isArray(body.values) ? body.values : [body.values];
      if (list.some(row => row && typeof row === 'object' && violatesScope(scope, row, { requirePresent: true }))) throw FORBIDDEN;
      if (body.onConflict && !ruleFor(table, 'update', user)) throw FORBIDDEN;
      const { text, values } = buildInsert(table, body.values, meta, { onConflict: body.onConflict });
      return { rows: await db.asUser(user.id, c => rowsOf(c, text, values)) };
    },

    async update(user, table, body = {}) {
      const scope = ruleFor(table, 'update', user);
      if (!scope) throw FORBIDDEN;
      if (violatesScope(scope, body.values ?? {}, { requirePresent: false })) throw FORBIDDEN;
      const { text, values } = buildUpdate(table, body.values, body.filters, meta, scope);
      return { rows: await db.asUser(user.id, c => rowsOf(c, text, values)) };
    },

    async remove(user, table, body = {}) {
      const scope = ruleFor(table, 'delete', user);
      if (!scope) throw FORBIDDEN;
      const { text, values } = buildDelete(table, body.filters, meta, scope);
      return { rows: await db.asUser(user.id, c => rowsOf(c, text, values)) };
    },
  };
}
