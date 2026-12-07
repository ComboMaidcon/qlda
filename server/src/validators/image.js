// Chữ ký đầu file để chắc chắn đúng là ảnh, không tin vào Content-Type do người gửi khai.
export const IMAGE_TYPES = [
  { ext: 'png', mime: 'image/png', magic: [0x89, 0x50, 0x4e, 0x47] },
  { ext: 'jpg', mime: 'image/jpeg', magic: [0xff, 0xd8, 0xff] },
  { ext: 'gif', mime: 'image/gif', magic: [0x47, 0x49, 0x46, 0x38] },
  { ext: 'webp', mime: 'image/webp', magic: [0x52, 0x49, 0x46, 0x46] },
];
export const detectImage = buf => IMAGE_TYPES.find(t => t.magic.every((b, i) => buf[i] === b));
