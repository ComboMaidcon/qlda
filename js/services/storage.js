import { request, isDemo } from '../lib/db.js';

const MAX_BYTES = 2 * 1024 * 1024;

// Tải ảnh mẫu lên máy chủ (lưu thành file trong server/uploads), trả về URL của ảnh.
// Demo: đổi ảnh thành data URL trong bộ nhớ.
export async function uploadImage(file) {
  if (!file.type.startsWith('image/')) throw new Error('Chỉ nhận file ảnh');
  if (file.size > MAX_BYTES) throw new Error('Ảnh tối đa 2 MB');
  if (isDemo()) {
    return new Promise((resolve, reject) => {
      const reader = new FileReader();
      reader.onload = () => resolve(reader.result);
      reader.onerror = () => reject(new Error('Không đọc được ảnh'));
      reader.readAsDataURL(file);
    });
  }
  const { data, error } = await request('POST', '/api/upload', { body: file, raw: true, contentType: file.type });
  if (error) throw new Error('Không tải được ảnh: ' + error.message);
  return data.url;
}

// Chỉ cho phép http(s) và data:image để tránh chèn đường dẫn độc hại vào thẻ img.
export const safeImageUrl = url => (/^(https?:\/\/|data:image\/)/i.test(url ?? '') ? url : '');
