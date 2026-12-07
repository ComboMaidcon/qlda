import { signIn } from '../services/auth.js';
import { logoSvg } from '../components/logo.js';
import { esc } from '../utils/format.js';
import { DEMO_ACCOUNT } from '../config.js';
import { DEMO_ROLES } from '../utils/constants.js';

export function renderLogin(message, onSuccess) {
  document.getElementById('app').innerHTML = `
    <form class="login panel" id="login-form">
      <div class="login-brand">${logoSvg(40)}<h1>QLXM</h1></div>
      <p class="muted">Đăng nhập hệ thống quản lý xưởng may</p>
      ${message ? `<p class="danger">${esc(message)}</p>` : ''}
      <label>Email<input name="email" type="email" required></label>
      <label>Mật khẩu<input name="password" type="password" required></label>
      ${DEMO_ACCOUNT.enabled ? `
        <label>Vai trò (chỉ áp dụng cho tài khoản thử)
          <select name="demoRole">${DEMO_ROLES.map(r => `<option value="${r.key}">${r.label}</option>`).join('')}</select>
        </label>` : ''}
      <button type="submit">Đăng nhập</button>
      ${DEMO_ACCOUNT.enabled ? `<p class="muted">Tài khoản thử (không cần database): ${DEMO_ACCOUNT.email} / ${DEMO_ACCOUNT.password}</p>` : ''}
    </form>`;

  document.getElementById('login-form').addEventListener('submit', async event => {
    event.preventDefault();
    const form = new FormData(event.target);
    try {
      const ok = await signIn(form.get('email'), form.get('password'), form.get('demoRole') ?? 'owner');
      if (ok) onSuccess();
      else renderLogin('Sai email hoặc mật khẩu', onSuccess);
    } catch (error) {
      renderLogin(error.message, onSuccess);
    }
  });
}
