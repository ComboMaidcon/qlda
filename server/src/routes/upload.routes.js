import express from 'express';
import { wrap } from '../middlewares/asyncHandler.js';
import { IMAGE_TYPES } from '../validators/image.js';

export function uploadRoutes({ controller, authenticate }) {
  const r = express.Router();
  r.post('/', authenticate, express.raw({ type: IMAGE_TYPES.map(t => t.mime), limit: '2mb' }), wrap(controller.image));
  return r;
}
