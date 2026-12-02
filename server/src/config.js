const env = process.env;

export function loadConfig() {
  const secret = env.JWT_SECRET ?? '';
  if (secret.length < 32) throw new Error('JWT_SECRET phải có ít nhất 32 ký tự (xem server/.env.example)');
  if (!env.DATABASE_URL) throw new Error('Thiếu DATABASE_URL (xem server/.env.example)');
  return {
    databaseUrl: env.DATABASE_URL,
    jwtSecret: secret,
    port: Number(env.PORT ?? 3000),
    publicUrl: (env.PUBLIC_URL ?? '').replace(/\/$/, ''),
    corsOrigin: env.CORS_ORIGIN ?? '',
    // 'disk' (mặc định): lưu file trong server/uploads. 'inline': nhét ảnh vào database dạng data URL (tối đa 300 KB),
    // dùng khi hosting không giữ file lâu dài như gói miễn phí của Render.
    imageStorage: env.IMAGE_STORAGE === 'inline' ? 'inline' : 'disk',
    tokenTtlSeconds: 12 * 60 * 60,
  };
}
