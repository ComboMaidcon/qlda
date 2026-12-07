export const createUploadController = services => ({
  image: req => services.saveImage(req.user, req.body, `${req.protocol}://${req.get('host')}`),
});
