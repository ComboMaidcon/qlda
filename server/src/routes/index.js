// Ráp mọi endpoint /api. Danh sách đầy đủ xem shared/api-contract.md.
import express from 'express';
import { authenticate } from '../middlewares/auth.js';
import { createAuthController } from '../controllers/auth.controller.js';
import { createUserController } from '../controllers/user.controller.js';
import { createDataController } from '../controllers/data.controller.js';
import { createUploadController } from '../controllers/upload.controller.js';
import { authRoutes } from './auth.routes.js';
import { userRoutes } from './user.routes.js';
import { dataRoutes } from './data.routes.js';
import { uploadRoutes } from './upload.routes.js';

export function apiRoutes({ services, config }) {
  const auth = authenticate(services, config);
  const r = express.Router();
  r.use('/auth', authRoutes({ controller: createAuthController(services), authenticate: auth }));
  r.use('/users', userRoutes({ controller: createUserController(services), authenticate: auth }));
  r.use('/data', dataRoutes({ controller: createDataController(services), authenticate: auth }));
  r.use('/upload', uploadRoutes({ controller: createUploadController(services), authenticate: auth }));
  return r;
}
