import express from 'express';
import { wrap } from '../middlewares/asyncHandler.js';

export function authRoutes({ controller, authenticate }) {
  const r = express.Router();
  r.post('/login', wrap(controller.login));
  r.get('/me', authenticate, wrap(controller.me));
  r.post('/password', authenticate, wrap(controller.changePassword));
  return r;
}
