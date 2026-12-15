#!/usr/bin/env python3
"""Sinh qlxm_seed.sql: dữ liệu mô phỏng cho xưởng may (48 người, tháng 11/2026 đã chốt, tháng 12/2026 đang mở).
Chạy: python3 seed_gen.py > qlxm_seed.sql   (cố định seed ngẫu nhiên nên kết quả lặp lại được)."""
import random, uuid, math, sys
from datetime import date, timedelta
from collections import defaultdict

R = random.Random(20261215)
START, END = date(2026, 11, 2), date(2026, 12, 11)
NS = uuid.UUID('6f1c2b1e-0a55-4b5e-9d57-5a1f0e6f9a11')

wd = lambda d: d.weekday() != 6                      # xưởng nghỉ Chủ nhật
def nextwd(d):
    d += timedelta(1)
    while not wd(d): d += timedelta(1)
    return d
def prevwd(d):
    d -= timedelta(1)
    while not wd(d): d -= timedelta(1)
    return d
DAYS = [START + timedelta(i) for i in range((END - START).days + 1) if wd(START + timedelta(i))]
q = lambda s: 'null' if s is None else "'" + str(s).replace("'", "''") + "'"
dq = lambda d: q(d.isoformat())
ts = lambda d, hm='17:10': "timestamptz '%s %s:00+07'" % (d.isoformat(), hm)

# ---------------- số điện thoại: ngẫu nhiên, không liên tiếp, không dãy số đẹp ----------------
PHONES = set()
def phone():
    while True:
        p = R.choice(['090', '091', '093', '094', '097', '098', '032', '033', '035', '036', '037', '038', '039',
                      '070', '076', '077', '078', '079', '081', '083', '085', '088']) + ''.join(R.choice('0123456789') for _ in range(7))
        ds = [int(c) for c in p]
        bad = any(ds[i + 1] - ds[i] == ds[i + 2] - ds[i + 1] and abs(ds[i + 1] - ds[i]) == 1 for i in range(len(ds) - 2))
        if any(p[i] == p[i + 1] == p[i + 2] for i in range(len(p) - 2)): bad = True
        if bad or p in PHONES or any(abs(int(p) - int(x)) < 2000000 for x in PHONES): continue
        PHONES.add(p)
        return p

# ---------------- nhân viên ----------------
HO = ['Nguyễn', 'Trần', 'Lê', 'Phạm', 'Hoàng', 'Vũ', 'Đặng', 'Bùi', 'Đỗ', 'Ngô', 'Dương', 'Lý', 'Phan', 'Đinh', 'Mai', 'Lương']
DEM = ['Thị', 'Thị', 'Thị', 'Thị Kim', 'Thị Ngọc', 'Thị Thu', 'Thị Hồng', 'Thị Mai', 'Thị Thanh', 'Thị Bích']
TEN = ['Lan', 'Hoa', 'Huệ', 'Mai', 'Cúc', 'Trang', 'Hà', 'Linh', 'Nhung', 'Thủy', 'Loan', 'Hạnh', 'Yến', 'Oanh', 'Dung', 'Phượng',
       'Tâm', 'Vân', 'Xuân', 'Liên', 'Hiền', 'Thơm', 'Nga', 'Quyên', 'Ngân', 'Thu', 'Hương', 'Tuyết', 'Diệp', 'Sen', 'Đào', 'Nhàn',
       'Châu', 'Thảo', 'My', 'Ly', 'Ánh', 'Duyên', 'Giang', 'Hường', 'Lụa', 'Mận', 'Na', 'Nụ', 'Phương', 'Quế', 'Thắm', 'Kiều',
       'Sương', 'Tiên', 'Uyên', 'Vy', 'Hồng', 'Thanh', 'Bình', 'Ngọc']
NAMES = set()
def fname(male=False):
    while True:
        n = '%s %s %s' % (R.choice(HO), 'Văn' if male else R.choice(DEM), R.choice(['Hải', 'Nam', 'Tùng']) if male else R.choice(TEN))
        if n not in NAMES: NAMES.add(n); return n

ZONES = [('cut', 4), ('sew', 32), ('accessory', 4), ('iron', 4), ('pack', 4)]
emps = []
for z, n in ZONES:
    for i in range(n):
        male = z == 'cut' and i == 1
        e = dict(name=fname(male), phone=phone(), zone=z, leader=(i == 0), male=male,
                 join=date(R.randint(2018, 2025), R.randint(1, 12), R.randint(1, 28)), leave=None, skilled=False)
        emps.append(e)
sew = [e for e in emps if e['zone'] == 'sew']
sew[0]['join'] = date(2019, 3, 11)
sew[-1]['join'] = date(2026, 11, 16)                     # nhân viên mới vào giữa tháng
sew[-2]['leave'] = date(2026, 11, 24)                    # nhân viên nghỉ việc
sew[-2]['join'] = date(2022, 6, 6)
for e in sew[1:5]: e['skilled'] = True                   # 4 thợ tay nghề cao làm đơn khó
pool = [e for e in sew if not e['skilled']]
skilled = [e for e in sew if e['skilled']]
active = lambda e, d: e['join'] <= d and (e['leave'] is None or d <= e['leave'])

# ---------------- mã hàng ----------------
# code, tên, mô tả, giá khoán, khó?, định mức [(vải, m/cái)]
PRODUCTS = [
 ('V01', 'Váy xếp ly 12 ly', 'Váy xếp 12 ly đều, lưng thun, dài qua gối', 12000, False, [('F06', 1.6), ('F09', 0.9)]),
 ('V02', 'Váy chữ A lưng thun', 'Váy chữ A, lưng thun bản 4 cm', 10500, False, [('F01', 1.3)]),
 ('V03', 'Váy bút chì ôm', 'Váy ôm xẻ sau, khóa kéo giấu', 11000, False, [('F06', 1.1), ('F09', 0.8)]),
 ('V04', 'Váy xòe xếp ly dài', 'Váy xòe dài, xếp ly nhuyễn', 13000, False, [('F04', 2.0), ('F09', 1.2)]),
 ('V05', 'Váy suông cổ tròn', 'Váy suông tay lỡ, cổ tròn', 12500, False, [('F07', 1.7)]),
 ('V06', 'Váy jean chữ A', 'Váy jean cúc trước', 11500, False, [('F10', 1.2)]),
 ('V07', 'Váy voan hai lớp', 'Váy voan hai lớp, lót rời', 13500, False, [('F03', 2.2), ('F11', 1.0)]),
 ('V08', 'Váy xếp ly 12 ly lụa', 'Váy lụa xếp 12 ly nhuyễn, đòi hỏi tay nghề cao', 15000, True, [('F05', 2.1), ('F09', 1.1)]),
 ('V09', 'Váy đuôi cá nhún tầng', 'Váy đuôi cá nhiều tầng nhún', 15000, True, [('F03', 2.4), ('F09', 1.3)]),
 ('V10', 'Váy xòe tầng ren', 'Váy xòe ba tầng phối ren', 14500, True, [('F03', 2.2), ('F12', 0.6), ('F11', 1.0)]),
 ('V11', 'Váy linen quấn', 'Váy quấn buộc eo', 12000, False, [('F08', 1.9)]),
 ('V12', 'Váy yếm kaki', 'Váy yếm, dây chéo sau lưng', 11000, False, [('F02', 1.4)]),
 ('V13', 'Váy ngắn xếp ly tennis', 'Váy ngắn xếp ly, kèm quần trong', 10000, False, [('F02', 0.9)]),
 ('V14', 'Váy midi cúc trước', 'Váy midi cài cúc suốt thân', 13500, False, [('F07', 1.9)]),
 ('Q01', 'Quần culottes ống rộng', 'Quần lửng ống rộng, lưng thun', 10000, False, [('F08', 1.5)]),
 ('Q02', 'Quần tây ống đứng', 'Quần tây công sở, có lót', 11500, False, [('F06', 1.5), ('F09', 0.4)]),
 ('Q03', 'Quần jean ống suông', 'Quần jean mềm lưng cao', 12500, False, [('F10', 1.6)]),
 ('Q04', 'Quần short kaki', 'Quần short kaki túi chéo', 9500, False, [('F01', 0.9)]),
 ('Q05', 'Quần baggy', 'Quần baggy kaki', 10500, False, [('F02', 1.5)]),
 ('Q06', 'Quần ống loe xẻ', 'Quần ống loe xẻ gấu, ly nổi', 14000, True, [('F06', 1.7)]),
 ('Q07', 'Quần lụa suông', 'Quần lụa satin suông', 11000, False, [('F05', 1.6)]),
 ('Q08', 'Quần legging thun', 'Quần legging cạp cao', 9000, False, [('F01', 1.0)]),
 ('A01', 'Áo sơ mi cổ nơ', 'Áo sơ mi voan cổ nơ', 10000, False, [('F03', 1.4)]),
 ('A02', 'Áo kiểu tay phồng', 'Áo kiểu voan tay phồng', 9500, False, [('F04', 1.3)]),
 ('A03', 'Áo vest nữ', 'Áo vest một lớp có lót', 14500, True, [('F06', 1.5), ('F09', 1.0)]),
]
FABRICS = [('F01', 'Kaki thun', 'Đen', 'meter'), ('F02', 'Kaki thun', 'Be', 'meter'), ('F03', 'Voan lụa', 'Trắng', 'meter'),
           ('F04', 'Voan hoa nhí', 'Xanh nhạt', 'meter'), ('F05', 'Lụa satin', 'Kem', 'meter'), ('F06', 'Tuyết mưa', 'Đen', 'meter'),
           ('F07', 'Cotton đũi', 'Nâu đất', 'meter'), ('F08', 'Linen', 'Xám tro', 'meter'), ('F09', 'Vải lót', 'Đen', 'meter'),
           ('F10', 'Jean mềm', 'Xanh đậm', 'meter'), ('F11', 'Chiffon', 'Hồng phấn', 'meter'), ('F12', 'Ren hoa', 'Trắng', 'meter'),
           ('F13', 'Thun cotton', 'Trắng', 'roll')]
SUPPLIERS = [('Vải sợi Thành Đạt', 'Giao hàng thứ Ba, thứ Sáu'), ('Công ty TNHH Dệt Minh Phát', 'Vải lụa, voan'),
             ('Cửa hàng vải Hồng Loan', 'Vải lẻ, lấy nhanh trong ngày'), ('Phụ liệu may Ánh Dương', 'Nút, khóa, chun, nhãn')]
SUP_PHONE = [phone() for _ in SUPPLIERS]
ACCS = [('P01', 'Cúc nhựa 15 mm', 'cái'), ('P02', 'Khóa kéo 18 cm', 'cái'), ('P03', 'Chun lưng bản 4 cm', 'cuộn'),
        ('P04', 'Chỉ may đen', 'cuộn'), ('P05', 'Nhãn mác', 'cái'), ('P06', 'Túi nilon đóng gói', 'cái'),
        ('P07', 'Thẻ bài', 'cái'), ('P08', 'Ren viền', 'cuộn')]

# ---------------- mô phỏng sản xuất ----------------
orders = []
def new_order(start, hard):
    prods = [p for p in PRODUCTS if p[4] == hard]
    p = R.choice(prods) if hard else R.choices(prods, weights=[3 if x[0] in ('V01', 'V02', 'V04', 'Q01', 'Q03') else 1 for x in prods])[0]
    qty = R.randint(60, 170) if hard else int(R.triangular(130, 700, 270))
    if qty % 50 == 0: qty += R.randint(1, 9)
    issue = prevwd(start)
    o = dict(prod=p, qty=qty, rem=qty, hard=hard, issue=issue, created=issue - timedelta(R.randint(0, 3)),
             due=start + timedelta(R.randint(6, 16)), start=start, team=[], logs=defaultdict(int), sewdays=[],
             note=R.choice(['Khách sỉ chợ Tân Bình', 'Đơn shop Thu Hà', 'Đơn gấp, giao sớm', 'Khách quen shop Mai Anh', 'Hàng xuất bán online',
                            'Khách sỉ Hà Nội', 'Đơn shop Ngọc Lan', None, None]))
    orders.append(o)
    return o

hard_cur = {}
for d in DAYS:
    # thợ tay nghề cao: một người một đơn khó
    for w in skilled:
        if not active(w, d) or R.random() < 0.05: continue
        o = hard_cur.get(w['phone'])
        if o is None or o['rem'] == 0:
            o = hard_cur[w['phone']] = new_order(d, True); o['team'] = [w]
        n = min(o['rem'], R.randint(24, 32))
        o['logs'][(d, w['phone'])] += n; o['rem'] -= n
        if not o['sewdays'] or o['sewdays'][-1] != d: o['sewdays'].append(d)
    # đơn thường: nhóm 10 đến 15 người
    present = [w for w in pool if active(w, d) and R.random() > 0.05]
    cap = {w['phone']: R.randint(38, 47) for w in present}
    pending = [o for o in orders if not o['hard'] and o['rem'] > 0]
    for _ in range(300):
        avail = [w for w in present if cap[w['phone']] >= 6]
        if len(avail) < 5: break
        o = pending[0] if pending else None
        if o is None:
            if len(avail) < 10: break
            o = new_order(d, False); pending.append(o)
        team = [w for w in o['team'] if w in avail]
        if len(team) < 3:
            team = R.sample(avail, min(R.randint(10, 15), len(avail)))
            o['team'] = team
        R.shuffle(team)
        k, rem = len(team), o['rem']
        for i, w in enumerate(team):
            if rem <= 0: break
            n = min(cap[w['phone']], rem, max(1, round(rem / (k - i))))
            o['logs'][(d, w['phone'])] += n; cap[w['phone']] -= n; rem -= n
        o['rem'] = rem
        if o['sewdays'] == [] or o['sewdays'][-1] != d: o['sewdays'].append(d)
        if rem == 0: pending.pop(0)

# đơn chờ xử lý và đơn mới cắt
def extra(created, issue, qty, due, prod, note):
    p = [x for x in PRODUCTS if x[0] == prod][0]
    o = dict(prod=p, qty=qty, rem=qty, hard=p[4], issue=issue, created=created, due=due, start=None, team=[], logs={}, sewdays=[], note=note)
    orders.append(o); return o
cutonly = extra(date(2026, 12, 8), date(2026, 12, 10), 243, date(2026, 12, 10), 'V04', 'Đơn gấp, trễ hạn do thiếu vải voan')
extra(date(2026, 12, 9), date(2026, 12, 10), 318, date(2026, 12, 22), 'Q03', 'Khách sỉ chợ Tân Bình')
extra(date(2026, 12, 10), None, 187, date(2026, 12, 24), 'A02', None)
extra(date(2026, 12, 11), None, 412, date(2026, 12, 28), 'V02', 'Đơn shop Thu Hà')
extra(date(2026, 12, 11), None, 96, date(2026, 12, 30), 'V08', 'Mẫu lụa khó, giao thợ tay nghề cao')
orders.sort(key=lambda o: (o['created'], o['qty']))
SEQ = defaultdict(int)
for o in orders:
    k = o['created'].strftime('%y%m'); SEQ[k] += 1
    o['code'] = 'LSX-%s-%03d' % (k, SEQ[k])
ALL_ISSUE_ORDERS = [o for o in orders if o['issue']]

# nhật ký khu giờ + may
logs = []     # (ocode, zone, phone|None, date, qty, defect, note)
def L(o, z, ph, d, qty, de=0, note=None):
    logs.append((o['code'], z, ph, d, qty, de, note))
FIX_NOTES = ['Vải lỗi đường chỉ, làm lại', 'Chỉnh form theo khách', 'Làm thêm giờ cuối ngày', 'Đổi cúc theo yêu cầu khách']
for o in orders:
    if o is not cutonly and o['start'] is None and o['issue'] is None: continue
    cutd = o['issue']
    L(o, 'cut', None, cutd, o['qty'], R.choice([0, 0, 0, 1, 2]))
    if o['start'] is None and o is not cutonly: continue
    L(o, 'accessory', None, cutd, o['qty'])
    if o is cutonly: continue
    per_day = defaultdict(int)
    for (d, ph), n in sorted(o['logs'].items()):
        de = R.choice([0] * 7 + [1, 1, 2]) if n >= 20 else 0
        L(o, 'sew', ph, d, n, de, R.choice(FIX_NOTES) if R.random() < 0.03 else None)
        per_day[d] += n
    last_iron = None
    for d in sorted(per_day):
        di = nextwd(d)
        if di <= END: L(o, 'iron', None, di, per_day[d], R.choice([0, 0, 0, 1])); last_iron = di
    done_sew = o['rem'] == 0
    if done_sew and last_iron and last_iron == nextwd(max(per_day)) and nextwd(last_iron) <= END:
        L(o, 'pack', None, nextwd(last_iron), o['qty'], R.choice([0, 0, 1]))

# ---------------- chấm công khu giờ ----------------
att = []
for e in emps:
    if e['zone'] == 'sew': continue
    for d in DAYS:
        if not active(e, d): continue
        if R.random() < 0.03:
            att.append((e['phone'], d, None, None, 0, 0, R.choice(['leave', 'unpaid']), None)); continue
        h = R.choice([8] * 17 + [7, 7.5, 6.5])
        ot = R.choice([0.5, 1, 1.5, 2, 2.5]) if R.random() < 0.2 and h == 8 else 0
        tin = '07:%02d' % R.randint(22, 48)
        m = int(tin[3:]) + int((h + ot + 1) * 60)
        att.append((e['phone'], d, tin, '%02d:%02d' % (7 + m // 60, m % 60), h, ot, None, None))

# ---------------- kho vải ----------------
bal = {f[0]: 0.0 for f in FABRICS}
events = []   # (date, order, kind, code?, items, extra)
supp = lambda: R.randrange(len(SUPPLIERS))
for f in FABRICS:
    qty = round(R.uniform(160, 420), 1)
    events.append((date(2026, 10, 26), 0, 'receipt', [(f[0], qty)], dict(sup=supp(), note='Nhập đầu kỳ')))
    bal[f[0]] += qty
voided_issue = False
for o in sorted(ALL_ISSUE_ORDERS, key=lambda o: o['issue']):
    items = []
    for fc, per in o['prod'][5]:
        need = round(o['qty'] * per * R.choice([0.99, 1.0, 1.01, 1.02, 1.03, 1.05, 1.08 if R.random() < .12 else 1.0]), 1)
        items.append((fc, need))
    for fc, need in items:
        if bal[fc] < need:
            add = round(need + R.uniform(60, 380), 1)
            events.append((prevwd(o['issue']), 0, 'receipt', [(fc, add)], dict(sup=supp(), note=None)))
            bal[fc] += add
    for fc, need in items: bal[fc] -= need
    events.append((o['issue'], 1, 'issue', items, dict(order=o, note=None)))
    if not voided_issue and o['issue'] >= date(2026, 11, 12):
        voided_issue = True
        wrong = [x for x in orders if x['issue'] and x is not o][0]
        fc = items[0][0]; bal[fc] -= 12.0
        events.append((o['issue'], 1, 'issue', [(fc, 12.0)], dict(order=wrong, note='Xuất nhầm lệnh', void='Xuất nhầm lệnh, lập lại phiếu đúng')))
# một phiếu nhập trùng bị hủy
events.append((date(2026, 11, 9), 0, 'receipt', [('F02', 24.5)], dict(sup=1, note='Nhập trùng phiếu NCC', void='Nhập trùng phiếu của nhà cung cấp')))
adjs = [(date(2026, 11, 30), 'F01', -2.4, 'Kiểm kê cuối tháng 11: hao hụt đầu tấm'),
        (date(2026, 11, 30), 'F06', 5.0, 'Kiểm kê cuối tháng 11: thừa so với sổ'),
        (date(2026, 11, 30), 'F09', -8.6, 'Kiểm kê cuối tháng 11: vải lót lỗi loại bỏ'),
        (date(2026, 12, 7), 'F03', -3.2, 'Kiểm kê giữa tháng 12: cuộn voan ẩm mốc'),
        (date(2026, 12, 7), 'F13', 2.0, 'Kiểm kê giữa tháng 12: tìm thấy cuộn bị bỏ sót')]
for d, fc, diff, _ in adjs: bal[fc] += diff
events.sort(key=lambda e: (e[0], e[1]))
for k, f in enumerate(FABRICS):
    pass
min_stock = {}
for i, f in enumerate(FABRICS):
    b = bal[f[0]]
    min_stock[f[0]] = round(b * 1.4 + 20, 0) if i in (2, 5, 10) else round(max(30.0, b * 0.35), 0)

# ---------------- phụ liệu ----------------
abal = {a[0]: 0 for a in ACCS}
amoves = []    # (date, acc, qty, order, note, sup)
for a in ACCS:
    n = R.randint(3000, 9000) if a[2] == 'cái' else R.randint(60, 160)
    amoves.append((date(2026, 10, 26), a[0], n, None, None, 3)); abal[a[0]] += n
def need_acc(o):
    q_ = o['qty']
    r = [('P05', q_), ('P07', q_), ('P06', q_), ('P04', max(1, q_ // 45))]
    if o['prod'][0].startswith('V') and R.random() < 0.6: r.append(('P02', q_))
    if R.random() < 0.35: r.append(('P01', q_ * R.randint(3, 6)))
    if o['prod'][0] in ('V01', 'V02', 'V12', 'Q01', 'Q05'): r.append(('P03', max(1, q_ // 35)))
    if o['prod'][0] in ('V10', 'V09'): r.append(('P08', max(1, q_ // 25)))
    return r
for o in sorted(ALL_ISSUE_ORDERS, key=lambda o: o['issue']):
    for ac, n in need_acc(o):
        if abal[ac] < n:
            add = n + R.randint(500, 2500) if dict((a[0], a[2]) for a in ACCS)[ac] == 'cái' else n + R.randint(20, 60)
            amoves.append((prevwd(o['issue']), ac, add, None, None, 3)); abal[ac] += add
        amoves.append((o['issue'], ac, -n, o, None, None)); abal[ac] -= n
for d, ac, diff, note in [(date(2026, 11, 30), 'P05', -118, 'Kiểm kê: nhãn hao hụt, rách'), (date(2026, 12, 7), 'P02', 43, 'Kiểm kê: tìm thấy gói khóa kéo bỏ sót')]:
    amoves.append((d, ac, diff, None, note, None)); abal[ac] += diff
amoves.sort(key=lambda m: (m[0], 0 if m[2] > 0 else 1))
amin = {a[0]: (round(abal[a[0]] * 1.5 + 100) if a[0] in ('P01', 'P08') else max(50, round(abal[a[0]] * 0.25))) for a in ACCS}

# ---------------- phiếu bó (một số lệnh) ----------------
bund = []    # (order, no, size, qty)
scans = []   # (ocode, no, zone, phone, defect, date)
bundle_orders = [o for o in orders if o['logs'] and o['rem'] == 0 and not o['hard']][3:6] + \
                [o for o in orders if o['hard'] and o['logs'] and o['rem'] == 0][:1] + \
                [o for o in orders if o['logs'] and o['rem'] > 0 and not o['hard']][:2]
for o in bundle_orders:
    left, n = o['qty'], 0
    sew_days = sorted(set(d for (d, _) in o['logs']))
    while left > 0:
        n += 1; qn = min(R.randint(20, 30), left); left -= qn
        bund.append((o, n, R.choice(['S', 'M', 'L', 'XL']), qn))
        # chỉ quét bó nằm trong phần đã may
    # quét theo số lượng đã làm
    done_q = o['qty'] - o['rem']
    cum = 0
    for (oo, no, size, qn) in [b for b in bund if b[0] is o]:
        cum += qn
        if cum > done_q: continue
        sd = R.choice(sew_days)
        ph = R.choice([ph for (d, ph) in o['logs'] if d == sd])
        scans.append((o['code'], no, 'cut', None, 0, o['issue']))
        scans.append((o['code'], no, 'sew', ph, R.choice([0, 0, 0, 1]), sd))
        di = nextwd(sd)
        if di <= END:
            scans.append((o['code'], no, 'iron', None, 0, di))
            dp = nextwd(di)
            if o['rem'] == 0 and dp <= END and any(l[0] == o['code'] and l[1] == 'pack' for l in logs):
                scans.append((o['code'], no, 'pack', None, 0, dp))

# ---------------- tài khoản ----------------
OFFICE = [('owner', 'Lê Thị Minh Hạnh', 'chuxuong'), ('manager', 'Trần Thị Thanh Hà', 'quanly'),
          ('storekeeper', 'Phạm Thị Bích Ngọc', 'thukho'), ('accountant', 'Đỗ Thị Kim Oanh', 'ketoan')]
leaders = [e for e in emps if e['leader']]
worker_acc = [e for e in pool if not e['leader']][5]

# ======================= PHÁT SQL =======================
out = []
P = out.append
P('-- Dữ liệu mô phỏng QLXM: xưởng 48 người (47 nữ, 1 nam), tháng 11/2026 đã chốt lương, tháng 12/2026 đang mở (đến 11/12).')
P('-- Toàn bộ tên, số điện thoại, nhà cung cấp là bịa. Nạp vào CSDL vừa tạo bằng qlxm_schema.sql, còn trống:')
P('--   psql "$DATABASE_URL" -f qlxm_seed.sql')
P('-- Mật khẩu của các tài khoản mẫu nằm ở dòng seed_cfg bên dưới. Đổi trước khi nạp, và đổi lại sau khi nạp nếu dùng thật.')
P('begin;')
P("do $$ begin if exists (select 1 from employees) or exists (select 1 from profiles) then raise exception 'Seed chỉ nạp vào CSDL còn trống'; end if; end $$;")
P("create temp table seed_cfg (pw text) on commit drop;")
P("insert into seed_cfg values ('Demo@Qlxm2026');")
PU = lambda key: str(uuid.uuid5(NS, key))
as_user = lambda key: P("select set_config('app.user_id', %s, true);" % q(PU(key)))

# nhân viên
P('\n-- Nhân viên')
P('insert into employees (full_name, phone, zone_id, is_leader, join_date, leave_date) select v.n, v.p, z.id, v.l, v.j::date, v.lv::date from (values')
P(',\n'.join('  (%s, %s, %s, %s, %s, %s)' % (q(e['name']), q(e['phone']), q(e['zone']), 'true' if e['leader'] else 'false', dq(e['join']), dq(e['leave']) if e['leave'] else 'null') for e in emps))
P(') v(n, p, z, l, j, lv) join zones z on z.code = v.z;')

# tài khoản
P('\n-- Tài khoản')
P("insert into profiles (id, role, full_name) values")
P(',\n'.join("  (%s, %s, %s)" % (q(PU(r)), q(r), q(n)) for r, n, _ in OFFICE) + ';')
acc = [(PU('leader-' + e['zone']), 'leader', e['phone'], 'totruong.' + {'cut': 'cat', 'sew': 'may', 'accessory': 'phulieu', 'iron': 'la', 'pack': 'donggoi'}[e['zone']]) for e in leaders]
acc.append((PU('worker'), 'worker', worker_acc['phone'], 'nhanvien.may'))
P("insert into profiles (id, role, employee_id) select v.i::uuid, v.r::app_role, e.id from (values")
P(',\n'.join("  (%s, %s, %s)" % (q(a[0]), q(a[1]), q(a[2])) for a in acc) + ') v(i, r, p) join employees e on e.phone = v.p;')
P("insert into credentials (profile_id, email, password_hash) select v.i::uuid, v.m || '@qlxm.local', crypt((select pw from seed_cfg), gen_salt('bf', 10)) from (values")
P(',\n'.join("  (%s, %s)" % (q(PU(r)), q(m)) for r, _, m in OFFICE) + ',\n' + ',\n'.join("  (%s, %s)" % (q(a[0]), q(a[3])) for a in acc) + ') v(i, m);')

as_user('owner')
P('\n-- Mã hàng và đơn giá')
P("insert into products (code, name, description) values")
P(',\n'.join('  (%s, %s, %s)' % (q(p[0]), q(p[1]), q(p[2])) for p in PRODUCTS) + ';')
P("insert into piece_rates (product_id, rate, effective_from) select p.id, v.r, v.d::date from (values")
rates = [(p[0], p[3], '2026-01-01') for p in PRODUCTS] + [('V01', 12500, '2026-11-16')]
P(',\n'.join("  (%s, %s, %s)" % (q(a), b, q(c)) for a, b, c in rates) + ') v(c, r, d) join products p on p.code = v.c;')
P("insert into hourly_rates (zone_id, rate, overtime_factor, effective_from) select z.id, v.r, 1.5, v.d::date from (values")
P("  ('cut', 30000, '2026-01-01'), ('accessory', 25000, '2026-01-01'), ('iron', 27000, '2026-01-01'), ('iron', 28000, '2026-12-01'), ('pack', 25000, '2026-01-01')")
P(') v(z, r, d) join zones z on z.code = v.z;')

as_user('storekeeper')
P('\n-- Vải, nhà cung cấp, định mức, phụ liệu')
P("insert into suppliers (name, phone, note) values")
P(',\n'.join('  (%s, %s, %s)' % (q(s[0]), q(SUP_PHONE[i]), q(s[1])) for i, s in enumerate(SUPPLIERS)) + ';')
P("insert into fabrics (code, name, color, unit, min_stock) values")
P(',\n'.join("  (%s, %s, %s, %s, %s)" % (q(f[0]), q(f[1]), q(f[2]), q(f[3]), min_stock[f[0]]) for f in FABRICS) + ';')
P("insert into fabric_norms (product_id, fabric_id, qty_per_unit) select p.id, f.id, v.n from (values")
P(',\n'.join("  (%s, %s, %s)" % (q(p[0]), q(fc), n) for p in PRODUCTS for fc, n in p[5]) + ') v(p, f, n) join products p on p.code = v.p join fabrics f on f.code = v.f;')
P("insert into accessories (code, name, unit, min_stock) values")
P(',\n'.join("  (%s, %s, %s, %s)" % (q(a[0]), q(a[1]), q(a[2]), amin[a[0]]) for a in ACCS) + ';')

as_user('manager')
P('\n-- Lệnh sản xuất')
P("insert into production_orders (code, product_id, quantity, due_date, note, created_at) select v.c, p.id, v.q, v.d::date, v.n, v.t::timestamptz from (values")
P(',\n'.join("  (%s, %s, %s, %s, %s, %s)" % (q(o['code']), q(o['prod'][0]), o['qty'], dq(o['due']), q(o['note']), q(o['created'].isoformat() + ' 08:30:00+07')) for o in orders) + ') v(c, p, q, d, n, t) join products p on p.code = v.p;')

as_user('storekeeper')
P('\n-- Phiếu nhập, phiếu xuất vải (theo thứ tự thời gian để kiểm tra tồn kho đúng)')
rc = defaultdict(int); ic = defaultdict(int)
voids = []
for d, _, kind, items, ex in events:
    k = d.strftime('%y%m')
    if kind == 'receipt':
        rc[k] += 1; code = 'PN-%s-%03d' % (k, rc[k])
        P("with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select %s, (select id from suppliers order by id offset %d limit 1), %s::date, %s, %s returning id)" % (q(code), ex['sup'], dq(d), q(ex['note']), ts(d, '09:20')))
        P("insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values %s) v(c, q) join fabrics f on f.code = v.c;" % ', '.join('(%s, %s)' % (q(fc), n) for fc, n in items))
        if ex.get('void'): voids.append(('stock_receipts', code, ex['void']))
    else:
        ic[k] += 1; code = 'PX-%s-%03d' % (k, ic[k])
        P("with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select %s, (select id from production_orders where code = %s), %s::date, %s, %s returning id)" % (q(code), q(ex['order']['code']), dq(d), q(ex['note']), ts(d, '08:05')))
        P("insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values %s) v(c, q) join fabrics f on f.code = v.c;" % ', '.join('(%s, %s)' % (q(fc), n) for fc, n in items))
        if ex.get('void'): voids.append(('stock_issues', code, ex['void']))
P("insert into stock_adjustments (fabric_id, quantity_diff, reason, adjusted_on) select f.id, v.d, v.r, v.o::date from (values")
P(',\n'.join("  (%s, %s, %s, %s)" % (q(fc), diff, q(r), q(d.isoformat())) for d, fc, diff, r in adjs) + ') v(c, d, r, o) join fabrics f on f.code = v.c;')
for t, code, why in voids:
    P("update %s set is_void = true, void_reason = %s where code = %s;" % (t, q(why), q(code)))

P('\n-- Phụ liệu (mỗi dòng một câu lệnh để kiểm tra tồn theo thứ tự)')
for d, ac, n, o, note, sp in amoves:
    kind = 'adjust' if note else ('receipt' if n > 0 else 'issue')
    P("insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = %s), %s, %s, %s, %s, %s, %s, %s);" % (
        q(ac), q(kind), n, dq(d), "(select id from production_orders where code = %s)" % q(o['code']) if o else 'null',
        "(select id from suppliers order by id offset 3 limit 1)" if sp is not None else 'null', q(note), ts(d, '10:00')))

as_user('leader-sew')
P('\n-- Sản lượng')
for i in range(0, len(logs), 400):
    chunk = logs[i:i + 400]
    P("insert into production_logs (order_id, zone_id, employee_id, log_date, quantity, defect_quantity, note, created_at) select o.id, z.id, e.id, v.d::date, v.q, v.f, v.n, v.t::timestamptz from (values")
    P(',\n'.join("  (%s, %s, %s, %s, %s, %s, %s, %s)" % (q(c), q(z), q(ph), q(d.isoformat()), n, de, q(note), q(d.isoformat() + ' 17:10:00+07')) for c, z, ph, d, n, de, note in chunk))
    P(") v(c, z, p, d, q, f, n, t) join production_orders o on o.code = v.c join zones z on z.code = v.z left join employees e on e.phone = v.p;")

as_user('leader-cut')
P('\n-- Chấm công khu tính giờ')
for i in range(0, len(att), 500):
    chunk = att[i:i + 500]
    P("insert into attendance (employee_id, work_date, time_in, time_out, hours, overtime_hours, absence, created_at) select e.id, v.d::date, v.i::time, v.o::time, v.h, v.t, v.a::absence_kind, v.c::timestamptz from (values")
    P(',\n'.join("  (%s, %s, %s, %s, %s, %s, %s, %s)" % (q(ph), q(d.isoformat()), q(i_), q(o_), h, ot, q(a), q(d.isoformat() + ' 17:30:00+07')) for ph, d, i_, o_, h, ot, a, _ in chunk))
    P(") v(p, d, i, o, h, t, a, c) join employees e on e.phone = v.p;")

as_user('leader-sew')
P('\n-- Phiếu bó và lượt quét')
P("insert into bundles (order_id, bundle_no, code, size, quantity) select o.id, v.n, 'x', v.s, v.q from (values")
P(',\n'.join("  (%s, %s, %s, %s)" % (q(o['code']), n, q(s), qn) for o, n, s, qn in bund) + ') v(c, n, s, q) join production_orders o on o.code = v.c;')
for i in range(0, len(scans), 400):
    chunk = scans[i:i + 400]
    P("insert into bundle_scans (bundle_id, zone_id, employee_id, defect_quantity, scan_date, scanned_at) select b.id, z.id, e.id, v.f, v.d::date, (v.d || ' 15:00:00+07')::timestamptz from (values")
    P(',\n'.join("  (%s, %s, %s, %s, %s, %s)" % (q(c), n, q(z), q(ph), de, q(d.isoformat())) for c, n, z, ph, de, d in chunk))
    P(") v(c, n, z, p, f, d) join production_orders o on o.code = v.c join bundles b on b.order_id = o.id and b.bundle_no = v.n join zones z on z.code = v.z left join employees e on e.phone = v.p;")

as_user('accountant')
P('\n-- Kỳ lương: tháng 11 tính xong rồi chốt, tháng 12 còn mở')
P("insert into payroll_periods (month) values ('2026-11-01'), ('2026-12-01');")
P("""insert into payroll_items (period_id, employee_id, piece_amount, hourly_amount)
select p.id, x.emp, round(sum(x.piece)), round(sum(x.hourly))
from payroll_periods p
join (
  select employee_id emp, date_trunc('month', log_date)::date m, quantity * unit_rate piece, 0 hourly from production_logs where employee_id is not null
  union all
  select employee_id, date_trunc('month', work_date)::date, 0, (hours + overtime_hours * overtime_factor) * hourly_rate from attendance
) x on x.m = p.month
group by p.id, x.emp;""")
# thưởng, phạt, tạm ứng
adj = []
for e in emps:
    for m in ('2026-11-01', '2026-12-01'):
        if e['leave'] and m == '2026-12-01': continue
        b = R.choice([200000, 300000, 400000, 500000, 600000]) if R.random() < 0.18 and m == '2026-11-01' else 0
        pn = R.choice([50000, 80000, 100000, 150000]) if R.random() < 0.08 else 0
        av = R.choice([500000, 800000, 1000000, 1500000, 2000000]) if R.random() < (0.25 if m == '2026-11-01' else 0.12) else 0
        note = ('Thưởng chuyên cần' if b else ('Phạt làm hỏng hàng' if pn else ('Ứng lương' if av else None)))
        if b or pn or av: adj.append((e['phone'], m, b, pn, av, note))
P("update payroll_items i set bonus = v.b, penalty = v.p, advance = v.a, note = v.n from (values")
P(',\n'.join("  (%s, %s, %s, %s, %s, %s)" % (q(a[0]), q(a[1]), a[2], a[3], a[4], q(a[5])) for a in adj))
P(") v(ph, m, b, p, a, n) join employees e on e.phone = v.ph join payroll_periods pp on pp.month = v.m::date where i.employee_id = e.id and i.period_id = pp.id;")
as_user('owner')
P("update payroll_periods set status = 'closed' where month = '2026-11-01';")
P('-- Bỏ nhật ký thao tác sinh ra do nạp dữ liệu mẫu (tất cả mang cùng một thời điểm)')
P('delete from audit_logs;')
P('commit;')
sys.stdout.write('\n'.join(out) + '\n')
sys.stderr.write('orders=%d logs=%d att=%d scans=%d\n' % (len(orders), len(logs), len(att), len(scans)))
