import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { loadConfig } from './config/index.js';
import { createPool } from './config/database.js';
import { createDb, loadMeta } from './models/db.js';
import { createServices } from './services/index.js';
import { createApp } from './app.js';

const here = path.dirname(fileURLToPath(import.meta.url));
const uploadDir = path.resolve(here, '../uploads');
const config = loadConfig();

const db = createDb(createPool(config));
const meta = await loadMeta(db);
if (!meta.columns.has('profiles')) throw new Error('Database chưa có schema. Chạy server/src/models/qlxm_schema.sql trước.');

const app = createApp({
  services: createServices({ db, meta, config, uploadDir }),
  config,
  clientDir: path.resolve(here, '../../client'),
  uploadDir,
});
app.listen(config.port, () => console.log(`QLXM chạy tại http://localhost:${config.port}`));
