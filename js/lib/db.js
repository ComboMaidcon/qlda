import { API_URL } from '../config.js';
import { createDemoClient } from '../demo/client.js';

// ----- Phiên đăng nhập: token JWT do máy chủ cấp, giữ trong localStorage (có thể bị chặn nên luôn bọc try/catch) -----
const TOKEN_KEY = 'qlxm.token';
export const getToken = () => { try { return localStorage.getItem(TOKEN_KEY); } catch { return null; } };
export const setToken = token => {
  try { token ? localStorage.setItem(TOKEN_KEY, token) : localStorage.removeItem(TOKEN_KEY); } catch { /* bỏ qua */ }
};

let demo = null;
let demoRole = null;
export const isDemo = () => demo !== null;
export const getDemoRole = () => demoRole;
export const startDemo = role => { demo = createDemoClient(); demoRole = role; };
export const stopDemo = () => { demo = null; demoRole = null; };

// Gọi máy chủ. Luôn trả về { data, error }, không ném lỗi, để giữ cách dùng cũ của các module.
export async function request(method, path, { query, body, raw, contentType } = {}) {
  const headers = {};
  const token = getToken();
  if (token) headers.Authorization = `Bearer ${token}`;
  if (body !== undefined && !raw) headers['Content-Type'] = 'application/json';
  if (contentType) headers['Content-Type'] = contentType;
  const url = `${API_URL}${path}${query ? `?q=${encodeURIComponent(JSON.stringify(query))}` : ''}`;
  let response;
  try {
    response = await fetch(url, { method, headers, body: body === undefined ? undefined : raw ? body : JSON.stringify(body) });
  } catch {
    return { data: null, error: { code: 'NETWORK', message: 'Không kết nối được máy chủ. Hãy kiểm tra mạng hoặc máy chủ QLXM đã chạy chưa.' } };
  }
  const payload = await response.json().catch(() => ({}));
  if (!response.ok) {
    const error = { status: response.status, ...(payload.error ?? { message: `Lỗi ${response.status}` }) };
    // Phiên hết hạn hoặc tài khoản bị khóa: về màn đăng nhập (trừ chính yêu cầu đăng nhập)
    if (response.status === 401 && !path.startsWith('/api/auth/login')) {
      setToken(null);
      window.dispatchEvent(new CustomEvent('qlxm:signed-out', { detail: error.message }));
    }
    return { data: null, error };
  }
  return { data: payload, error: null };
}

// Cú pháp truy vấn from/select/eq/order... gửi tới máy chủ Express.
class Query {
  constructor(table) {
    this.table = table;
    this.op = 'select';
    this.spec = { select: '*', filters: [], order: [] };
    this.values = null;
    this.opts = {};
    this.mode = null;          // 'single' | 'maybe'
    this.returning = false;    // insert/update/delete có .select() thì trả dòng về
  }
  select(columns = '*') { this.spec.select = columns; if (this.op !== 'select') this.returning = true; return this; }
  insert(values) { this.op = 'insert'; this.values = values; return this; }
  upsert(values, opts = {}) { this.op = 'insert'; this.values = values; this.opts = opts; return this; }
  update(values) { this.op = 'update'; this.values = values; return this; }
  delete() { this.op = 'delete'; return this; }
  eq(c, v) { this.spec.filters.push(['eq', c, v]); return this; }
  neq(c, v) { this.spec.filters.push(['neq', c, v]); return this; }
  gt(c, v) { this.spec.filters.push(['gt', c, v]); return this; }
  gte(c, v) { this.spec.filters.push(['gte', c, v]); return this; }
  lt(c, v) { this.spec.filters.push(['lt', c, v]); return this; }
  lte(c, v) { this.spec.filters.push(['lte', c, v]); return this; }
  in(c, list) { this.spec.filters.push(['in', c, list]); return this; }
  is(c, v) { this.spec.filters.push(['is', c, v]); return this; }
  not(c, op = 'is', v = null) { this.spec.filters.push(['not', c, op, v]); return this; }
  order(c, { ascending = true } = {}) { this.spec.order.push([c, ascending ? 'asc' : 'desc']); return this; }
  limit(n) { this.spec.limit = n; return this; }
  range(from, to) { this.spec.offset = from; this.spec.limit = to - from + 1; return this; }
  single() { this.mode = 'single'; return this; }
  maybeSingle() { this.mode = 'maybe'; return this; }

  then(resolve, reject) { return this.run().then(resolve, reject); }

  async run() {
    const path = `/api/data/${this.table}`;
    let result;
    if (this.op === 'select') {
      const spec = this.mode ? { ...this.spec, limit: 2 } : this.spec;
      result = await request('GET', path, { query: spec });
    } else if (this.op === 'insert') {
      result = await request('POST', path, { body: { values: this.values, onConflict: this.opts.onConflict } });
    } else if (this.op === 'update') {
      result = await request('PATCH', path, { query: { filters: this.spec.filters }, body: { values: this.values } });
    } else {
      result = await request('DELETE', path, { query: { filters: this.spec.filters } });
    }
    if (result.error) return { data: null, error: result.error };
    const rows = result.data.rows ?? [];
    if (this.op !== 'select' && !this.returning) return { data: null, error: null };
    if (this.mode === 'single') {
      return rows.length === 1 ? { data: rows[0], error: null }
        : { data: null, error: { code: 'PGRST116', message: 'Không tìm thấy đúng một dòng dữ liệu' } };
    }
    if (this.mode === 'maybe') {
      return rows.length > 1 ? { data: null, error: { code: 'PGRST116', message: 'Có nhiều hơn một dòng dữ liệu' } }
        : { data: rows[0] ?? null, error: null };
    }
    return { data: rows, error: null };
  }
}

// Quản lý tài khoản (chỉ chủ xưởng).
async function manageUser(body = {}) {
  if (body.action === 'create') {
    const { action, ...rest } = body;   // eslint-disable-line no-unused-vars
    return request('POST', '/api/users', { body: rest });
  }
  if (body.action === 'reset_password') {
    return request('POST', `/api/users/${encodeURIComponent(body.user_id)}/password`, { body: { password: body.password } });
  }
  return { data: null, error: { message: 'Hành động không hợp lệ' } };
}

// Mọi truy vấn dữ liệu đi qua db: dùng dữ liệu mẫu khi ở chế độ demo, ngược lại gọi máy chủ.
export const db = {
  from: table => (demo ?? { from: t => new Query(t) }).from(table),
  functions: { invoke: (name, options) => (demo ? demo.invoke(name, options?.body) : manageUser(options?.body)) },
};

const FRIENDLY = {
  '23505': 'Dữ liệu bị trùng: bản ghi này đã tồn tại. Nếu cần đổi, hãy dùng nút Sửa.',
  '23503': 'Dữ liệu đang được dùng ở nơi khác nên không xóa hoặc sửa được.',
  '42501': 'Bạn không có quyền thực hiện thao tác này.',
};

// Chạy một truy vấn, ném lỗi (đã dịch sang tiếng Việt dễ hiểu) nếu có.
export async function run(query) {
  const { data, error } = await query;
  if (error) {
    let message = FRIENDLY[error.code] ?? error.message;
    if (/row-level security/i.test(error.message)) message = FRIENDLY['42501'];
    if (error.code === '23514') message = `Dữ liệu không hợp lệ (${error.message})`;
    throw Object.assign(new Error(message), { code: error.code });
  }
  return data;
}
