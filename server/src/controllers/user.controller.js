export const createUserController = services => ({
  create: req => services.createUser(req.user, req.body ?? {}),
  resetPassword: req => services.resetPassword(req.user, req.params.id, req.body ?? {}),
});
