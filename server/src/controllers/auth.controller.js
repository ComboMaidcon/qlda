export const createAuthController = services => ({
  login: req => services.login(req.body ?? {}, req.ip),
  me: req => ({ user: req.user }),
  changePassword: req => services.changeOwnPassword(req.user, req.body ?? {}),
});
