// Đọc, thêm, sửa, xóa theo bảng. Máy chủ kiểm quyền và phạm vi dòng trước, rồi chạy trong transaction của người dùng (chịu RLS).
import { HttpError } from '../utils/errors.js';
import { rowsOf } from '../models/db.js';
import { buildSelect, buildInsert, buildUpdate, buildDelete } from '../models/query.js';
import { ruleFor, violatesScope } from './permissions.js';

const FORBIDDEN = new HttpError(403, 'Bạn không có quyền thực hiện thao tác này.', '42501');

export function createDataService({ db, meta }) {
  const run = (user, { text, values }) => db.asUser(user.id, c => rowsOf(c, text, values));

  async function read(user, table, spec = {}) {
    const scope = ruleFor(table, 'read', user);
    if (!scope) throw FORBIDDEN;
    return { rows: await run(user, buildSelect(table, spec, meta, scope)) };
  }

  async function insert(user, table, body = {}) {
    const scope = ruleFor(table, 'insert', user);
    if (!scope) throw FORBIDDEN;
    const list = Array.isArray(body.values) ? body.values : [body.values];
    if (list.some(row => row && typeof row === 'object' && violatesScope(scope, row, { requirePresent: true }))) throw FORBIDDEN;
    if (body.onConflict && !ruleFor(table, 'update', user)) throw FORBIDDEN;
    return { rows: await run(user, buildInsert(table, body.values, meta, { onConflict: body.onConflict })) };
  }

  async function update(user, table, body = {}) {
    const scope = ruleFor(table, 'update', user);
    if (!scope) throw FORBIDDEN;
    if (violatesScope(scope, body.values ?? {}, { requirePresent: false })) throw FORBIDDEN;
    return { rows: await run(user, buildUpdate(table, body.values, body.filters, meta, scope)) };
  }

  async function remove(user, table, body = {}) {
    const scope = ruleFor(table, 'delete', user);
    if (!scope) throw FORBIDDEN;
    return { rows: await run(user, buildDelete(table, body.filters, meta, scope)) };
  }

  return { read, insert, update, remove };
}
