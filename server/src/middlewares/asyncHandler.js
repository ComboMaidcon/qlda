// Gói controller async: kết quả trả về được gửi dạng JSON, lỗi đi vào bộ xử lý lỗi (Express 4 không tự bắt).
export const wrap = fn => (req, res, next) => {
  Promise.resolve(fn(req, res)).then(result => { if (result !== undefined) res.json(result); }, next);
};
