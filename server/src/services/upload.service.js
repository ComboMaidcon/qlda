import { writeFileSync } from 'node:fs';
import { randomBytes } from 'node:crypto';
import path from 'node:path';
import { HttpError } from '../utils/errors.js';
import { detectImage } from '../validators/image.js';

const INLINE_MAX_BYTES = 300 * 1024;

// Ảnh mẫu mã hàng: chủ xưởng, quản lý tải lên. Lưu file trong uploadDir, hoặc nhét vào database dạng data URL.
export function createUploadService({ config, uploadDir }) {
  function saveImage(user, body, origin) {
    if (!['owner', 'manager'].includes(user.role)) throw new HttpError(403, 'Bạn không có quyền tải ảnh', '42501');
    if (!Buffer.isBuffer(body) || !body.length) throw new HttpError(400, 'Chỉ nhận ảnh PNG, JPEG, GIF hoặc WebP tối đa 2 MB', 'BAD_IMAGE');
    const kind = detectImage(body);
    if (!kind) throw new HttpError(400, 'File không phải ảnh hợp lệ', 'BAD_IMAGE');
    if (config.imageStorage === 'inline') {
      if (body.length > INLINE_MAX_BYTES) throw new HttpError(400, 'Ảnh tối đa 300 KB khi lưu trong database. Hãy thu nhỏ ảnh rồi thử lại', 'BAD_IMAGE');
      return { url: `data:${kind.mime};base64,${body.toString('base64')}` };
    }
    const name = `${Date.now()}-${randomBytes(6).toString('hex')}.${kind.ext}`;
    writeFileSync(path.join(uploadDir, name), body);
    return { url: `${config.publicUrl || origin}/uploads/${name}` };
  }
  return { saveImage };
}
