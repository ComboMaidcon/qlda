// Tạo chủ xưởng đầu tiên:  node --env-file=.env src/utils/create-owner.js "Chủ xưởng" email@xuong.vn mat_khau_8_ky_tu_tro_len
import pg from 'pg';

const [name, email, password] = process.argv.slice(2);
if (!name || !email || !password || password.length < 8) {
  console.error('Cách dùng: node --env-file=.env src/utils/create-owner.js "Họ tên" email mật_khẩu(>=8 ký tự)');
  process.exit(1);
}
const client = new pg.Client({ connectionString: process.env.DATABASE_URL });
await client.connect();
try {
  await client.query('begin');
  const { rows } = await client.query("insert into profiles (role, full_name) values ('owner', $1) returning id", [name]);
  await client.query(
    "insert into credentials (profile_id, email, password_hash) values ($1, $2, crypt($3, gen_salt('bf', 10)))",
    [rows[0].id, email.trim().toLowerCase(), password]);
  await client.query('commit');
  console.log('Đã tạo chủ xưởng:', email);
} catch (error) {
  await client.query('rollback');
  console.error('Không tạo được:', error.message);
  process.exitCode = 1;
} finally {
  await client.end();
}
