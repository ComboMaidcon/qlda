import { parseQueryParam } from '../validators/query.js';

export const createDataController = services => ({
  read: req => services.read(req.user, req.params.table, parseQueryParam(req.query.q)),
  insert: req => services.insert(req.user, req.params.table, req.body ?? {}),
  update: req => services.update(req.user, req.params.table,
    { values: req.body?.values, filters: parseQueryParam(req.query.q).filters }),
  remove: req => services.remove(req.user, req.params.table, { filters: parseQueryParam(req.query.q).filters }),
});
