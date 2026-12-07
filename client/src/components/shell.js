import { state } from '../hooks/state.js';
import { ROLES, NAV, NAV_GROUPS } from '../utils/constants.js';
import { esc, today, monthNow } from '../utils/format.js';
import { formHtml, bindForm, mountTable, openModal } from './ui.js';
import { icon } from './icons.js';
import { logoSvg } from './logo.js';
import { loadLookups } from '../services/lookups.js';
import { changePassword } from '../services/auth.js';
import { isDemo } from '../services/db.js';
import MODULES from '../pages/index.js';

let renderSeq = 0;
const COLLAPSE_KEY = 'qlxm.nav.collapsed';
const readCollapsed = () => { try { return new Set(JSON.parse(localStorage.getItem(COLLAPSE_KEY) || '[]')); } catch { return new Set(); } };
const saveCollapsed = set => { try { localStorage.setItem(COLLAPSE_KEY, JSON.stringify([...set])); } catch { /* bỏ qua */ } };
// Mục dùng nhiều nhất hiện trên thanh dưới của điện thoại, theo thứ tự ưu tiên của từng vai trò.
const BAR_ORDER = ['dashboard', 'myPay', 'logs', 'scan', 'stock', 'attendance', 'payroll', 'orders', 'bundles'];

export function renderShell(onLogout) {
  const allowed = new Set(NAV[state.role]);
  const collapsed = readCollapsed();
  const button = key => `<button data-tab="${key}">${icon(key)}<span>${MODULES[key].title}</span></button>`;
  const tabs = NAV_GROUPS
    .map(g => ({ ...g, keys: g.keys.filter(k => allowed.has(k)) }))
    .filter(g => g.keys.length)
    .map(g => g.label
      ? `<div class="nav-group" data-group="${esc(g.label)}"><button type="button" class="nav-label" aria-expanded="true">${icon('chevron', 'ico chev')}<span>${g.label}</span></button><div class="nav-items">${g.keys.map(button).join('')}</div></div>`
      : `<div class="nav-group"><div class="nav-items">${g.keys.map(button).join('')}</div></div>`)
    .join('');
  const barKeys = BAR_ORDER.filter(k => allowed.has(k)).slice(0, 4);
  const bar = barKeys.map(key => `<button data-tab="${key}">${icon(key)}<span>${MODULES[key].title}</span></button>`).join('')
    + `<button type="button" id="nav-more" aria-expanded="false">${icon('menu')}<span>Menu</span></button>`;
  const initials = (state.name || '?').trim().split(/\s+/).slice(-1)[0][0]?.toUpperCase() ?? '?';

  document.getElementById('app').innerHTML = `
    <div class="layout">
      <aside class="sidebar no-print">
        <div class="brand">${logoSvg(32)}<div class="brand-text"><strong>QLXM</strong><span>${isDemo() ? 'Bản demo' : 'Quản lý xưởng may'}</span></div></div>
        <nav>${tabs}</nav>
        <details class="account">
          <summary><span class="avatar">${esc(initials)}</span><span class="who"><span class="who-name">${esc(state.name)}</span><span class="muted">${ROLES[state.role]}</span></span>${icon('chevron', 'ico chev')}</summary>
          <div class="account-links">
            <button class="link" id="password">Đổi mật khẩu</button>
            <button class="link" id="logout">Đăng xuất</button>
            ${isDemo() ? '<p class="muted">Dữ liệu mẫu, không được lưu</p>' : ''}
          </div>
        </details>
      </aside>
      <main class="content-area">
        <div class="page-title"><h1 id="title"></h1></div>
        <div id="content"></div>
      </main>
      <nav class="tabbar no-print" aria-label="Menu nhanh">${bar}</nav>
    </div>`;

  document.getElementById('logout').addEventListener('click', onLogout);
  document.getElementById('password').addEventListener('click', () => openModal({
    title: 'Đổi mật khẩu',
    fields: [
      { key: 'password', label: 'Mật khẩu mới (tối thiểu 8 ký tự)', type: 'password', required: true },
      { key: 'confirm', label: 'Nhập lại mật khẩu mới', type: 'password', required: true },
    ],
    onSubmit: async ({ password, confirm }) => {
      if (password !== confirm) throw new Error('Hai mật khẩu không khớp');
      await changePassword(password);
    },
  }));
  document.querySelectorAll('button[data-tab]').forEach(button => {
    button.addEventListener('click', () => { document.body.classList.remove('nav-open'); openTab(button.dataset.tab); });
  });
  document.querySelectorAll('.nav-group[data-group]').forEach(group => {
    const set = (open) => {
      group.classList.toggle('collapsed', !open);
      group.querySelector('.nav-label').setAttribute('aria-expanded', String(open));
    };
    set(!collapsed.has(group.dataset.group));
    group.querySelector('.nav-label').addEventListener('click', () => {
      const open = group.classList.contains('collapsed');
      set(open);
      open ? collapsed.delete(group.dataset.group) : collapsed.add(group.dataset.group);
      saveCollapsed(collapsed);
    });
  });
  const more = document.getElementById('nav-more');
  more.addEventListener('click', () => {
    const open = document.body.classList.toggle('nav-open');
    more.setAttribute('aria-expanded', String(open));
  });
  openTab(state.tab);
}

function openTab(key) {
  state.tab = key;
  document.querySelectorAll('button[data-tab]').forEach(button => {
    button.classList.toggle('active', button.dataset.tab === key);
    if (button.dataset.tab === key) button.setAttribute('aria-current', 'page'); else button.removeAttribute('aria-current');
  });
  // Mở nhóm chứa mục đang chọn nếu nhóm đang thu gọn
  document.querySelector(`.nav-group.collapsed [data-tab="${key}"]`)?.closest('.nav-group').querySelector('.nav-label').click();
  renderContent();
}

function ctxFor(key, module) {
  state.ctx[key] ??= module.range === 'month'
    ? { month: monthNow() }
    : module.range === 'date' ? { from: `${monthNow()}-01`, to: today() } : {};
  return state.ctx[key];
}

function toolbarHtml(module, ctx) {
  if (module.range === 'month') {
    return `<div class="toolbar range no-print"><label class="inline">Tháng<input type="month" name="month" value="${ctx.month}"></label></div>`;
  }
  if (module.range === 'date') {
    return `<div class="toolbar range no-print">
      <label class="inline">Từ ngày<input type="date" name="from" value="${ctx.from}"></label>
      <label class="inline">Đến ngày<input type="date" name="to" value="${ctx.to}"></label></div>`;
  }
  return '';
}

async function renderContent() {
  const seq = ++renderSeq;
  const module = MODULES[state.tab];
  const content = document.getElementById('content');
  document.getElementById('title').textContent = module.title;
  content.innerHTML = '<p class="muted">Đang tải...</p>';

  const ctx = ctxFor(state.tab, module);
  const refresh = async () => {
    await loadLookups();   // danh sách chọn có thể đã đổi sau khi lưu
    await renderContent();
  };

  try {
    const forms = (module.forms?.() ?? []).filter(f => (f.roles ?? module.writeRoles ?? []).includes(state.role));
    const result = module.render ? null : await module.load(ctx);
    if (seq !== renderSeq) return;   // người dùng đã chuyển tab trong lúc tải

    content.innerHTML = `${forms.map((f, i) => formHtml(f, i, i === 0)).join('')}
      ${toolbarHtml(module, ctx)}
      ${result?.error ? `<p class="danger">${esc(result.error)}</p>` : ''}
      ${module.hint ? `<p class="hint">${module.hint}</p>` : ''}
      <div id="module-body"></div>`;

    forms.forEach((form, index) => bindForm(form, index, refresh));
    content.querySelectorAll('.range input').forEach(input => {
      input.addEventListener('change', () => {
        Object.assign(ctx, { [input.name]: input.value });
        if (module.range === 'date' && ctx.from > ctx.to) return;
        renderContent();
      });
    });

    const host = document.getElementById('module-body');
    if (module.render) {
      await module.render(host, ctx, refresh);
    } else {
      host.dataset.table = '1';
      mountTable(host, {
        columns: result.columns,
        rows: result.rows,
        footer: result.footer,
        filters: result.filters ?? module.filters,
        exportName: module.exportName,
        actions: module.rowActions && (row => module.rowActions(row)),
        onAction: (key, row) => module.onRowAction(key, row, refresh),
      });
      // Gộp ô chọn ngày/tháng vào cùng hàng với ô tìm kiếm và bộ lọc
      const range = content.querySelector(':scope > .toolbar.range');
      const bar = host.querySelector('.toolbar');
      if (range && bar) { bar.prepend(...range.children); range.remove(); }
    }
  } catch (err) {
    if (seq === renderSeq) content.innerHTML = `<p class="danger">${esc(err.message || 'Có lỗi xảy ra')}</p>`;
  }
}
