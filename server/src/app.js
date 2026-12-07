import express from 'express';
import { mkdirSync } from 'node:fs';
import path from 'node:path';
import { securityHeaders } from './middlewares/security.js';
import { rateLimit } from './middlewares/rateLimit.js';
import { requestLog } from './middlewares/requestLog.js';
import { apiNotFound, errorHandler } from './middlewares/error.js';
import { apiRoutes } from './routes/index.js';

export function createApp({ services, config, clientDir, uploadDir }) {
  const app = express();
  app.disable('x-powered-by');
  app.set('trust proxy', config.trustProxy);
  mkdirSync(uploadDir, { recursive: true });

  app.use(securityHeaders(config));
  app.use('/api', requestLog, rateLimit({ max: config.rateLimitPerMin }));
  app.use('/api', express.json({ limit: '1mb' }));
  app.use('/api', apiRoutes({ services, config }));
  app.use('/api', apiNotFound);

  // Giao diện: chỉ phục vụ client/public và client/src, không phục vụ server/ hay file cấu hình.
  app.use('/uploads', express.static(uploadDir, { dotfiles: 'ignore', index: false }));
  app.use('/src', express.static(path.join(clientDir, 'src'), { dotfiles: 'ignore' }));
  app.use(express.static(path.join(clientDir, 'public'), { dotfiles: 'ignore' }));

  app.use(errorHandler);
  return app;
}
