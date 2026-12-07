// Lớp truy cập database. `pool` là bất kỳ đối tượng có connect() trả về client có query(text, values) và release().
// Mỗi yêu cầu của người dùng chạy trong MỘT transaction, đã chuyển sang vai trò qlxm_api và gắn app.user_id,
// nên RLS và trigger trong database tác dụng như lớp chặn cuối sau khi máy chủ đã kiểm quyền.

export function createDb(pool) {
  async function inTransaction(setup, fn) {
    const client = await pool.connect();
    try {
      await client.query('begin');
      try {
        await setup(client);
        const result = await fn(client);
        await client.query('commit');
        return result;
      } catch (error) {
        await client.query('rollback').catch(() => {});
        throw error;
      }
    } finally {
      client.release();
    }
  }

  return {
    // Quyền chủ sở hữu database: chỉ dùng cho đăng nhập, tạo tài khoản và tải cấu trúc bảng.
    asOwner: (fn, actingUserId = null) =>
      inTransaction(async c => {
        if (actingUserId) await c.query("select set_config('app.user_id', $1, true)", [actingUserId]);
      }, fn),
    // Quyền của người dùng: chịu RLS.
    asUser: (userId, fn) =>
      inTransaction(async c => {
        await c.query('set local role qlxm_api');
        await c.query("select set_config('app.user_id', $1, true)", [userId]);
        await c.query("set local statement_timeout = '20s'");
      }, fn),
  };
}

// Mọi truy vấn của máy chủ trả về MỘT cột jsonb tên r, để số và ngày ra JSON đúng kiểu.
export async function rowsOf(client, text, values = []) {
  const result = await client.query(text, values);
  return result.rows.map(row => row.r);
}

// Tải danh sách bảng/view và cột để kiểm tra tên cột trong truy vấn của giao diện.
export async function loadMeta(db) {
  const rows = await db.asOwner(c =>
    rowsOf(c, `select jsonb_build_object('t', table_name, 'c', column_name) as r
               from information_schema.columns where table_schema = 'public'`));
  const columns = new Map();
  for (const { t, c } of rows) {
    if (!columns.has(t)) columns.set(t, new Set());
    columns.get(t).add(c);
  }
  return { columns };
}
