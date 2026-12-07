import { signToken } from '../utils/jwt.js';
import { HttpError } from '../utils/errors.js';
import { rowsOf } from '../models/db.js';
import { validateLogin, validatePassword } from '../validators/auth.js';

const MAX_FAILS = 8;
const LOCK_MS = 15 * 60 * 1000;

const PROFILE_SQL = `select jsonb_build_object('id', p.id, 'role', p.role, 'isActive', p.is_active, 'employeeId', p.employee_id,
    'name', coalesce(p.full_name, e.full_name), 'zoneId', e.zone_id, 'email', c.email) as r
  from profiles p left join employees e on e.id = p.employee_id left join credentials c on c.profile_id = p.id
  where p.id = $1`;

export function createAuthService({ db, config, now = () => Date.now() }) {
  const fails = new Map();   // "ip|email" -> { count, until }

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

  async function login(body, ip = '') {
    const { email, password } = validateLogin(body);
    const key = `${ip}|${email}`;
    checkLock(key);
    const rows = await db.asOwner(c => rowsOf(c,
      `select to_jsonb(x) as r from (select c.profile_id as id from credentials c join profiles p on p.id = c.profile_id
        where c.email = $1 and c.password_hash = crypt($2, c.password_hash) and p.is_active) x`,
      [email, password]));
    if (!rows.length) {
      recordFail(key);
      throw new HttpError(401, 'Email hoặc mật khẩu không đúng', 'BAD_LOGIN');
    }
    fails.delete(key);
    const token = signToken({ sub: rows[0].id }, config.jwtSecret, config.tokenTtlSeconds);
    return { token, user: await loadUser(rows[0].id) };
  }

  async function changeOwnPassword(user, { password } = {}) {
    const valid = validatePassword(password);
    await db.asOwner(c => c.query(
      'update credentials set password_hash = crypt($2, gen_salt(\'bf\', 10)), updated_at = now() where profile_id = $1',
      [user.id, valid]));
    return { ok: true };
  }

  return { loadUser, login, changeOwnPassword };
}
