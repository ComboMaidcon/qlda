import express from 'express';
import { wrap } from '../middlewares/asyncHandler.js';

export function userRoutes({ controller, authenticate }) {
  const r = express.Router();
  r.post('/', authenticate, wrap(controller.create));
  r.post('/:id/password', authenticate, wrap(controller.resetPassword));
  return r;
}
