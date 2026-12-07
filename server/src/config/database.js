import pg from 'pg';

export function createPool(config) {
  const pool = new pg.Pool({ connectionString: config.databaseUrl, max: 10 });
  pool.on('error', error => console.error('Lỗi kết nối database:', error.message));
  return pool;
}
