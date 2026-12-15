"""Kiểm thử nghiệm thu trên CSDL đã nạp qlxm_schema.sql + qlxm_seed.sql.
Chạy: PGHOST=/tmp PGPORT=5546 PGUSER=pgt python3 -I tests/acceptance.py [tên_csdl]  -> in kết quả và ghi tests/acceptance.json
Không dùng thư viện ngoài; gọi psql."""
import json, os, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor
from decimal import Decimal

DB = sys.argv[1] if len(sys.argv) > 1 else 'seedt'
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'acceptance.json')
R = []  # (mã, nhóm, nội dung, kỳ vọng, thực tế, đạt)


def psql(sql, db=DB, check=True):
    p = subprocess.run(['psql', '-X', '-q', '-At', '-F', '|', '-d', db, '-v', 'ON_ERROR_STOP=1', '-c', sql],
                       capture_output=True, text=True)
    if check and p.returncode:
        raise RuntimeError(p.stderr.strip())
    return p


def rows(sql, db=DB):
    return [l.split('|') for l in psql(sql, db).stdout.splitlines() if l != '']


def as_user(uid, sql, tag=False):
    """Chạy một câu như API: vai trò qlxm_api + app.user_id, trong giao dịch rồi hủy."""
    s = f"begin; set local role qlxm_api; select set_config('app.user_id','{uid}',true); {sql}; rollback;"
    p = subprocess.run(['psql', '-X'] + ([] if tag else ['-q']) + ['-At', '-F', '|', '-d', DB, '-c', s], capture_output=True, text=True)
    return p


def rec(code, grp, what, want, got, ok):
    R.append((code, grp, what, want, got, bool(ok)))
    print(('ok  ' if ok else 'FAIL'), code, what, '->', got)


U = {r[0] + (r[2] or ''): r[1] for r in rows(
    "select p.role, p.id, coalesce(e.zone_id::text,'') from profiles p left join employees e on e.id=p.employee_id")}
OWNER, MGR, STORE, ACC = U['owner'], U['manager'], U['storekeeper'], U['accountant']
LEAD = {z: U['leader' + str(z)] for z in range(1, 6)}
WORKER = U['worker2']

# ---------- F. Chính xác nghiệp vụ ----------
# F1 lương tháng 11 tính lại độc lập từ sản lượng và chấm công thô
exp = {}
for e, a in rows("select employee_id, sum(quantity*unit_rate) from production_logs where employee_id is not null and log_date>='2026-11-01' and log_date<'2026-12-01' group by 1"):
    exp.setdefault(int(e), [Decimal(0), Decimal(0)])[0] = Decimal(a)
for e, a in rows("select employee_id, sum((hours+overtime_hours*overtime_factor)*hourly_rate) from attendance where work_date>='2026-11-01' and work_date<'2026-12-01' group by 1"):
    exp.setdefault(int(e), [Decimal(0), Decimal(0)])[1] = Decimal(a)
bad = []
items = rows("select employee_id,piece_amount,hourly_amount,bonus,penalty,advance,total from payroll_items i join payroll_periods p on p.id=i.period_id where p.month='2026-11-01'")
for e, pa, ha, b, pe, ad, tot in items:
    p, h = exp.get(int(e), [Decimal(0), Decimal(0)])
    if abs(Decimal(pa) - p) > 1 or abs(Decimal(ha) - h) > 1 or abs(Decimal(tot) - (p + h + Decimal(b) - Decimal(pe) - Decimal(ad))) > 1:
        bad.append(e)
rec('F1', 'Chính xác nghiệp vụ', 'Lương tháng 11 của từng nhân viên khớp bảng tính độc lập từ sản lượng và chấm công thô',
    '0 sai lệch', f'{len(items)} dòng, {len(bad)} sai lệch', len(items) > 0 and not bad)

# F2 tồn kho tính lại từ phiếu thô
rc = {}
for f, q in rows("select it.fabric_id, sum(it.quantity) from stock_receipt_items it join stock_receipts h on h.id=it.receipt_id where not h.is_void group by 1"): rc[f] = Decimal(q)
for f, q in rows("select it.fabric_id, -sum(it.quantity) from stock_issue_items it join stock_issues h on h.id=it.issue_id where not h.is_void group by 1"): rc[f] = rc.get(f, 0) + Decimal(q)
for f, q in rows("select fabric_id, sum(quantity_diff) from stock_adjustments group by 1"): rc[f] = rc.get(f, 0) + Decimal(q)
bal = {f: Decimal(b) for f, b in rows("select fabric_id, balance from v_stock_balance")}
diff = [f for f in bal if abs(bal[f] - rc.get(f, 0)) > Decimal('0.001')]
rec('F2', 'Chính xác nghiệp vụ', 'Tồn kho từng loại vải (v_stock_balance) khớp số tính lại từ phiếu nhập, xuất, điều chỉnh, bỏ phiếu hủy',
    '0 sai lệch', f'{len(bal)} loại vải, {len(diff)} sai lệch', bal and not diff)

neg = rows("select count(*) from v_stock_balance where balance<0")[0][0]
rec('F3', 'Chính xác nghiệp vụ', 'Không có loại vải nào tồn âm', '0', neg, neg == '0')

# F4 đơn giá theo ngày hiệu lực
n = rows("""select count(*) from production_logs l join products pr on pr.id=l.order_id is not null and true
  where false""")[0][0] if False else None
q = """select count(*) from production_logs l join production_orders o on o.id=l.order_id
 join piece_rates r on r.product_id=o.product_id and r.effective_from=(select max(effective_from) from piece_rates x where x.product_id=o.product_id and x.effective_from<=l.log_date)
 where l.zone_id=2 and l.unit_rate<>r.rate"""
n = rows(q)[0][0]
tot_may = rows("select count(*) from production_logs where zone_id=2")[0][0]
rec('F4', 'Chính xác nghiệp vụ', 'Đơn giá lưu trên từng dòng sản lượng khu may bằng đơn giá hiệu lực tại ngày làm (mã V01 đổi giá 16/11)',
    '0 dòng lệch', f'{tot_may} dòng, {n} lệch', n == '0')

# F5 số liệu nhất quán lệnh
p = as_user(OWNER, "select status,count(*) from v_order_status group by 1 order by 1")
o = [l.split('|') for l in p.stdout.splitlines() if '|' in l]
rec('F5', 'Chính xác nghiệp vụ', 'Trạng thái lệnh tính từ sản lượng (v_order_status) có đủ các trường hợp',
    'có hoàn thành, đang làm, chờ', ', '.join(f'{a}={b}' for a, b in o), {a for a, _ in o} >= {'done', 'in_progress', 'pending'})

# ---------- D. Ràng buộc dữ liệu ----------
def must_fail(code, what, sql, uid=OWNER):
    p = as_user(uid, sql)
    rec(code, 'Dữ liệu không hợp lệ', what, 'bị từ chối', (p.stderr.strip().splitlines() or ['được chấp nhận'])[-1][:90], p.returncode != 0)

must_fail('D1', 'Tổ trưởng khu may nhập sản lượng âm', "insert into production_logs(order_id,zone_id,employee_id,log_date,quantity) select id,2,(select id from employees where zone_id=2 limit 1),'2026-12-10',-5 from production_orders limit 1", LEAD[2])
must_fail('D2', 'Sửa sản lượng của tháng lương đã chốt (11/2026)', "update production_logs set quantity=quantity+1 where log_date='2026-11-10'", LEAD[2])
must_fail('D3', 'Phiếu xuất vải thiếu số lượng', "insert into stock_issue_items(issue_id,fabric_id,quantity) values ((select id from stock_issues limit 1),1,null)", STORE)
must_fail('D4', 'Tạo 2 kỳ lương cùng tháng', "insert into payroll_periods(month) values ('2026-11-01')", ACC)
p = psql("begin; with p as (insert into profiles(full_name,role) values ('Thử','manager') returning id) insert into credentials(profile_id,email,password_hash) select id,'chuxuong@qlxm.local','x' from p; rollback;", check=False)
rec('D5', 'Dữ liệu không hợp lệ', 'Tạo tài khoản trùng email', 'bị từ chối', (p.stderr.strip().splitlines() or ['được chấp nhận'])[0][:90], p.returncode != 0 and 'duplicate' in p.stderr and 'pkey' not in p.stderr)

# ---------- S. Phân quyền và bảo mật ----------
def cnt(uid, table, where='true'):
    p = as_user(uid, f'select count(*) from {table} where {where}')
    if p.returncode: return 'lỗi'
    return [l for l in p.stdout.splitlines() if l.isdigit()][-1]

tot = int(rows('select count(*) from production_logs')[0][0])
z2 = int(rows('select count(*) from production_logs where zone_id=2')[0][0])
c = cnt(LEAD[2], 'production_logs')
rec('S1', 'Phân quyền', 'Tổ trưởng khu may chỉ thấy sản lượng khu mình', f'{z2} dòng', f'{c} dòng (toàn bộ {tot})', c == str(z2) and z2 < tot)
c = cnt(LEAD[1], 'production_logs', 'zone_id<>1')
rec('S2', 'Phân quyền', 'Tổ trưởng khu cắt đếm sản lượng khu khác', '0', c, c == '0')
wl = int(rows("select count(*) from production_logs l join profiles p on p.employee_id=l.employee_id where p.role='worker'")[0][0])
c = cnt(WORKER, 'production_logs')
rec('S3', 'Phân quyền', 'Công nhân chỉ thấy sản lượng của chính mình', f'{wl} dòng', f'{c} dòng', c == str(wl))
c = cnt(WORKER, 'payroll_items', "period_id=(select id from payroll_periods where status='open')")
rec('S4', 'Phân quyền', 'Công nhân không xem được lương kỳ chưa chốt', '0', c, c == '0')
c = cnt(LEAD[2], 'payroll_items')
rec('S5', 'Phân quyền', 'Tổ trưởng chỉ thấy phiếu lương của chính mình (kỳ đã chốt), không thấy của người khác', '1 dòng', f'{c} dòng', c == '1')
c = cnt(LEAD[2], 'payroll_items', "period_id=(select id from payroll_periods where status='open')")
rec('S5b', 'Phân quyền', 'Tổ trưởng không xem được lương kỳ chưa chốt', '0', c, c == '0')
c = cnt(ACC, 'payroll_items')
rec('S6', 'Phân quyền', 'Kế toán xem được toàn bộ bảng lương', '95', c, c == '95')
must_fail('S7', 'Tổ trưởng lập phiếu nhập kho (trái quyền)', "insert into stock_receipts(code,supplier_id,receipt_date) values ('PN-X',1,'2026-12-10')", LEAD[2])
p = as_user(LEAD[2], "update production_logs set note='x' where zone_id=1 and log_date='2026-12-10'", tag=True)
n = [l for l in p.stdout.splitlines() if l.startswith('UPDATE')]
rec('S8', 'Phân quyền', 'Tổ trưởng khu may sửa sản lượng của khu cắt', '0 dòng bị sửa', (n or [p.stderr.strip()[-80:]])[0], bool(n) and n[0] == 'UPDATE 0' or p.returncode != 0)
must_fail('S9', 'Thủ kho sửa đơn giá', "insert into piece_rates(product_id,rate,effective_from) values (1,99999,'2026-12-11')", STORE)

hs = rows('select substr(password_hash,1,4), count(*) from credentials group by 1')
rec('S10', 'Bảo mật', 'Mật khẩu lưu dạng băm bcrypt, không lưu rõ', 'toàn bộ bắt đầu bằng $2a$', ', '.join(f'{a} x{b}' for a, b in hs), len(hs) == 1 and hs[0][0] == '$2a$')
pw = rows("select count(*) from credentials where password_hash ilike '%Demo@%'")[0][0]
rec('S11', 'Bảo mật', 'Không có mật khẩu mẫu dạng rõ trong bảng tài khoản', '0', pw, pw == '0')

# ---------- P. Hiệu năng ----------
def timed(sql):
    t = time.perf_counter(); psql(sql); return time.perf_counter() - t

Q = {
    'Danh sách lệnh sản xuất kèm trạng thái': "select * from v_order_status order by 1 desc limit 50",
    'Tồn kho vải': "select * from v_stock_balance",
    'Bảng lương tháng 11': "select i.*, e.full_name from payroll_items i join employees e on e.id=i.employee_id",
    'Báo cáo sản lượng theo khu và ngày': "select zone_id, log_date, sum(quantity) from production_logs group by 1,2 order by 2 desc",
    'Chấm công theo tháng': "select employee_id, sum(hours) from attendance group by 1",
}
for i, (k, v) in enumerate(Q.items(), 1):
    ts = [timed(v) for _ in range(5)]
    rec(f'P{i}', 'Hiệu năng', f'{k} (5 lần đo, gồm cả mở kết nối)', '< 5 giây', f'lớn nhất {max(ts):.2f}s', max(ts) < 5)
heavy = "select count(*) from (select l.*, e.full_name, o.code from production_logs l join employees e on e.id=l.employee_id join production_orders o on o.id=l.order_id) x"
with ThreadPoolExecutor(20) as ex:
    t0 = time.perf_counter(); ts = list(ex.map(lambda _: timed(heavy + ';' + Q['Tồn kho vải']), range(20))); wall = time.perf_counter() - t0
rec('P6', 'Hiệu năng', '20 phiên đồng thời cùng chạy truy vấn nặng', 'mỗi phiên < 5 giây', f'lớn nhất {max(ts):.2f}s, tổng {wall:.2f}s', max(ts) < 5)

# ---------- B. Sao lưu và khôi phục ----------
subprocess.run(['dropdb', '--if-exists', 'seedr'], check=True)
subprocess.run(['createdb', 'seedr'], check=True)
d = subprocess.run(f'pg_dump -Fc {DB} | pg_restore --no-owner -d seedr', shell=True, capture_output=True, text=True)
tabs = [r[0] for r in rows("select table_name from information_schema.tables where table_schema='public' and table_type='BASE TABLE' order by 1")]
diffs = [t for t in tabs if rows(f'select count(*) from {t}')[0] != rows(f'select count(*) from {t}', 'seedr')[0]]
rec('B1', 'Sao lưu và khôi phục', 'Sao lưu pg_dump rồi khôi phục sang CSDL mới: số dòng từng bảng khớp', '0 bảng lệch', f'{len(tabs)} bảng, {len(diffs)} lệch', len(tabs) == 25 and not diffs)
a = rows('select sum(balance) from v_stock_balance')[0] == rows('select sum(balance) from v_stock_balance', 'seedr')[0]
b = rows('select sum(total) from payroll_items')[0] == rows('select sum(total) from payroll_items', 'seedr')[0]
rec('B2', 'Sao lưu và khôi phục', 'Sau khôi phục, tổng tồn kho và tổng lương bằng bản gốc', 'bằng nhau', 'bằng nhau' if a and b else 'lệch', a and b)
subprocess.run(['dropdb', 'seedr'])

json.dump(R, open(OUT, 'w'), ensure_ascii=False, indent=1)
f = [r for r in R if not r[5]]
print(f'\n{len(R) - len(f)}/{len(R)} đạt')
sys.exit(1 if f else 0)
