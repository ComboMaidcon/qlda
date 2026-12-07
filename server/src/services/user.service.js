import { HttpError } from '../utils/errors.js';
import { rowsOf } from '../models/db.js';
import { validateNewUser } from '../validators/user.js';
import { validatePassword } from '../validators/auth.js';

const OWNER_ONLY = () => new HttpError(403, 'Chỉ chủ xưởng được quản lý tài khoản', '42501');

export function createUserService({ db }) {
  // Chủ xưởng tạo tài khoản
  async function createUser(user, body) {
    if (user.role !== 'owner') throw OWNER_ONLY();
    const { email, employeeId, fullName, password, role } = validateNewUser(body);
    try {
      const rows = await db.asOwner(async c => {
        const created = await rowsOf(c,
          `insert into profiles (role, full_name, employee_id) values ($1, $2, $3) returning to_jsonb(profiles.*) as r`,
          [role, fullName, employeeId]);
        await c.query(
          `insert into credentials (profile_id, email, password_hash) values ($1, $2, crypt($3, gen_salt('bf', 10)))`,
          [created[0].id, email, password]);
        return created;
      }, user.id);
      return { ok: true, id: rows[0].id };
    } catch (error) {
      if (error.code === '23505' && /credentials_email_key/.test(error.message)) throw new HttpError(409, 'Email này đã có tài khoản', '23505');
      throw error;
    }
  }

  async function resetPassword(user, targetId, { password } = {}) {
    if (user.role !== 'owner') throw OWNER_ONLY();
    const valid = validatePassword(password);
    const updated = await db.asOwner(c => rowsOf(c,
      `update credentials set password_hash = crypt($2, gen_salt('bf', 10)), updated_at = now() where profile_id = $1
       returning jsonb_build_object('id', profile_id) as r`,
      [targetId, valid]));
    if (!updated.length) throw new HttpError(404, 'Không tìm thấy tài khoản', 'NOT_FOUND');
    return { ok: true };
  }

  return { createUser, resetPassword };
}
