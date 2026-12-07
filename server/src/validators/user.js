import { badRequest } from '../utils/errors.js';
import { ROLES } from '../services/permissions.js';
import { validatePassword } from './auth.js';

// Kiểm tra dữ liệu tạo tài khoản, trả về giá trị đã chuẩn hóa.
export function validateNewUser(body = {}) {
  const email = String(body.email ?? '').trim().toLowerCase();
  const employeeId = body.employee_id ?? null;
  const fullName = employeeId ? null : String(body.full_name ?? '').trim() || null;
  if (!email.includes('@')) throw badRequest('Email không hợp lệ');
  if (!employeeId && !fullName) throw badRequest('Nhập họ tên hoặc liên kết với một nhân viên');
  const password = validatePassword(body.password);
  if (!ROLES.includes(body.role)) throw badRequest('Vai trò không hợp lệ');
  if ((body.role === 'leader' || body.role === 'worker') && !employeeId) {
    throw badRequest('Tổ trưởng và nhân viên phải liên kết với một hồ sơ nhân viên');
  }
  return { email, employeeId, fullName, password, role: body.role };
}
