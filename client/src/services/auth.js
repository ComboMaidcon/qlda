import { request, setToken, getToken, isDemo, startDemo, stopDemo, getDemoRole } from './db.js';
import { DEMO_ACCOUNT } from '../config.js';
import { DEMO_ROLES } from '../utils/constants.js';

// Hồ sơ của phiên hiện tại do máy chủ trả về (vai trò, khu, nhân viên); giữ lại để loadProfile dùng.
let sessionUser = null;

export async function currentUser() {
  if (isDemo()) return { id: 'demo', email: DEMO_ACCOUNT.email };
  if (!getToken()) return null;
  const { data, error } = await request('GET', '/api/auth/me');
  if (error) {
    if (error.status === 401) return null;
    throw new Error(error.message);   // mất mạng hoặc máy chủ lỗi: không coi là đã đăng xuất
  }
  sessionUser = data.user;
  return sessionUser;
}

// Trả về true nếu đăng nhập được, false nếu sai thông tin. Ném lỗi với thông báo rõ khi bị khóa tạm hoặc mất kết nối.
export async function signIn(email, password, demoRole = 'owner') {
  if (DEMO_ACCOUNT.enabled && email === DEMO_ACCOUNT.email && password === DEMO_ACCOUNT.password) {
    startDemo(demoRole);
    return true;
  }
  const { data, error } = await request('POST', '/api/auth/login', { body: { email, password } });
  if (error) {
    if (error.status === 401) return false;
    throw new Error(error.message);
  }
  setToken(data.token);
  sessionUser = data.user;
  return true;
}

export async function signOut() {
  sessionUser = null;
  if (isDemo()) stopDemo();
  setToken(null);
}

export async function changePassword(password) {
  if (isDemo()) return;   // demo không có tài khoản thật
  const { error } = await request('POST', '/api/auth/password', { body: { password } });
  if (error) throw new Error(error.message);
}

// Trả về null nếu tài khoản không còn hoạt động (máy chủ đã chặn ở currentUser).
export async function loadProfile(user) {
  if (isDemo()) {
    const demo = DEMO_ROLES.find(r => r.key === getDemoRole()) ?? DEMO_ROLES[0];
    return { role: demo.role, name: `Demo - ${demo.label}`, zoneId: demo.zoneId, employeeId: demo.employeeId ?? null };
  }
  const info = user ?? sessionUser;
  if (!info?.role) return null;
  return { role: info.role, name: info.name || info.email, zoneId: info.zoneId ?? null, employeeId: info.employeeId ?? null };
}
