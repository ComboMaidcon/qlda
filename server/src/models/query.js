// Dựng câu SQL an toàn từ yêu cầu của giao diện. Tên bảng, tên cột chỉ lấy từ danh sách có thật trong database;
// giá trị luôn đi qua tham số ($1, $2...), không bao giờ ghép vào câu lệnh.
import { badRequest } from '../utils/errors.js';

const IDENT = /^[a-z_][a-z0-9_]*$/;
const OPS = { eq: '=', neq: '<>', gt: '>', gte: '>=', lt: '<', lte: '<=' };
const MAX_LIMIT = 5000;
const MAX_ROWS_PER_INSERT = 500;
// Quan hệ nhiều-một mà giao diện được phép nhúng, ví dụ select('*, zones(name)')
const EMBED_FK = {
  zones: 'zone_id', employees: 'employee_id', products: 'product_id', production_orders: 'order_id',
  fabrics: 'fabric_id', accessories: 'accessory_id', suppliers: 'supplier_id', payroll_periods: 'period_id', bundles: 'bundle_id',
};

const quote = name => `"${name}"`;

function tableColumns(meta, table) {
  const cols = IDENT.test(table) ? meta.columns.get(table) : null;
  if (!cols) throw badRequest(`Không có dữ liệu "${table}"`);
  return cols;
}

function column(cols, name, table) {
  if (typeof name !== 'string' || !IDENT.test(name) || !cols.has(name)) throw badRequest(`Không có cột "${name}" trong ${table}`);
  return name;
}

// Chuỗi select kiểu "*, zones(name), employees(full_name, zone_id)" -> { star, cols, embeds }
export function parseSelect(text = '*') {
  const parts = [];
  let depth = 0;
  let current = '';
  for (const ch of String(text)) {
    if (ch === '(') depth++;
    if (ch === ')') depth--;
    if (ch === ',' && depth === 0) { parts.push(current.trim()); current = ''; } else current += ch;
  }
  if (current.trim()) parts.push(current.trim());
  if (depth !== 0) throw badRequest('Chuỗi select không hợp lệ');

  const out = { star: false, cols: [], embeds: [] };
  for (const part of parts) {
    const embed = /^([a-z_][a-z0-9_]*)\(([^()]*)\)$/.exec(part);
    if (part === '*') out.star = true;
    else if (embed) {
      const inner = embed[2].split(',').map(s => s.trim()).filter(Boolean);
      out.embeds.push({ name: embed[1], star: inner.length === 0 || inner.includes('*'), cols: inner.filter(c => c !== '*') });
    } else if (IDENT.test(part)) out.cols.push(part);
    else throw badRequest('Chuỗi select không hợp lệ');
  }
  if (!out.star && !out.cols.length && !out.embeds.length) out.star = true;
  return out;
}

class Params {
  constructor() { this.values = []; }
  add(value) { this.values.push(value); return `$${this.values.length}`; }
  // Điều kiện phạm vi dòng từ phân quyền: dấu ? lần lượt thành tham số
  fragment(sql, values) {
    let i = 0;
    return sql.replace(/\?/g, () => this.add(values[i++]));
  }
}

function buildWhere(filters, cols, table, params, scope) {
  const conds = [];
  for (const f of Array.isArray(filters) ? filters : []) {
    if (!Array.isArray(f)) throw badRequest('Bộ lọc không hợp lệ');
    const negate = f[0] === 'not';
    const [op, colName, value] = negate ? [f[2] ?? 'is', f[1], f[3] ?? null] : f;
    const col = `t.${quote(column(cols, colName, table))}`;
    let sql;
    if (op === 'is' || ((op === 'eq') && value === null)) {
      if (value !== null && typeof value !== 'boolean') throw badRequest('Bộ lọc is chỉ nhận null, true, false');
      sql = `${col} is ${value === null ? 'null' : value ? 'true' : 'false'}`;
    } else if (op === 'in') {
      if (!Array.isArray(value) || value.length > 1000) throw badRequest('Bộ lọc in cần danh sách tối đa 1000 giá trị');
      sql = `${col}::text = any(${params.add(value.map(String))}::text[])`;
    } else if (OPS[op]) {
      if (value === null || typeof value === 'object') throw badRequest('Giá trị lọc không hợp lệ');
      sql = `${col} ${OPS[op]} ${params.add(value)}`;
    } else throw badRequest(`Phép lọc "${op}" không được hỗ trợ`);
    conds.push(negate ? `not (${sql})` : sql);
  }
  if (scope?.sql) conds.push(`(${params.fragment(scope.sql, scope.params ?? [])})`);
  return conds.length ? ` where ${conds.join(' and ')}` : '';
}

export function buildSelect(table, spec, meta, scope) {
  const cols = tableColumns(meta, table);
  const params = new Params();
  const parsed = parseSelect(spec.select);
  const list = [];
  if (parsed.star) list.push('t.*');
  for (const c of parsed.cols) list.push(`t.${quote(column(cols, c, table))}`);
  for (const embed of parsed.embeds) {
    const fk = EMBED_FK[embed.name];
    if (!fk || !cols.has(fk)) throw badRequest(`Không nhúng được "${embed.name}" vào ${table}`);
    const target = tableColumns(meta, embed.name);
    const inner = embed.star ? 'e.*' : embed.cols.map(c => `e.${quote(column(target, c, embed.name))}`).join(', ');
    list.push(`(select to_jsonb(x) from (select ${inner} from ${quote(embed.name)} e where e."id" = t.${quote(fk)}) x) as ${quote(embed.name)}`);
  }
  const where = buildWhere(spec.filters, cols, table, params, scope);
  const order = (Array.isArray(spec.order) ? spec.order : []).map(([name, dir]) =>
    `t.${quote(column(cols, name, table))} ${String(dir).toLowerCase() === 'desc' ? 'desc' : 'asc'}`);
  // order by phụ theo id để phân trang ổn định
  if (order.length && cols.has('id') && !spec.order.some(([n]) => n === 'id')) order.push('t."id" asc');
  const limit = Math.min(Number.isInteger(spec.limit) ? spec.limit : MAX_LIMIT, MAX_LIMIT);
  const offset = Number.isInteger(spec.offset) && spec.offset > 0 ? spec.offset : 0;
  const text = `select to_jsonb(q) as r from (select ${list.join(', ')} from ${quote(table)} t${where}` +
    `${order.length ? ` order by ${order.join(', ')}` : ''} limit ${limit} offset ${offset}) q`;
  return { text, values: params.values };
}

export function buildInsert(table, rowsInput, meta, { onConflict } = {}) {
  const cols = tableColumns(meta, table);
  const rows = Array.isArray(rowsInput) ? rowsInput : [rowsInput];
  if (!rows.length || rows.length > MAX_ROWS_PER_INSERT) throw badRequest(`Mỗi lần thêm 1 đến ${MAX_ROWS_PER_INSERT} dòng`);
  const keys = [...new Set(rows.flatMap(r => {
    if (r === null || typeof r !== 'object' || Array.isArray(r)) throw badRequest('Dòng dữ liệu không hợp lệ');
    return Object.keys(r);
  }))];
  keys.forEach(k => column(cols, k, table));
  const params = new Params();
  const valueRows = rows.map(r => `(${keys.length ? keys.map(k => (k in r ? params.add(r[k]) : 'default')).join(', ') : ''})`);
  let text = keys.length
    ? `insert into ${quote(table)} (${keys.map(quote).join(', ')}) values ${valueRows.join(', ')}`
    : `insert into ${quote(table)} default values`;
  if (onConflict) {
    const target = String(onConflict).split(',').map(c => column(cols, c.trim(), table));
    const updates = keys.filter(k => !target.includes(k));
    text += ` on conflict (${target.map(quote).join(', ')}) ` +
      (updates.length ? `do update set ${updates.map(k => `${quote(k)} = excluded.${quote(k)}`).join(', ')}` : 'do nothing');
  }
  text += ` returning to_jsonb(${quote(table)}.*) as r`;
  return { text, values: params.values };
}

export function buildUpdate(table, values, filters, meta, scope) {
  const cols = tableColumns(meta, table);
  const keys = Object.keys(values ?? {});
  if (!keys.length) throw badRequest('Không có gì để cập nhật');
  if (!Array.isArray(filters) || !filters.length) throw badRequest('Cập nhật phải có điều kiện lọc');
  const params = new Params();
  const sets = keys.map(k => `${quote(column(cols, k, table))} = ${params.add(values[k])}`);
  const where = buildWhere(filters, cols, table, params, scope);
  return { text: `update ${quote(table)} as t set ${sets.join(', ')}${where} returning to_jsonb(t.*) as r`, values: params.values };
}

export function buildDelete(table, filters, meta, scope) {
  const cols = tableColumns(meta, table);
  if (!Array.isArray(filters) || !filters.length) throw badRequest('Xóa phải có điều kiện lọc');
  const params = new Params();
  const where = buildWhere(filters, cols, table, params, scope);
  return { text: `delete from ${quote(table)} as t${where} returning to_jsonb(t.*) as r`, values: params.values };
}
