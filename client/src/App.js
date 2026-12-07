// Gốc ứng dụng: quyết định hiện màn đăng nhập hay giao diện chính theo phiên hiện tại.
import { state } from './hooks/state.js';
import { NAV } from './utils/constants.js';
import { currentUser, loadProfile, signOut } from './services/auth.js';
import { loadLookups } from './services/lookups.js';
import { renderLogin } from './pages/login.js';
import { renderShell } from './components/shell.js';

export async function start() {
  let user;
  try {
    user = await currentUser();
  } catch (err) {
    return renderLogin(err.message, start);
  }
  if (!user) return renderLogin('', start);

  let profile;
  try {
    profile = await loadProfile(user);
  } catch (err) {
    await signOut();
    return renderLogin('Không đọc được hồ sơ: ' + err.message, start);
  }

  if (!profile) {
    await signOut();
    return renderLogin('Tài khoản chưa được cấp quyền hoặc đã bị khóa. Hãy nhờ chủ xưởng kiểm tra trong mục Tài khoản.', start);
  }

  Object.assign(state, profile, { userId: user.id, tab: NAV[profile.role][0] });
  await loadLookups();
  renderShell(async () => {
    await signOut();
    start();
  });
}

// Phiên hết hạn hoặc tài khoản bị khóa giữa chừng: máy chủ trả 401, quay về màn đăng nhập.
window.addEventListener('qlxm:signed-out', event => renderLogin(event.detail || 'Phiên đăng nhập đã hết hạn', start));
