export class HttpError extends Error {
  constructor(status, message, code) {
    super(message);
    this.status = status;
    this.code = code;
  }
}

const bad = (message, code) => new HttpError(400, message, code);
export { bad as badRequest };

// Đổi lỗi PostgreSQL (SQLSTATE) thành lỗi HTTP. Lỗi không rõ không lộ chi tiết ra ngoài.
export function toHttpError(error) {
  if (error instanceof HttpError) return error;
  const code = error?.code;
  if (typeof code === 'string' && code.length === 5) {
    if (code === '42501') return new HttpError(403, error.message, code);
    if (code === '23505' || code === '23503') return new HttpError(409, error.message, code);
    if (code === '40001' || code === '40P01') return new HttpError(409, 'Dữ liệu vừa bị người khác thay đổi, hãy thử lại', code);
    if (code === 'P0001' || code === '23514' || code === '23502' || code === '23P01' || code === '428C9' || code.startsWith('22')) {
      return new HttpError(400, error.message, code);
    }
  }
  console.error('Lỗi không lường trước:', error);
  return new HttpError(500, 'Lỗi máy chủ', 'XX000');
}
