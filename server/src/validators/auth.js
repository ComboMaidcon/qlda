import { badRequest } from '../utils/errors.js';

export const MIN_PASSWORD = 8;

export function validatePassword(password) {
  if (String(password ?? '').length < MIN_PASSWORD) throw badRequest(`Mật khẩu tối thiểu ${MIN_PASSWORD} ký tự`);
  return String(password);
}

export function validateLogin({ email, password } = {}) {
  return { email: String(email ?? '').trim().toLowerCase(), password: String(password ?? '') };
}
