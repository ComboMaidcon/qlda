import express from 'express';
import { wrap } from '../middlewares/asyncHandler.js';

export function dataRoutes({ controller, authenticate }) {
  const r = express.Router();
  r.get('/:table', authenticate, wrap(controller.read));
  r.post('/:table', authenticate, wrap(controller.insert));
  r.patch('/:table', authenticate, wrap(controller.update));
  r.delete('/:table', authenticate, wrap(controller.remove));
  return r;
}
