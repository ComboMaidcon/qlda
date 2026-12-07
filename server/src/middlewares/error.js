import { HttpError, toHttpError } from '../utils/errors.js';

export const apiNotFound = (req, res, next) => next(new HttpError(404, 'Không có đường dẫn này', 'NOT_FOUND'));

// eslint-disable-next-line no-unused-vars
export const errorHandler = (error, req, res, next) => {
  const err = error?.type === 'entity.parse.failed' ? new HttpError(400, 'Dữ liệu gửi lên không phải JSON hợp lệ', 'BAD_JSON')
    : error?.type === 'entity.too.large' ? new HttpError(413, 'Dữ liệu quá lớn', 'TOO_LARGE')
    : toHttpError(error);
  res.status(err.status).json({ error: { code: err.code ?? 'ERROR', message: err.message } });
};
