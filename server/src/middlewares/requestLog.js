// Mỗi dòng: phương thức, đường dẫn, mã trạng thái, thời gian. Không ghi tham số, nội dung hay token.
export const requestLog = (req, res, next) => {
  const start = Date.now();
  res.on('finish', () => console.log(`${new Date().toISOString()} ${req.ip} ${req.method} ${req.baseUrl}${req.path} ${res.statusCode} ${Date.now() - start}ms`));
  next();
};
