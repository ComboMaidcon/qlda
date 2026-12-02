import path from 'node:path';
import { fileURLToPath } from 'node:url';
import pg from 'pg';
import { loadConfig } from './config.js';
import { createDb, loadMeta } from './db.js';
import { createHandlers } from './handlers.js';
import { createApp } from './app.js';

const here = path.dirname(fileURLToPath(import.meta.url));
const config = loadConfig();
const pool = new pg.Pool({ connectionString: config.databaseUrl, max: 10 });
pool.on('error', error => console.error('Lỗi kết nối database:', error.message));

const db = createDb(pool);
const meta = await loadMeta(db);
if (!meta.columns.has('profiles')) throw new Error('Database chưa có schema. Chạy sql/qlxm_schema.sql trước.');

const app = createApp({
  handlers: createHandlers({ db, meta, config }),
  config,
  webRoot: path.resolve(here, '../..'),
  uploadDir: path.resolve(here, '../uploads'),
});
app.listen(config.port, () => console.log(`QLXM chạy tại http://localhost:${config.port}`));
