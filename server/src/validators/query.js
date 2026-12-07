import { HttpError } from '../utils/errors.js';

// Bộ lọc, sắp xếp, phân trang đi trong tham số q (JSON) của URL.
export function parseQueryParam(raw) {
  try {
    return raw ? JSON.parse(String(raw)) : {};
  } catch {
    throw new HttpError(400, 'Tham số q không hợp lệ', 'BAD_QUERY');
  }
}
