-- Dữ liệu mô phỏng QLXM: xưởng 48 người (47 nữ, 1 nam), tháng 11/2026 đã chốt lương, tháng 12/2026 đang mở (đến 11/12).
-- Toàn bộ tên, số điện thoại, nhà cung cấp là bịa. Nạp vào CSDL vừa tạo bằng qlxm_schema.sql, còn trống:
--   psql "$DATABASE_URL" -f qlxm_seed.sql
-- Mật khẩu của các tài khoản mẫu nằm ở dòng seed_cfg bên dưới. Đổi trước khi nạp, và đổi lại sau khi nạp nếu dùng thật.
begin;
do $$ begin if exists (select 1 from employees) or exists (select 1 from profiles) then raise exception 'Seed chỉ nạp vào CSDL còn trống'; end if; end $$;
create temp table seed_cfg (pw text) on commit drop;
insert into seed_cfg values ('Demo@Qlxm2026');

-- Nhân viên
insert into employees (full_name, phone, zone_id, is_leader, join_date, leave_date) select v.n, v.p, z.id, v.l, v.j::date, v.lv::date from (values
  ('Lý Thị Nhàn', '0358858231', 'cut', true, '2022-02-18', null),
  ('Ngô Văn Hải', '0338189679', 'cut', false, '2020-08-11', null),
  ('Ngô Thị Thảo', '0919347629', 'cut', false, '2025-06-03', null),
  ('Đinh Thị Thanh Phượng', '0793325167', 'cut', false, '2025-02-22', null),
  ('Lương Thị Thủy', '0885404174', 'sew', true, '2019-03-11', null),
  ('Đinh Thị Ngọc', '0916985427', 'sew', false, '2022-06-07', null),
  ('Ngô Thị Hường', '0791269060', 'sew', false, '2021-04-23', null),
  ('Bùi Thị Mai Ánh', '0986571162', 'sew', false, '2023-01-09', null),
  ('Đỗ Thị Giang', '0914772607', 'sew', false, '2023-08-28', null),
  ('Lê Thị Ngọc Dung', '0785181924', 'sew', false, '2019-05-20', null),
  ('Lê Thị Thu Nga', '0833085208', 'sew', false, '2018-09-19', null),
  ('Vũ Thị Cúc', '0932597534', 'sew', false, '2025-06-25', null),
  ('Phạm Thị Thanh Cúc', '0392207124', 'sew', false, '2022-07-08', null),
  ('Bùi Thị Thắm', '0707562159', 'sew', false, '2019-09-27', null),
  ('Đinh Thị Lụa', '0984198188', 'sew', false, '2024-01-23', null),
  ('Hoàng Thị Kim Yến', '0947711429', 'sew', false, '2020-04-17', null),
  ('Mai Thị Mận', '0905132337', 'sew', false, '2021-06-18', null),
  ('Lương Thị Uyên', '0324034745', 'sew', false, '2022-01-12', null),
  ('Đỗ Thị Thủy', '0978165008', 'sew', false, '2018-04-15', null),
  ('Hoàng Thị Mai Ngân', '0889389909', 'sew', false, '2018-10-10', null),
  ('Bùi Thị Mai Linh', '0818461787', 'sew', false, '2022-04-02', null),
  ('Lê Thị Thu Quế', '0771336451', 'sew', false, '2018-11-15', null),
  ('Đinh Thị Mai', '0859087360', 'sew', false, '2022-05-06', null),
  ('Trần Thị Thanh Hương', '0376244306', 'sew', false, '2025-06-24', null),
  ('Đinh Thị Hồng Vy', '0385300254', 'sew', false, '2024-04-24', null),
  ('Nguyễn Thị Mai Kiều', '0853557158', 'sew', false, '2023-11-06', null),
  ('Nguyễn Thị Ngọc Na', '0395225634', 'sew', false, '2024-02-28', null),
  ('Vũ Thị Bích Thủy', '0855731584', 'sew', false, '2021-04-15', null),
  ('Dương Thị Kim Vy', '0972266151', 'sew', false, '2022-12-24', null),
  ('Đặng Thị Thanh Thanh', '0356402984', 'sew', false, '2022-06-13', null),
  ('Phan Thị Duyên', '0320992660', 'sew', false, '2020-05-12', null),
  ('Mai Thị Hồng Hồng', '0329906585', 'sew', false, '2022-01-26', null),
  ('Đỗ Thị Huệ', '0378592716', 'sew', false, '2019-05-01', null),
  ('Mai Thị Ngọc Thanh', '0371181271', 'sew', false, '2024-02-25', null),
  ('Phạm Thị Ngọc Nga', '0974473975', 'sew', false, '2022-06-06', '2026-11-24'),
  ('Phạm Thị Mai Nhung', '0941225962', 'sew', false, '2026-11-16', null),
  ('Bùi Thị Thanh Thủy', '0815973462', 'accessory', true, '2020-07-12', null),
  ('Vũ Thị Mai Nhàn', '0781359828', 'accessory', false, '2023-08-04', null),
  ('Vũ Thị Lụa', '0762313084', 'accessory', false, '2022-02-13', null),
  ('Ngô Thị Hoa', '0936960400', 'accessory', false, '2022-12-01', null),
  ('Phạm Thị Châu', '0382870221', 'iron', true, '2024-04-13', null),
  ('Đặng Thị Ngọc Quế', '0769219836', 'iron', false, '2025-04-19', null),
  ('Mai Thị Trang', '0839401699', 'iron', false, '2018-08-28', null),
  ('Ngô Thị Bích Thắm', '0388415514', 'iron', false, '2022-04-02', null),
  ('Mai Thị Hồng Thảo', '0797675278', 'pack', true, '2022-02-11', null),
  ('Dương Thị Thơm', '0366229062', 'pack', false, '2018-11-11', null),
  ('Đỗ Thị Thanh Nhung', '0397530579', 'pack', false, '2024-11-04', null),
  ('Lê Thị Kim Ngân', '0944169241', 'pack', false, '2021-05-01', null)
) v(n, p, z, l, j, lv) join zones z on z.code = v.z;

-- Tài khoản
insert into profiles (id, role, full_name) values
  ('fab0418f-8958-50e7-999e-cee8582f2db6', 'owner', 'Lê Thị Minh Hạnh'),
  ('7f9d7016-67aa-5ac1-830c-450ec1cc4ab2', 'manager', 'Trần Thị Thanh Hà'),
  ('433f14d6-6882-5f5c-888c-63b8ddaf4424', 'storekeeper', 'Phạm Thị Bích Ngọc'),
  ('8f23da57-b4ce-54df-bf4f-e611c1242bef', 'accountant', 'Đỗ Thị Kim Oanh');
insert into profiles (id, role, employee_id) select v.i::uuid, v.r::app_role, e.id from (values
  ('d471c467-7420-558f-a86c-215e6505a49f', 'leader', '0358858231'),
  ('f7c1209d-4078-5527-9496-19745dbe070c', 'leader', '0885404174'),
  ('c994c556-85a3-51ea-93b4-4b4a943c1c03', 'leader', '0815973462'),
  ('62fe467b-df36-541c-a633-1ba674692e2e', 'leader', '0382870221'),
  ('7d5c422f-fb77-58f7-9480-9e221becf2f1', 'leader', '0797675278'),
  ('45b6359c-c9cd-5f49-b054-8c89b03ff588', 'worker', '0984198188')) v(i, r, p) join employees e on e.phone = v.p;
insert into credentials (profile_id, email, password_hash) select v.i::uuid, v.m || '@qlxm.local', crypt((select pw from seed_cfg), gen_salt('bf', 10)) from (values
  ('fab0418f-8958-50e7-999e-cee8582f2db6', 'chuxuong'),
  ('7f9d7016-67aa-5ac1-830c-450ec1cc4ab2', 'quanly'),
  ('433f14d6-6882-5f5c-888c-63b8ddaf4424', 'thukho'),
  ('8f23da57-b4ce-54df-bf4f-e611c1242bef', 'ketoan'),
  ('d471c467-7420-558f-a86c-215e6505a49f', 'totruong.cat'),
  ('f7c1209d-4078-5527-9496-19745dbe070c', 'totruong.may'),
  ('c994c556-85a3-51ea-93b4-4b4a943c1c03', 'totruong.phulieu'),
  ('62fe467b-df36-541c-a633-1ba674692e2e', 'totruong.la'),
  ('7d5c422f-fb77-58f7-9480-9e221becf2f1', 'totruong.donggoi'),
  ('45b6359c-c9cd-5f49-b054-8c89b03ff588', 'nhanvien.may')) v(i, m);
select set_config('app.user_id', 'fab0418f-8958-50e7-999e-cee8582f2db6', true);

-- Mã hàng và đơn giá
insert into products (code, name, description) values
  ('V01', 'Váy xếp ly 12 ly', 'Váy xếp 12 ly đều, lưng thun, dài qua gối'),
  ('V02', 'Váy chữ A lưng thun', 'Váy chữ A, lưng thun bản 4 cm'),
  ('V03', 'Váy bút chì ôm', 'Váy ôm xẻ sau, khóa kéo giấu'),
  ('V04', 'Váy xòe xếp ly dài', 'Váy xòe dài, xếp ly nhuyễn'),
  ('V05', 'Váy suông cổ tròn', 'Váy suông tay lỡ, cổ tròn'),
  ('V06', 'Váy jean chữ A', 'Váy jean cúc trước'),
  ('V07', 'Váy voan hai lớp', 'Váy voan hai lớp, lót rời'),
  ('V08', 'Váy xếp ly 12 ly lụa', 'Váy lụa xếp 12 ly nhuyễn, đòi hỏi tay nghề cao'),
  ('V09', 'Váy đuôi cá nhún tầng', 'Váy đuôi cá nhiều tầng nhún'),
  ('V10', 'Váy xòe tầng ren', 'Váy xòe ba tầng phối ren'),
  ('V11', 'Váy linen quấn', 'Váy quấn buộc eo'),
  ('V12', 'Váy yếm kaki', 'Váy yếm, dây chéo sau lưng'),
  ('V13', 'Váy ngắn xếp ly tennis', 'Váy ngắn xếp ly, kèm quần trong'),
  ('V14', 'Váy midi cúc trước', 'Váy midi cài cúc suốt thân'),
  ('Q01', 'Quần culottes ống rộng', 'Quần lửng ống rộng, lưng thun'),
  ('Q02', 'Quần tây ống đứng', 'Quần tây công sở, có lót'),
  ('Q03', 'Quần jean ống suông', 'Quần jean mềm lưng cao'),
  ('Q04', 'Quần short kaki', 'Quần short kaki túi chéo'),
  ('Q05', 'Quần baggy', 'Quần baggy kaki'),
  ('Q06', 'Quần ống loe xẻ', 'Quần ống loe xẻ gấu, ly nổi'),
  ('Q07', 'Quần lụa suông', 'Quần lụa satin suông'),
  ('Q08', 'Quần legging thun', 'Quần legging cạp cao'),
  ('A01', 'Áo sơ mi cổ nơ', 'Áo sơ mi voan cổ nơ'),
  ('A02', 'Áo kiểu tay phồng', 'Áo kiểu voan tay phồng'),
  ('A03', 'Áo vest nữ', 'Áo vest một lớp có lót');
insert into piece_rates (product_id, rate, effective_from) select p.id, v.r, v.d::date from (values
  ('V01', 12000, '2026-01-01'),
  ('V02', 10500, '2026-01-01'),
  ('V03', 11000, '2026-01-01'),
  ('V04', 13000, '2026-01-01'),
  ('V05', 12500, '2026-01-01'),
  ('V06', 11500, '2026-01-01'),
  ('V07', 13500, '2026-01-01'),
  ('V08', 15000, '2026-01-01'),
  ('V09', 15000, '2026-01-01'),
  ('V10', 14500, '2026-01-01'),
  ('V11', 12000, '2026-01-01'),
  ('V12', 11000, '2026-01-01'),
  ('V13', 10000, '2026-01-01'),
  ('V14', 13500, '2026-01-01'),
  ('Q01', 10000, '2026-01-01'),
  ('Q02', 11500, '2026-01-01'),
  ('Q03', 12500, '2026-01-01'),
  ('Q04', 9500, '2026-01-01'),
  ('Q05', 10500, '2026-01-01'),
  ('Q06', 14000, '2026-01-01'),
  ('Q07', 11000, '2026-01-01'),
  ('Q08', 9000, '2026-01-01'),
  ('A01', 10000, '2026-01-01'),
  ('A02', 9500, '2026-01-01'),
  ('A03', 14500, '2026-01-01'),
  ('V01', 12500, '2026-11-16')) v(c, r, d) join products p on p.code = v.c;
insert into hourly_rates (zone_id, rate, overtime_factor, effective_from) select z.id, v.r, 1.5, v.d::date from (values
  ('cut', 30000, '2026-01-01'), ('accessory', 25000, '2026-01-01'), ('iron', 27000, '2026-01-01'), ('iron', 28000, '2026-12-01'), ('pack', 25000, '2026-01-01')
) v(z, r, d) join zones z on z.code = v.z;
select set_config('app.user_id', '433f14d6-6882-5f5c-888c-63b8ddaf4424', true);

-- Vải, nhà cung cấp, định mức, phụ liệu
insert into suppliers (name, phone, note) values
  ('Vải sợi Thành Đạt', '0813466829', 'Giao hàng thứ Ba, thứ Sáu'),
  ('Công ty TNHH Dệt Minh Phát', '0705150528', 'Vải lụa, voan'),
  ('Cửa hàng vải Hồng Loan', '0908279307', 'Vải lẻ, lấy nhanh trong ngày'),
  ('Phụ liệu may Ánh Dương', '0363104588', 'Nút, khóa, chun, nhãn');
insert into fabrics (code, name, color, unit, min_stock) values
  ('F01', 'Kaki thun', 'Đen', 'meter', 39.0),
  ('F02', 'Kaki thun', 'Be', 'meter', 30.0),
  ('F03', 'Voan lụa', 'Trắng', 'meter', 220.0),
  ('F04', 'Voan hoa nhí', 'Xanh nhạt', 'meter', 239.0),
  ('F05', 'Lụa satin', 'Kem', 'meter', 175.0),
  ('F06', 'Tuyết mưa', 'Đen', 'meter', 765.0),
  ('F07', 'Cotton đũi', 'Nâu đất', 'meter', 92.0),
  ('F08', 'Linen', 'Xám tro', 'meter', 126.0),
  ('F09', 'Vải lót', 'Đen', 'meter', 158.0),
  ('F10', 'Jean mềm', 'Xanh đậm', 'meter', 156.0),
  ('F11', 'Chiffon', 'Hồng phấn', 'meter', 566.0),
  ('F12', 'Ren hoa', 'Trắng', 'meter', 30.0),
  ('F13', 'Thun cotton', 'Trắng', 'roll', 70.0);
insert into fabric_norms (product_id, fabric_id, qty_per_unit) select p.id, f.id, v.n from (values
  ('V01', 'F06', 1.6),
  ('V01', 'F09', 0.9),
  ('V02', 'F01', 1.3),
  ('V03', 'F06', 1.1),
  ('V03', 'F09', 0.8),
  ('V04', 'F04', 2.0),
  ('V04', 'F09', 1.2),
  ('V05', 'F07', 1.7),
  ('V06', 'F10', 1.2),
  ('V07', 'F03', 2.2),
  ('V07', 'F11', 1.0),
  ('V08', 'F05', 2.1),
  ('V08', 'F09', 1.1),
  ('V09', 'F03', 2.4),
  ('V09', 'F09', 1.3),
  ('V10', 'F03', 2.2),
  ('V10', 'F12', 0.6),
  ('V10', 'F11', 1.0),
  ('V11', 'F08', 1.9),
  ('V12', 'F02', 1.4),
  ('V13', 'F02', 0.9),
  ('V14', 'F07', 1.9),
  ('Q01', 'F08', 1.5),
  ('Q02', 'F06', 1.5),
  ('Q02', 'F09', 0.4),
  ('Q03', 'F10', 1.6),
  ('Q04', 'F01', 0.9),
  ('Q05', 'F02', 1.5),
  ('Q06', 'F06', 1.7),
  ('Q07', 'F05', 1.6),
  ('Q08', 'F01', 1.0),
  ('A01', 'F03', 1.4),
  ('A02', 'F04', 1.3),
  ('A03', 'F06', 1.5),
  ('A03', 'F09', 1.0)) v(p, f, n) join products p on p.code = v.p join fabrics f on f.code = v.f;
insert into accessories (code, name, unit, min_stock) values
  ('P01', 'Cúc nhựa 15 mm', 'cái', 1138),
  ('P02', 'Khóa kéo 18 cm', 'cái', 51),
  ('P03', 'Chun lưng bản 4 cm', 'cuộn', 50),
  ('P04', 'Chỉ may đen', 'cuộn', 50),
  ('P05', 'Nhãn mác', 'cái', 50),
  ('P06', 'Túi nilon đóng gói', 'cái', 450),
  ('P07', 'Thẻ bài', 'cái', 371),
  ('P08', 'Ren viền', 'cuộn', 222);
select set_config('app.user_id', '7f9d7016-67aa-5ac1-830c-450ec1cc4ab2', true);

-- Lệnh sản xuất
insert into production_orders (code, product_id, quantity, due_date, note, created_at) select v.c, p.id, v.q, v.d::date, v.n, v.t::timestamptz from (values
  ('LSX-2610-001', 'Q06', 64, '2026-11-18', 'Khách sỉ chợ Tân Bình', '2026-10-28 08:30:00+07'),
  ('LSX-2610-002', 'A03', 103, '2026-11-10', 'Đơn shop Thu Hà', '2026-10-28 08:30:00+07'),
  ('LSX-2610-003', 'Q04', 265, '2026-11-18', 'Khách sỉ chợ Tân Bình', '2026-10-28 08:30:00+07'),
  ('LSX-2610-004', 'V09', 63, '2026-11-09', 'Đơn shop Ngọc Lan', '2026-10-29 08:30:00+07'),
  ('LSX-2610-005', 'V04', 221, '2026-11-08', 'Khách sỉ chợ Tân Bình', '2026-10-29 08:30:00+07'),
  ('LSX-2610-006', 'V14', 262, '2026-11-18', null, '2026-10-30 08:30:00+07'),
  ('LSX-2610-007', 'Q03', 322, '2026-11-19', 'Đơn gấp, giao sớm', '2026-10-30 08:30:00+07'),
  ('LSX-2610-008', 'A01', 327, '2026-11-10', 'Đơn gấp, giao sớm', '2026-10-30 08:30:00+07'),
  ('LSX-2611-001', 'V09', 111, '2026-11-16', 'Khách sỉ Hà Nội', '2026-11-01 08:30:00+07'),
  ('LSX-2611-002', 'V10', 116, '2026-11-14', 'Khách quen shop Mai Anh', '2026-11-01 08:30:00+07'),
  ('LSX-2611-003', 'V04', 349, '2026-11-13', 'Khách sỉ chợ Tân Bình', '2026-11-01 08:30:00+07'),
  ('LSX-2611-004', 'V10', 168, '2026-11-15', 'Đơn gấp, giao sớm', '2026-11-02 08:30:00+07'),
  ('LSX-2611-005', 'V06', 342, '2026-11-10', 'Khách sỉ Hà Nội', '2026-11-02 08:30:00+07'),
  ('LSX-2611-006', 'Q03', 419, '2026-11-21', 'Khách quen shop Mai Anh', '2026-11-02 08:30:00+07'),
  ('LSX-2611-007', 'A01', 525, '2026-11-17', null, '2026-11-02 08:30:00+07'),
  ('LSX-2611-008', 'V01', 619, '2026-11-09', 'Hàng xuất bán online', '2026-11-02 08:30:00+07'),
  ('LSX-2611-009', 'V10', 132, '2026-11-15', null, '2026-11-03 08:30:00+07'),
  ('LSX-2611-010', 'Q04', 324, '2026-11-13', 'Đơn shop Ngọc Lan', '2026-11-03 08:30:00+07'),
  ('LSX-2611-011', 'Q04', 368, '2026-11-15', 'Khách sỉ Hà Nội', '2026-11-03 08:30:00+07'),
  ('LSX-2611-012', 'A01', 446, '2026-11-15', 'Khách sỉ Hà Nội', '2026-11-03 08:30:00+07'),
  ('LSX-2611-013', 'Q03', 575, '2026-11-17', 'Đơn shop Ngọc Lan', '2026-11-03 08:30:00+07'),
  ('LSX-2611-014', 'Q06', 62, '2026-11-18', 'Khách quen shop Mai Anh', '2026-11-04 08:30:00+07'),
  ('LSX-2611-015', 'V04', 310, '2026-11-16', null, '2026-11-04 08:30:00+07'),
  ('LSX-2611-016', 'V08', 136, '2026-11-24', 'Đơn shop Thu Hà', '2026-11-05 08:30:00+07'),
  ('LSX-2611-017', 'V11', 305, '2026-11-22', null, '2026-11-05 08:30:00+07'),
  ('LSX-2611-018', 'V07', 331, '2026-11-20', null, '2026-11-05 08:30:00+07'),
  ('LSX-2611-019', 'Q05', 419, '2026-11-18', 'Khách sỉ chợ Tân Bình', '2026-11-05 08:30:00+07'),
  ('LSX-2611-020', 'V03', 584, '2026-11-19', 'Khách sỉ chợ Tân Bình', '2026-11-06 08:30:00+07'),
  ('LSX-2611-021', 'Q07', 392, '2026-11-22', null, '2026-11-07 08:30:00+07'),
  ('LSX-2611-022', 'V08', 104, '2026-11-18', 'Khách quen shop Mai Anh', '2026-11-08 08:30:00+07'),
  ('LSX-2611-023', 'Q06', 82, '2026-11-28', 'Hàng xuất bán online', '2026-11-09 08:30:00+07'),
  ('LSX-2611-024', 'V09', 83, '2026-11-24', 'Khách quen shop Mai Anh', '2026-11-09 08:30:00+07'),
  ('LSX-2611-025', 'Q08', 266, '2026-11-25', 'Khách sỉ Hà Nội', '2026-11-09 08:30:00+07'),
  ('LSX-2611-026', 'Q03', 526, '2026-11-25', 'Đơn gấp, giao sớm', '2026-11-09 08:30:00+07'),
  ('LSX-2611-027', 'Q06', 148, '2026-11-28', 'Đơn shop Thu Hà', '2026-11-10 08:30:00+07'),
  ('LSX-2611-028', 'V14', 246, '2026-11-25', null, '2026-11-10 08:30:00+07'),
  ('LSX-2611-029', 'Q08', 326, '2026-11-24', 'Đơn shop Thu Hà', '2026-11-10 08:30:00+07'),
  ('LSX-2611-030', 'A01', 387, '2026-11-22', 'Khách quen shop Mai Anh', '2026-11-10 08:30:00+07'),
  ('LSX-2611-031', 'Q03', 410, '2026-11-18', 'Đơn shop Ngọc Lan', '2026-11-10 08:30:00+07'),
  ('LSX-2611-032', 'V12', 479, '2026-11-28', 'Hàng xuất bán online', '2026-11-10 08:30:00+07'),
  ('LSX-2611-033', 'V03', 460, '2026-12-01', null, '2026-11-11 08:30:00+07'),
  ('LSX-2611-034', 'V01', 482, '2026-11-28', 'Đơn shop Ngọc Lan', '2026-11-11 08:30:00+07'),
  ('LSX-2611-035', 'V01', 290, '2026-11-21', 'Hàng xuất bán online', '2026-11-12 08:30:00+07'),
  ('LSX-2611-036', 'V03', 560, '2026-11-26', 'Đơn shop Ngọc Lan', '2026-11-12 08:30:00+07'),
  ('LSX-2611-037', 'A03', 101, '2026-11-21', 'Đơn shop Thu Hà', '2026-11-13 08:30:00+07'),
  ('LSX-2611-038', 'Q06', 156, '2026-11-25', null, '2026-11-14 08:30:00+07'),
  ('LSX-2611-039', 'Q01', 205, '2026-11-26', 'Khách sỉ chợ Tân Bình', '2026-11-14 08:30:00+07'),
  ('LSX-2611-040', 'V02', 223, '2026-12-01', 'Khách sỉ Hà Nội', '2026-11-14 08:30:00+07'),
  ('LSX-2611-041', 'V12', 315, '2026-11-29', 'Đơn shop Ngọc Lan', '2026-11-14 08:30:00+07'),
  ('LSX-2611-042', 'Q03', 502, '2026-11-24', 'Khách quen shop Mai Anh', '2026-11-14 08:30:00+07'),
  ('LSX-2611-043', 'Q01', 272, '2026-11-26', 'Khách sỉ Hà Nội', '2026-11-15 08:30:00+07'),
  ('LSX-2611-044', 'Q03', 359, '2026-12-03', 'Đơn gấp, giao sớm', '2026-11-15 08:30:00+07'),
  ('LSX-2611-045', 'A02', 404, '2026-11-29', 'Khách quen shop Mai Anh', '2026-11-15 08:30:00+07'),
  ('LSX-2611-046', 'V01', 492, '2026-11-30', 'Đơn shop Thu Hà', '2026-11-15 08:30:00+07'),
  ('LSX-2611-047', 'Q03', 602, '2026-11-27', null, '2026-11-15 08:30:00+07'),
  ('LSX-2611-048', 'V10', 86, '2026-11-27', 'Đơn shop Thu Hà', '2026-11-16 08:30:00+07'),
  ('LSX-2611-049', 'V14', 235, '2026-11-29', 'Đơn gấp, giao sớm', '2026-11-16 08:30:00+07'),
  ('LSX-2611-050', 'V10', 65, '2026-11-30', 'Hàng xuất bán online', '2026-11-17 08:30:00+07'),
  ('LSX-2611-051', 'V06', 303, '2026-12-04', 'Đơn shop Thu Hà', '2026-11-17 08:30:00+07'),
  ('LSX-2611-052', 'Q06', 138, '2026-12-03', 'Khách sỉ chợ Tân Bình', '2026-11-18 08:30:00+07'),
  ('LSX-2611-053', 'V14', 253, '2026-11-29', 'Khách quen shop Mai Anh', '2026-11-18 08:30:00+07'),
  ('LSX-2611-054', 'Q03', 257, '2026-11-26', null, '2026-11-18 08:30:00+07'),
  ('LSX-2611-055', 'Q01', 416, '2026-11-28', null, '2026-11-18 08:30:00+07'),
  ('LSX-2611-056', 'V09', 91, '2026-12-06', 'Khách quen shop Mai Anh', '2026-11-19 08:30:00+07'),
  ('LSX-2611-057', 'V01', 266, '2026-12-01', 'Khách quen shop Mai Anh', '2026-11-19 08:30:00+07'),
  ('LSX-2611-058', 'V14', 397, '2026-11-27', 'Khách sỉ chợ Tân Bình', '2026-11-19 08:30:00+07'),
  ('LSX-2611-059', 'Q08', 461, '2026-11-28', 'Hàng xuất bán online', '2026-11-19 08:30:00+07'),
  ('LSX-2611-060', 'V10', 107, '2026-12-02', 'Đơn shop Ngọc Lan', '2026-11-20 08:30:00+07'),
  ('LSX-2611-061', 'Q01', 279, '2026-12-05', 'Đơn shop Thu Hà', '2026-11-20 08:30:00+07'),
  ('LSX-2611-062', 'A01', 462, '2026-11-29', 'Khách sỉ Hà Nội', '2026-11-20 08:30:00+07'),
  ('LSX-2611-063', 'V02', 525, '2026-12-04', 'Đơn gấp, giao sớm', '2026-11-20 08:30:00+07'),
  ('LSX-2611-064', 'V08', 157, '2026-12-01', null, '2026-11-21 08:30:00+07'),
  ('LSX-2611-065', 'V04', 631, '2026-12-09', 'Đơn gấp, giao sớm', '2026-11-21 08:30:00+07'),
  ('LSX-2611-066', 'V03', 285, '2026-12-09', 'Khách quen shop Mai Anh', '2026-11-22 08:30:00+07'),
  ('LSX-2611-067', 'V08', 99, '2026-12-07', 'Đơn shop Ngọc Lan', '2026-11-23 08:30:00+07'),
  ('LSX-2611-068', 'V08', 102, '2026-12-11', 'Đơn shop Ngọc Lan', '2026-11-23 08:30:00+07'),
  ('LSX-2611-069', 'Q04', 383, '2026-12-02', 'Đơn shop Ngọc Lan', '2026-11-23 08:30:00+07'),
  ('LSX-2611-070', 'V02', 587, '2026-12-09', 'Khách sỉ Hà Nội', '2026-11-23 08:30:00+07'),
  ('LSX-2611-071', 'V08', 119, '2026-12-09', 'Khách sỉ Hà Nội', '2026-11-24 08:30:00+07'),
  ('LSX-2611-072', 'A01', 190, '2026-12-08', 'Hàng xuất bán online', '2026-11-24 08:30:00+07'),
  ('LSX-2611-073', 'Q02', 311, '2026-12-07', 'Hàng xuất bán online', '2026-11-24 08:30:00+07'),
  ('LSX-2611-074', 'V07', 340, '2026-12-11', 'Khách sỉ chợ Tân Bình', '2026-11-24 08:30:00+07'),
  ('LSX-2611-075', 'V11', 351, '2026-12-11', 'Đơn shop Ngọc Lan', '2026-11-25 08:30:00+07'),
  ('LSX-2611-076', 'Q07', 408, '2026-12-03', 'Khách quen shop Mai Anh', '2026-11-25 08:30:00+07'),
  ('LSX-2611-077', 'Q02', 417, '2026-12-06', 'Khách sỉ Hà Nội', '2026-11-25 08:30:00+07'),
  ('LSX-2611-078', 'V14', 518, '2026-12-06', 'Đơn gấp, giao sớm', '2026-11-25 08:30:00+07'),
  ('LSX-2611-079', 'V02', 419, '2026-12-12', null, '2026-11-26 08:30:00+07'),
  ('LSX-2611-080', 'Q01', 419, '2026-12-08', 'Khách quen shop Mai Anh', '2026-11-27 08:30:00+07'),
  ('LSX-2611-081', 'V08', 106, '2026-12-06', 'Hàng xuất bán online', '2026-11-28 08:30:00+07'),
  ('LSX-2611-082', 'V03', 213, '2026-12-09', 'Hàng xuất bán online', '2026-11-28 08:30:00+07'),
  ('LSX-2611-083', 'V03', 291, '2026-12-07', 'Khách sỉ Hà Nội', '2026-11-28 08:30:00+07'),
  ('LSX-2611-084', 'Q04', 346, '2026-12-18', null, '2026-11-28 08:30:00+07'),
  ('LSX-2611-085', 'V03', 486, '2026-12-16', 'Đơn shop Thu Hà', '2026-11-28 08:30:00+07'),
  ('LSX-2611-086', 'Q03', 290, '2026-12-17', 'Khách sỉ chợ Tân Bình', '2026-11-29 08:30:00+07'),
  ('LSX-2611-087', 'Q03', 374, '2026-12-11', 'Khách sỉ chợ Tân Bình', '2026-11-29 08:30:00+07'),
  ('LSX-2611-088', 'V10', 92, '2026-12-16', 'Hàng xuất bán online', '2026-11-30 08:30:00+07'),
  ('LSX-2611-089', 'V09', 125, '2026-12-10', 'Hàng xuất bán online', '2026-11-30 08:30:00+07'),
  ('LSX-2611-090', 'V04', 331, '2026-12-13', 'Đơn shop Thu Hà', '2026-11-30 08:30:00+07'),
  ('LSX-2611-091', 'V03', 360, '2026-12-09', 'Đơn gấp, giao sớm', '2026-11-30 08:30:00+07'),
  ('LSX-2611-092', 'V05', 390, '2026-12-14', 'Khách sỉ chợ Tân Bình', '2026-11-30 08:30:00+07'),
  ('LSX-2612-001', 'A03', 137, '2026-12-18', 'Khách sỉ Hà Nội', '2026-12-01 08:30:00+07'),
  ('LSX-2612-002', 'Q03', 211, '2026-12-09', 'Khách quen shop Mai Anh', '2026-12-02 08:30:00+07'),
  ('LSX-2612-003', 'V07', 409, '2026-12-10', 'Đơn gấp, giao sớm', '2026-12-02 08:30:00+07'),
  ('LSX-2612-004', 'V14', 410, '2026-12-11', 'Đơn shop Ngọc Lan', '2026-12-02 08:30:00+07'),
  ('LSX-2612-005', 'Q03', 420, '2026-12-14', 'Khách sỉ Hà Nội', '2026-12-02 08:30:00+07'),
  ('LSX-2612-006', 'V04', 442, '2026-12-14', 'Khách sỉ chợ Tân Bình', '2026-12-02 08:30:00+07'),
  ('LSX-2612-007', 'A03', 62, '2026-12-11', 'Hàng xuất bán online', '2026-12-03 08:30:00+07'),
  ('LSX-2612-008', 'V02', 370, '2026-12-22', 'Khách sỉ chợ Tân Bình', '2026-12-03 08:30:00+07'),
  ('LSX-2612-009', 'Q06', 109, '2026-12-19', null, '2026-12-04 08:30:00+07'),
  ('LSX-2612-010', 'V06', 685, '2026-12-11', null, '2026-12-04 08:30:00+07'),
  ('LSX-2612-011', 'Q03', 163, '2026-12-22', 'Khách sỉ Hà Nội', '2026-12-05 08:30:00+07'),
  ('LSX-2612-012', 'V02', 303, '2026-12-21', 'Hàng xuất bán online', '2026-12-05 08:30:00+07'),
  ('LSX-2612-013', 'A03', 129, '2026-12-25', null, '2026-12-06 08:30:00+07'),
  ('LSX-2612-014', 'A02', 362, '2026-12-18', 'Khách sỉ chợ Tân Bình', '2026-12-06 08:30:00+07'),
  ('LSX-2612-015', 'Q07', 456, '2026-12-21', 'Đơn gấp, giao sớm', '2026-12-06 08:30:00+07'),
  ('LSX-2612-016', 'V09', 64, '2026-12-23', 'Khách quen shop Mai Anh', '2026-12-07 08:30:00+07'),
  ('LSX-2612-017', 'Q07', 249, '2026-12-24', null, '2026-12-07 08:30:00+07'),
  ('LSX-2612-018', 'Q03', 252, '2026-12-26', 'Đơn shop Thu Hà', '2026-12-07 08:30:00+07'),
  ('LSX-2612-019', 'Q07', 294, '2026-12-22', null, '2026-12-07 08:30:00+07'),
  ('LSX-2612-020', 'V06', 492, '2026-12-23', 'Khách sỉ Hà Nội', '2026-12-07 08:30:00+07'),
  ('LSX-2612-021', 'V08', 63, '2026-12-22', 'Đơn gấp, giao sớm', '2026-12-08 08:30:00+07'),
  ('LSX-2612-022', 'V10', 133, '2026-12-19', 'Hàng xuất bán online', '2026-12-08 08:30:00+07'),
  ('LSX-2612-023', 'V05', 243, '2026-12-24', null, '2026-12-08 08:30:00+07'),
  ('LSX-2612-024', 'V04', 243, '2026-12-10', 'Đơn gấp, trễ hạn do thiếu vải voan', '2026-12-08 08:30:00+07'),
  ('LSX-2612-025', 'V02', 329, '2026-12-17', 'Khách quen shop Mai Anh', '2026-12-08 08:30:00+07'),
  ('LSX-2612-026', 'V02', 333, '2026-12-18', null, '2026-12-08 08:30:00+07'),
  ('LSX-2612-027', 'Q07', 365, '2026-12-20', 'Khách quen shop Mai Anh', '2026-12-08 08:30:00+07'),
  ('LSX-2612-028', 'Q03', 318, '2026-12-22', 'Khách sỉ chợ Tân Bình', '2026-12-09 08:30:00+07'),
  ('LSX-2612-029', 'V04', 425, '2026-12-16', 'Đơn shop Thu Hà', '2026-12-09 08:30:00+07'),
  ('LSX-2612-030', 'A02', 187, '2026-12-24', null, '2026-12-10 08:30:00+07'),
  ('LSX-2612-031', 'V08', 96, '2026-12-30', 'Mẫu lụa khó, giao thợ tay nghề cao', '2026-12-11 08:30:00+07'),
  ('LSX-2612-032', 'V02', 412, '2026-12-28', 'Đơn shop Thu Hà', '2026-12-11 08:30:00+07')) v(c, p, q, d, n, t) join products p on p.code = v.p;
select set_config('app.user_id', '433f14d6-6882-5f5c-888c-63b8ddaf4424', true);

-- Phiếu nhập, phiếu xuất vải (theo thứ tự thời gian để kiểm tra tồn kho đúng)
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-001', (select id from suppliers order by id offset 1 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 187.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-002', (select id from suppliers order by id offset 0 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F02', 287.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-003', (select id from suppliers order by id offset 2 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 232.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-004', (select id from suppliers order by id offset 2 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 287.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-005', (select id from suppliers order by id offset 3 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 223.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-006', (select id from suppliers order by id offset 2 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 386.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-007', (select id from suppliers order by id offset 3 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 333.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-008', (select id from suppliers order by id offset 3 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 261.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-009', (select id from suppliers order by id offset 2 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 250.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-010', (select id from suppliers order by id offset 1 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 260.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-011', (select id from suppliers order by id offset 0 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F11', 207.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-012', (select id from suppliers order by id offset 2 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F12', 237.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-013', (select id from suppliers order by id offset 2 limit 1), '2026-10-26'::date, 'Nhập đầu kỳ', timestamptz '2026-10-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F13', 198.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-014', (select id from suppliers order by id offset 3 limit 1), '2026-10-30'::date, null, timestamptz '2026-10-30 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 479.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-015', (select id from suppliers order by id offset 0 limit 1), '2026-10-30'::date, null, timestamptz '2026-10-30 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 588.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-016', (select id from suppliers order by id offset 1 limit 1), '2026-10-30'::date, null, timestamptz '2026-10-30 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 426.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-017', (select id from suppliers order by id offset 3 limit 1), '2026-10-30'::date, null, timestamptz '2026-10-30 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 806.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-018', (select id from suppliers order by id offset 1 limit 1), '2026-10-30'::date, null, timestamptz '2026-10-30 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 770.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-019', (select id from suppliers order by id offset 2 limit 1), '2026-10-31'::date, null, timestamptz '2026-10-31 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 847.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-020', (select id from suppliers order by id offset 0 limit 1), '2026-10-31'::date, null, timestamptz '2026-10-31 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 1191.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2610-021', (select id from suppliers order by id offset 3 limit 1), '2026-10-31'::date, null, timestamptz '2026-10-31 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 636.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2610-001', (select id from production_orders where code = 'LSX-2610-001'), '2026-10-31'::date, null, timestamptz '2026-10-31 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 109.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2610-002', (select id from production_orders where code = 'LSX-2610-002'), '2026-10-31'::date, null, timestamptz '2026-10-31 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 159.1), ('F09', 103.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2610-003', (select id from production_orders where code = 'LSX-2610-003'), '2026-10-31'::date, null, timestamptz '2026-10-31 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 245.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2610-004', (select id from production_orders where code = 'LSX-2610-004'), '2026-10-31'::date, null, timestamptz '2026-10-31 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 152.7), ('F09', 81.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2610-005', (select id from production_orders where code = 'LSX-2610-005'), '2026-10-31'::date, null, timestamptz '2026-10-31 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 442.0), ('F09', 265.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2610-006', (select id from production_orders where code = 'LSX-2610-006'), '2026-10-31'::date, null, timestamptz '2026-10-31 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 497.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2610-007', (select id from production_orders where code = 'LSX-2610-008'), '2026-10-31'::date, null, timestamptz '2026-10-31 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 462.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-001', (select id from suppliers order by id offset 3 limit 1), '2026-11-02'::date, null, timestamptz '2026-11-02 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 926.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-001', (select id from production_orders where code = 'LSX-2610-007'), '2026-11-02'::date, null, timestamptz '2026-11-02 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 541.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-002', (select id from production_orders where code = 'LSX-2611-001'), '2026-11-02'::date, null, timestamptz '2026-11-02 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 266.4), ('F09', 148.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-003', (select id from production_orders where code = 'LSX-2611-008'), '2026-11-02'::date, null, timestamptz '2026-11-02 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 990.4), ('F09', 568.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-002', (select id from suppliers order by id offset 0 limit 1), '2026-11-03'::date, null, timestamptz '2026-11-03 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 1076.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-003', (select id from suppliers order by id offset 2 limit 1), '2026-11-03'::date, null, timestamptz '2026-11-03 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 617.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-004', (select id from suppliers order by id offset 0 limit 1), '2026-11-03'::date, null, timestamptz '2026-11-03 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 480.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-005', (select id from suppliers order by id offset 3 limit 1), '2026-11-03'::date, null, timestamptz '2026-11-03 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F11', 336.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-006', (select id from suppliers order by id offset 2 limit 1), '2026-11-03'::date, null, timestamptz '2026-11-03 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 749.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-004', (select id from production_orders where code = 'LSX-2611-005'), '2026-11-03'::date, null, timestamptz '2026-11-03 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 422.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-005', (select id from production_orders where code = 'LSX-2611-010'), '2026-11-03'::date, null, timestamptz '2026-11-03 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 297.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-006', (select id from production_orders where code = 'LSX-2611-012'), '2026-11-03'::date, null, timestamptz '2026-11-03 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 643.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-007', (select id from suppliers order by id offset 0 limit 1), '2026-11-04'::date, null, timestamptz '2026-11-04 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 878.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-008', (select id from suppliers order by id offset 0 limit 1), '2026-11-04'::date, null, timestamptz '2026-11-04 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 1045.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-009', (select id from suppliers order by id offset 1 limit 1), '2026-11-04'::date, null, timestamptz '2026-11-04 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 700.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-007', (select id from production_orders where code = 'LSX-2611-002'), '2026-11-04'::date, null, timestamptz '2026-11-04 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 260.3), ('F12', 69.6), ('F11', 116.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-008', (select id from production_orders where code = 'LSX-2611-003'), '2026-11-04'::date, null, timestamptz '2026-11-04 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 698.0), ('F09', 427.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-009', (select id from production_orders where code = 'LSX-2611-004'), '2026-11-04'::date, null, timestamptz '2026-11-04 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 369.6), ('F12', 103.8), ('F11', 171.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-010', (select id from production_orders where code = 'LSX-2611-006'), '2026-11-04'::date, null, timestamptz '2026-11-04 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 670.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-010', (select id from suppliers order by id offset 1 limit 1), '2026-11-05'::date, null, timestamptz '2026-11-05 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F12', 317.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-011', (select id from suppliers order by id offset 0 limit 1), '2026-11-05'::date, null, timestamptz '2026-11-05 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 469.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-012', (select id from suppliers order by id offset 1 limit 1), '2026-11-05'::date, null, timestamptz '2026-11-05 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 544.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-011', (select id from production_orders where code = 'LSX-2611-007'), '2026-11-05'::date, null, timestamptz '2026-11-05 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 742.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-012', (select id from production_orders where code = 'LSX-2611-013'), '2026-11-05'::date, null, timestamptz '2026-11-05 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 910.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-013', (select id from production_orders where code = 'LSX-2611-014'), '2026-11-05'::date, null, timestamptz '2026-11-05 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 108.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-014', (select id from production_orders where code = 'LSX-2611-017'), '2026-11-05'::date, null, timestamptz '2026-11-05 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 596.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-013', (select id from suppliers order by id offset 0 limit 1), '2026-11-06'::date, null, timestamptz '2026-11-06 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 443.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-014', (select id from suppliers order by id offset 3 limit 1), '2026-11-06'::date, null, timestamptz '2026-11-06 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 882.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-015', (select id from suppliers order by id offset 0 limit 1), '2026-11-06'::date, null, timestamptz '2026-11-06 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F11', 548.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-016', (select id from suppliers order by id offset 0 limit 1), '2026-11-06'::date, null, timestamptz '2026-11-06 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F02', 696.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-017', (select id from suppliers order by id offset 1 limit 1), '2026-11-06'::date, null, timestamptz '2026-11-06 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 929.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-018', (select id from suppliers order by id offset 2 limit 1), '2026-11-06'::date, null, timestamptz '2026-11-06 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 556.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-015', (select id from production_orders where code = 'LSX-2611-009'), '2026-11-06'::date, null, timestamptz '2026-11-06 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 296.2), ('F12', 78.4), ('F11', 134.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-016', (select id from production_orders where code = 'LSX-2611-011'), '2026-11-06'::date, null, timestamptz '2026-11-06 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 347.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-017', (select id from production_orders where code = 'LSX-2611-015'), '2026-11-06'::date, null, timestamptz '2026-11-06 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 620.0), ('F09', 379.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-019', (select id from suppliers order by id offset 0 limit 1), '2026-11-07'::date, null, timestamptz '2026-11-07 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 1170.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-018', (select id from production_orders where code = 'LSX-2611-016'), '2026-11-07'::date, null, timestamptz '2026-11-07 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 288.5), ('F09', 154.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-019', (select id from production_orders where code = 'LSX-2611-018'), '2026-11-07'::date, null, timestamptz '2026-11-07 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 735.5), ('F11', 340.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-020', (select id from production_orders where code = 'LSX-2611-019'), '2026-11-07'::date, null, timestamptz '2026-11-07 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F02', 622.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-021', (select id from production_orders where code = 'LSX-2611-020'), '2026-11-07'::date, null, timestamptz '2026-11-07 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 642.4), ('F09', 462.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-020', (select id from suppliers order by id offset 3 limit 1), '2026-11-09'::date, null, timestamptz '2026-11-09 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 942.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-021', (select id from suppliers order by id offset 0 limit 1), '2026-11-09'::date, null, timestamptz '2026-11-09 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 564.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-022', (select id from suppliers order by id offset 1 limit 1), '2026-11-09'::date, 'Nhập trùng phiếu NCC', timestamptz '2026-11-09 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F02', 24.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-022', (select id from production_orders where code = 'LSX-2611-022'), '2026-11-09'::date, null, timestamptz '2026-11-09 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 220.6), ('F09', 115.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-023', (select id from production_orders where code = 'LSX-2611-026'), '2026-11-09'::date, null, timestamptz '2026-11-09 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 858.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-023', (select id from suppliers order by id offset 1 limit 1), '2026-11-10'::date, null, timestamptz '2026-11-10 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 665.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-024', (select id from suppliers order by id offset 1 limit 1), '2026-11-10'::date, null, timestamptz '2026-11-10 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 1065.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-025', (select id from suppliers order by id offset 1 limit 1), '2026-11-10'::date, null, timestamptz '2026-11-10 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 770.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-024', (select id from production_orders where code = 'LSX-2611-021'), '2026-11-10'::date, null, timestamptz '2026-11-10 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 633.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-025', (select id from production_orders where code = 'LSX-2611-025'), '2026-11-10'::date, null, timestamptz '2026-11-10 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 274.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-026', (select id from production_orders where code = 'LSX-2611-031'), '2026-11-10'::date, null, timestamptz '2026-11-10 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 656.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-027', (select id from production_orders where code = 'LSX-2611-023'), '2026-11-11'::date, null, timestamptz '2026-11-11 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 139.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-028', (select id from production_orders where code = 'LSX-2611-030'), '2026-11-11'::date, null, timestamptz '2026-11-11 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 558.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-029', (select id from production_orders where code = 'LSX-2611-034'), '2026-11-11'::date, null, timestamptz '2026-11-11 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 794.3), ('F09', 433.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-026', (select id from suppliers order by id offset 0 limit 1), '2026-11-12'::date, null, timestamptz '2026-11-12 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 570.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-027', (select id from suppliers order by id offset 2 limit 1), '2026-11-12'::date, null, timestamptz '2026-11-12 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F02', 777.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-028', (select id from suppliers order by id offset 0 limit 1), '2026-11-12'::date, null, timestamptz '2026-11-12 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 724.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-029', (select id from suppliers order by id offset 3 limit 1), '2026-11-12'::date, null, timestamptz '2026-11-12 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 717.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-030', (select id from production_orders where code = 'LSX-2611-024'), '2026-11-12'::date, null, timestamptz '2026-11-12 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 205.2), ('F09', 111.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-031', (select id from production_orders where code = 'LSX-2610-001'), '2026-11-12'::date, 'Xuất nhầm lệnh', timestamptz '2026-11-12 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 12.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-032', (select id from production_orders where code = 'LSX-2611-028'), '2026-11-12'::date, null, timestamptz '2026-11-12 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 467.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-033', (select id from production_orders where code = 'LSX-2611-029'), '2026-11-12'::date, null, timestamptz '2026-11-12 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 326.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-034', (select id from production_orders where code = 'LSX-2611-035'), '2026-11-12'::date, null, timestamptz '2026-11-12 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 464.0), ('F09', 266.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-030', (select id from suppliers order by id offset 0 limit 1), '2026-11-13'::date, null, timestamptz '2026-11-13 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 857.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-035', (select id from production_orders where code = 'LSX-2611-027'), '2026-11-13'::date, null, timestamptz '2026-11-13 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 251.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-036', (select id from production_orders where code = 'LSX-2611-032'), '2026-11-13'::date, null, timestamptz '2026-11-13 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F02', 684.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-037', (select id from production_orders where code = 'LSX-2611-036'), '2026-11-13'::date, null, timestamptz '2026-11-13 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 616.0), ('F09', 461.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-038', (select id from production_orders where code = 'LSX-2611-037'), '2026-11-13'::date, null, timestamptz '2026-11-13 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 150.0), ('F09', 101.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-031', (select id from suppliers order by id offset 1 limit 1), '2026-11-14'::date, null, timestamptz '2026-11-14 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 394.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-032', (select id from suppliers order by id offset 2 limit 1), '2026-11-14'::date, null, timestamptz '2026-11-14 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 1016.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-033', (select id from suppliers order by id offset 2 limit 1), '2026-11-14'::date, null, timestamptz '2026-11-14 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 716.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-034', (select id from suppliers order by id offset 0 limit 1), '2026-11-14'::date, null, timestamptz '2026-11-14 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 533.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-039', (select id from production_orders where code = 'LSX-2611-033'), '2026-11-14'::date, null, timestamptz '2026-11-14 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 511.1), ('F09', 386.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-040', (select id from production_orders where code = 'LSX-2611-038'), '2026-11-14'::date, null, timestamptz '2026-11-14 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 278.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-041', (select id from production_orders where code = 'LSX-2611-039'), '2026-11-14'::date, null, timestamptz '2026-11-14 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 310.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-042', (select id from production_orders where code = 'LSX-2611-041'), '2026-11-14'::date, null, timestamptz '2026-11-14 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F02', 445.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-035', (select id from suppliers order by id offset 2 limit 1), '2026-11-16'::date, null, timestamptz '2026-11-16 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 1119.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-036', (select id from suppliers order by id offset 0 limit 1), '2026-11-16'::date, null, timestamptz '2026-11-16 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 808.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-037', (select id from suppliers order by id offset 3 limit 1), '2026-11-16'::date, null, timestamptz '2026-11-16 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 1071.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-038', (select id from suppliers order by id offset 1 limit 1), '2026-11-16'::date, null, timestamptz '2026-11-16 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 622.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-043', (select id from production_orders where code = 'LSX-2611-040'), '2026-11-16'::date, null, timestamptz '2026-11-16 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 298.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-044', (select id from production_orders where code = 'LSX-2611-042'), '2026-11-16'::date, null, timestamptz '2026-11-16 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 795.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-045', (select id from production_orders where code = 'LSX-2611-043'), '2026-11-16'::date, null, timestamptz '2026-11-16 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 412.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-046', (select id from production_orders where code = 'LSX-2611-048'), '2026-11-16'::date, null, timestamptz '2026-11-16 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 198.7), ('F12', 51.6), ('F11', 86.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-039', (select id from suppliers order by id offset 3 limit 1), '2026-11-17'::date, null, timestamptz '2026-11-17 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 837.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-040', (select id from suppliers order by id offset 3 limit 1), '2026-11-17'::date, null, timestamptz '2026-11-17 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 822.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-047', (select id from production_orders where code = 'LSX-2611-046'), '2026-11-17'::date, null, timestamptz '2026-11-17 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 795.1), ('F09', 442.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-048', (select id from production_orders where code = 'LSX-2611-047'), '2026-11-17'::date, null, timestamptz '2026-11-17 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 972.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-049', (select id from production_orders where code = 'LSX-2611-051'), '2026-11-17'::date, null, timestamptz '2026-11-17 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 374.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-041', (select id from suppliers order by id offset 3 limit 1), '2026-11-18'::date, null, timestamptz '2026-11-18 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 669.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-042', (select id from suppliers order by id offset 0 limit 1), '2026-11-18'::date, null, timestamptz '2026-11-18 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 839.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-050', (select id from production_orders where code = 'LSX-2611-044'), '2026-11-18'::date, null, timestamptz '2026-11-18 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 580.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-051', (select id from production_orders where code = 'LSX-2611-045'), '2026-11-18'::date, null, timestamptz '2026-11-18 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 525.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-052', (select id from production_orders where code = 'LSX-2611-049'), '2026-11-18'::date, null, timestamptz '2026-11-18 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 446.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-053', (select id from production_orders where code = 'LSX-2611-050'), '2026-11-18'::date, null, timestamptz '2026-11-18 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 145.9), ('F12', 39.0), ('F11', 66.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-043', (select id from suppliers order by id offset 2 limit 1), '2026-11-19'::date, null, timestamptz '2026-11-19 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 1021.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-044', (select id from suppliers order by id offset 1 limit 1), '2026-11-19'::date, null, timestamptz '2026-11-19 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 634.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-054', (select id from production_orders where code = 'LSX-2611-054'), '2026-11-19'::date, null, timestamptz '2026-11-19 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 411.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-055', (select id from production_orders where code = 'LSX-2611-055'), '2026-11-19'::date, null, timestamptz '2026-11-19 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 642.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-056', (select id from production_orders where code = 'LSX-2611-057'), '2026-11-19'::date, null, timestamptz '2026-11-19 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 425.6), ('F09', 239.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-045', (select id from suppliers order by id offset 1 limit 1), '2026-11-20'::date, null, timestamptz '2026-11-20 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 507.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-046', (select id from suppliers order by id offset 3 limit 1), '2026-11-20'::date, null, timestamptz '2026-11-20 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 839.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-047', (select id from suppliers order by id offset 0 limit 1), '2026-11-20'::date, null, timestamptz '2026-11-20 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 391.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-057', (select id from production_orders where code = 'LSX-2611-053'), '2026-11-20'::date, null, timestamptz '2026-11-20 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 490.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-058', (select id from production_orders where code = 'LSX-2611-058'), '2026-11-20'::date, null, timestamptz '2026-11-20 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 769.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-059', (select id from production_orders where code = 'LSX-2611-059'), '2026-11-20'::date, null, timestamptz '2026-11-20 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 465.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-060', (select id from production_orders where code = 'LSX-2611-060'), '2026-11-20'::date, null, timestamptz '2026-11-20 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 247.2), ('F12', 64.2), ('F11', 107.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-048', (select id from suppliers order by id offset 3 limit 1), '2026-11-21'::date, null, timestamptz '2026-11-21 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 1033.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-049', (select id from suppliers order by id offset 1 limit 1), '2026-11-21'::date, null, timestamptz '2026-11-21 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 1020.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-061', (select id from production_orders where code = 'LSX-2611-052'), '2026-11-21'::date, null, timestamptz '2026-11-21 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 246.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-062', (select id from production_orders where code = 'LSX-2611-056'), '2026-11-21'::date, null, timestamptz '2026-11-21 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 220.6), ('F09', 118.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-063', (select id from production_orders where code = 'LSX-2611-061'), '2026-11-21'::date, null, timestamptz '2026-11-21 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 414.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-064', (select id from production_orders where code = 'LSX-2611-062'), '2026-11-21'::date, null, timestamptz '2026-11-21 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 679.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-065', (select id from production_orders where code = 'LSX-2611-064'), '2026-11-21'::date, null, timestamptz '2026-11-21 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 329.7), ('F09', 177.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-050', (select id from suppliers order by id offset 2 limit 1), '2026-11-23'::date, null, timestamptz '2026-11-23 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 1436.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-051', (select id from suppliers order by id offset 3 limit 1), '2026-11-23'::date, null, timestamptz '2026-11-23 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 880.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-052', (select id from suppliers order by id offset 0 limit 1), '2026-11-23'::date, null, timestamptz '2026-11-23 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 502.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-066', (select id from production_orders where code = 'LSX-2611-063'), '2026-11-23'::date, null, timestamptz '2026-11-23 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 737.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-067', (select id from production_orders where code = 'LSX-2611-070'), '2026-11-23'::date, null, timestamptz '2026-11-23 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 778.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-053', (select id from suppliers order by id offset 0 limit 1), '2026-11-24'::date, null, timestamptz '2026-11-24 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 349.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-054', (select id from suppliers order by id offset 3 limit 1), '2026-11-24'::date, null, timestamptz '2026-11-24 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 797.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-055', (select id from suppliers order by id offset 3 limit 1), '2026-11-24'::date, null, timestamptz '2026-11-24 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 740.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-068', (select id from production_orders where code = 'LSX-2611-065'), '2026-11-24'::date, null, timestamptz '2026-11-24 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 1299.9), ('F09', 772.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-069', (select id from production_orders where code = 'LSX-2611-066'), '2026-11-24'::date, null, timestamptz '2026-11-24 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 329.2), ('F09', 230.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-056', (select id from suppliers order by id offset 0 limit 1), '2026-11-25'::date, null, timestamptz '2026-11-25 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 306.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-057', (select id from suppliers order by id offset 1 limit 1), '2026-11-25'::date, null, timestamptz '2026-11-25 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 581.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-070', (select id from production_orders where code = 'LSX-2611-067'), '2026-11-25'::date, null, timestamptz '2026-11-25 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 218.3), ('F09', 107.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-071', (select id from production_orders where code = 'LSX-2611-069'), '2026-11-25'::date, null, timestamptz '2026-11-25 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 348.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-072', (select id from production_orders where code = 'LSX-2611-075'), '2026-11-25'::date, null, timestamptz '2026-11-25 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 673.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-073', (select id from production_orders where code = 'LSX-2611-076'), '2026-11-25'::date, null, timestamptz '2026-11-25 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 665.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-058', (select id from suppliers order by id offset 3 limit 1), '2026-11-26'::date, null, timestamptz '2026-11-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 629.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-059', (select id from suppliers order by id offset 0 limit 1), '2026-11-26'::date, null, timestamptz '2026-11-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 343.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-060', (select id from suppliers order by id offset 2 limit 1), '2026-11-26'::date, null, timestamptz '2026-11-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 1051.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-061', (select id from suppliers order by id offset 3 limit 1), '2026-11-26'::date, null, timestamptz '2026-11-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F11', 670.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-062', (select id from suppliers order by id offset 1 limit 1), '2026-11-26'::date, null, timestamptz '2026-11-26 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 1124.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-074', (select id from production_orders where code = 'LSX-2611-068'), '2026-11-26'::date, null, timestamptz '2026-11-26 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 220.6), ('F09', 111.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-075', (select id from production_orders where code = 'LSX-2611-072'), '2026-11-26'::date, null, timestamptz '2026-11-26 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 268.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-076', (select id from production_orders where code = 'LSX-2611-073'), '2026-11-26'::date, null, timestamptz '2026-11-26 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 480.5), ('F09', 128.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-077', (select id from production_orders where code = 'LSX-2611-079'), '2026-11-26'::date, null, timestamptz '2026-11-26 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 544.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-063', (select id from suppliers order by id offset 2 limit 1), '2026-11-27'::date, null, timestamptz '2026-11-27 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 784.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-064', (select id from suppliers order by id offset 3 limit 1), '2026-11-27'::date, null, timestamptz '2026-11-27 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 722.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-065', (select id from suppliers order by id offset 1 limit 1), '2026-11-27'::date, null, timestamptz '2026-11-27 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 271.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-078', (select id from production_orders where code = 'LSX-2611-071'), '2026-11-27'::date, null, timestamptz '2026-11-27 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 257.4), ('F09', 134.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-079', (select id from production_orders where code = 'LSX-2611-074'), '2026-11-27'::date, null, timestamptz '2026-11-27 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 748.0), ('F11', 343.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-080', (select id from production_orders where code = 'LSX-2611-078'), '2026-11-27'::date, null, timestamptz '2026-11-27 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 984.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-066', (select id from suppliers order by id offset 2 limit 1), '2026-11-28'::date, null, timestamptz '2026-11-28 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 506.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-067', (select id from suppliers order by id offset 3 limit 1), '2026-11-28'::date, null, timestamptz '2026-11-28 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 816.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-068', (select id from suppliers order by id offset 3 limit 1), '2026-11-28'::date, null, timestamptz '2026-11-28 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 765.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-081', (select id from production_orders where code = 'LSX-2611-077'), '2026-11-28'::date, null, timestamptz '2026-11-28 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 631.8), ('F09', 166.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-082', (select id from production_orders where code = 'LSX-2611-080'), '2026-11-28'::date, null, timestamptz '2026-11-28 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F08', 628.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-083', (select id from production_orders where code = 'LSX-2611-081'), '2026-11-28'::date, null, timestamptz '2026-11-28 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 233.7), ('F09', 122.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-084', (select id from production_orders where code = 'LSX-2611-082'), '2026-11-28'::date, null, timestamptz '2026-11-28 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 234.3), ('F09', 172.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-069', (select id from suppliers order by id offset 1 limit 1), '2026-11-30'::date, null, timestamptz '2026-11-30 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 689.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-070', (select id from suppliers order by id offset 2 limit 1), '2026-11-30'::date, null, timestamptz '2026-11-30 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 673.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-071', (select id from suppliers order by id offset 3 limit 1), '2026-11-30'::date, null, timestamptz '2026-11-30 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 951.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2611-072', (select id from suppliers order by id offset 2 limit 1), '2026-11-30'::date, null, timestamptz '2026-11-30 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 712.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-085', (select id from production_orders where code = 'LSX-2611-083'), '2026-11-30'::date, null, timestamptz '2026-11-30 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 320.1), ('F09', 235.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-086', (select id from production_orders where code = 'LSX-2611-086'), '2026-11-30'::date, null, timestamptz '2026-11-30 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 473.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-087', (select id from production_orders where code = 'LSX-2611-087'), '2026-11-30'::date, null, timestamptz '2026-11-30 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 616.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2611-088', (select id from production_orders where code = 'LSX-2611-088'), '2026-11-30'::date, null, timestamptz '2026-11-30 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 200.4), ('F12', 56.3), ('F11', 92.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-001', (select id from suppliers order by id offset 1 limit 1), '2026-12-01'::date, null, timestamptz '2026-12-01 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 567.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-002', (select id from suppliers order by id offset 3 limit 1), '2026-12-01'::date, null, timestamptz '2026-12-01 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 380.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-003', (select id from suppliers order by id offset 1 limit 1), '2026-12-01'::date, null, timestamptz '2026-12-01 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 1136.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-001', (select id from production_orders where code = 'LSX-2611-084'), '2026-12-01'::date, null, timestamptz '2026-12-01 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 314.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-002', (select id from production_orders where code = 'LSX-2611-085'), '2026-12-01'::date, null, timestamptz '2026-12-01 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 550.6), ('F09', 396.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-003', (select id from production_orders where code = 'LSX-2611-090'), '2026-12-01'::date, null, timestamptz '2026-12-01 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 681.9), ('F09', 417.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-004', (select id from suppliers order by id offset 0 limit 1), '2026-12-02'::date, null, timestamptz '2026-12-02 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 1029.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-005', (select id from suppliers order by id offset 1 limit 1), '2026-12-02'::date, null, timestamptz '2026-12-02 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F11', 633.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-004', (select id from production_orders where code = 'LSX-2611-091'), '2026-12-02'::date, null, timestamptz '2026-12-02 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 400.0), ('F09', 293.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-005', (select id from production_orders where code = 'LSX-2612-001'), '2026-12-02'::date, null, timestamptz '2026-12-02 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 205.5), ('F09', 137.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-006', (select id from production_orders where code = 'LSX-2612-002'), '2026-12-02'::date, null, timestamptz '2026-12-02 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 354.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-007', (select id from production_orders where code = 'LSX-2612-004'), '2026-12-02'::date, null, timestamptz '2026-12-02 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 802.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-006', (select id from suppliers order by id offset 0 limit 1), '2026-12-03'::date, null, timestamptz '2026-12-03 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 809.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-007', (select id from suppliers order by id offset 3 limit 1), '2026-12-03'::date, null, timestamptz '2026-12-03 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 324.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-008', (select id from suppliers order by id offset 3 limit 1), '2026-12-03'::date, null, timestamptz '2026-12-03 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 1155.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-008', (select id from production_orders where code = 'LSX-2611-089'), '2026-12-03'::date, null, timestamptz '2026-12-03 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 315.0), ('F09', 165.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-009', (select id from production_orders where code = 'LSX-2611-092'), '2026-12-03'::date, null, timestamptz '2026-12-03 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 663.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-010', (select id from production_orders where code = 'LSX-2612-003'), '2026-12-03'::date, null, timestamptz '2026-12-03 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 917.8), ('F11', 409.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-009', (select id from suppliers order by id offset 3 limit 1), '2026-12-04'::date, null, timestamptz '2026-12-04 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 725.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-010', (select id from suppliers order by id offset 0 limit 1), '2026-12-04'::date, null, timestamptz '2026-12-04 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 712.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-011', (select id from production_orders where code = 'LSX-2612-005'), '2026-12-04'::date, null, timestamptz '2026-12-04 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 672.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-012', (select id from production_orders where code = 'LSX-2612-007'), '2026-12-04'::date, null, timestamptz '2026-12-04 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 92.1), ('F09', 63.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-013', (select id from production_orders where code = 'LSX-2612-009'), '2026-12-04'::date, null, timestamptz '2026-12-04 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 183.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-014', (select id from production_orders where code = 'LSX-2612-010'), '2026-12-04'::date, null, timestamptz '2026-12-04 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 838.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-011', (select id from suppliers order by id offset 0 limit 1), '2026-12-05'::date, null, timestamptz '2026-12-05 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 544.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-012', (select id from suppliers order by id offset 0 limit 1), '2026-12-05'::date, null, timestamptz '2026-12-05 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 747.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-015', (select id from production_orders where code = 'LSX-2612-006'), '2026-12-05'::date, null, timestamptz '2026-12-05 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 884.0), ('F09', 530.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-016', (select id from production_orders where code = 'LSX-2612-008'), '2026-12-05'::date, null, timestamptz '2026-12-05 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 476.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-017', (select id from production_orders where code = 'LSX-2612-012'), '2026-12-05'::date, null, timestamptz '2026-12-05 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 393.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-013', (select id from suppliers order by id offset 3 limit 1), '2026-12-07'::date, null, timestamptz '2026-12-07 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 552.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-014', (select id from suppliers order by id offset 3 limit 1), '2026-12-07'::date, null, timestamptz '2026-12-07 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 662.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-015', (select id from suppliers order by id offset 3 limit 1), '2026-12-07'::date, null, timestamptz '2026-12-07 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 900.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-016', (select id from suppliers order by id offset 2 limit 1), '2026-12-07'::date, null, timestamptz '2026-12-07 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 671.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-018', (select id from production_orders where code = 'LSX-2612-011'), '2026-12-07'::date, null, timestamptz '2026-12-07 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 260.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-019', (select id from production_orders where code = 'LSX-2612-019'), '2026-12-07'::date, null, timestamptz '2026-12-07 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 465.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-020', (select id from production_orders where code = 'LSX-2612-020'), '2026-12-07'::date, null, timestamptz '2026-12-07 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 619.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-017', (select id from suppliers order by id offset 1 limit 1), '2026-12-08'::date, null, timestamptz '2026-12-08 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 450.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-018', (select id from suppliers order by id offset 1 limit 1), '2026-12-08'::date, null, timestamptz '2026-12-08 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 1070.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-019', (select id from suppliers order by id offset 3 limit 1), '2026-12-08'::date, null, timestamptz '2026-12-08 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 727.8)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-021', (select id from production_orders where code = 'LSX-2612-013'), '2026-12-08'::date, null, timestamptz '2026-12-08 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F06', 193.5), ('F09', 130.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-022', (select id from production_orders where code = 'LSX-2612-014'), '2026-12-08'::date, null, timestamptz '2026-12-08 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 470.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-023', (select id from production_orders where code = 'LSX-2612-015'), '2026-12-08'::date, null, timestamptz '2026-12-08 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 744.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-024', (select id from production_orders where code = 'LSX-2612-025'), '2026-12-08'::date, null, timestamptz '2026-12-08 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 461.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-020', (select id from suppliers order by id offset 0 limit 1), '2026-12-09'::date, null, timestamptz '2026-12-09 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 276.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-021', (select id from suppliers order by id offset 1 limit 1), '2026-12-09'::date, null, timestamptz '2026-12-09 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 560.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-022', (select id from suppliers order by id offset 2 limit 1), '2026-12-09'::date, null, timestamptz '2026-12-09 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 730.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-023', (select id from suppliers order by id offset 1 limit 1), '2026-12-09'::date, null, timestamptz '2026-12-09 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F09', 602.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-024', (select id from suppliers order by id offset 2 limit 1), '2026-12-09'::date, null, timestamptz '2026-12-09 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 842.5)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_receipts (code, supplier_id, receipt_date, note, created_at) select 'PN-2612-025', (select id from suppliers order by id offset 0 limit 1), '2026-12-09'::date, null, timestamptz '2026-12-09 09:20:00+07' returning id)
insert into stock_receipt_items (receipt_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 639.6)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-025', (select id from production_orders where code = 'LSX-2612-018'), '2026-12-09'::date, null, timestamptz '2026-12-09 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 399.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-026', (select id from production_orders where code = 'LSX-2612-022'), '2026-12-09'::date, null, timestamptz '2026-12-09 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 301.4), ('F12', 82.2), ('F11', 139.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-027', (select id from production_orders where code = 'LSX-2612-026'), '2026-12-09'::date, null, timestamptz '2026-12-09 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F01', 432.9)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-028', (select id from production_orders where code = 'LSX-2612-029'), '2026-12-09'::date, null, timestamptz '2026-12-09 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 850.0), ('F09', 515.1)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-029', (select id from production_orders where code = 'LSX-2612-016'), '2026-12-10'::date, null, timestamptz '2026-12-10 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F03', 153.6), ('F09', 84.0)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-030', (select id from production_orders where code = 'LSX-2612-017'), '2026-12-10'::date, null, timestamptz '2026-12-10 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 402.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-031', (select id from production_orders where code = 'LSX-2612-021'), '2026-12-10'::date, null, timestamptz '2026-12-10 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 134.9), ('F09', 69.3)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-032', (select id from production_orders where code = 'LSX-2612-023'), '2026-12-10'::date, null, timestamptz '2026-12-10 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F07', 421.4)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-033', (select id from production_orders where code = 'LSX-2612-024'), '2026-12-10'::date, null, timestamptz '2026-12-10 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F04', 486.0), ('F09', 288.7)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-034', (select id from production_orders where code = 'LSX-2612-027'), '2026-12-10'::date, null, timestamptz '2026-12-10 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F05', 578.2)) v(c, q) join fabrics f on f.code = v.c;
with h as (insert into stock_issues (code, order_id, issue_date, note, created_at) select 'PX-2612-035', (select id from production_orders where code = 'LSX-2612-028'), '2026-12-10'::date, null, timestamptz '2026-12-10 08:05:00+07' returning id)
insert into stock_issue_items (issue_id, fabric_id, quantity) select h.id, f.id, v.q from h, (values ('F10', 513.9)) v(c, q) join fabrics f on f.code = v.c;
insert into stock_adjustments (fabric_id, quantity_diff, reason, adjusted_on) select f.id, v.d, v.r, v.o::date from (values
  ('F01', -2.4, 'Kiểm kê cuối tháng 11: hao hụt đầu tấm', '2026-11-30'),
  ('F06', 5.0, 'Kiểm kê cuối tháng 11: thừa so với sổ', '2026-11-30'),
  ('F09', -8.6, 'Kiểm kê cuối tháng 11: vải lót lỗi loại bỏ', '2026-11-30'),
  ('F03', -3.2, 'Kiểm kê giữa tháng 12: cuộn voan ẩm mốc', '2026-12-07'),
  ('F13', 2.0, 'Kiểm kê giữa tháng 12: tìm thấy cuộn bị bỏ sót', '2026-12-07')) v(c, d, r, o) join fabrics f on f.code = v.c;
update stock_receipts set is_void = true, void_reason = 'Nhập trùng phiếu của nhà cung cấp' where code = 'PN-2611-022';
update stock_issues set is_void = true, void_reason = 'Xuất nhầm lệnh, lập lại phiếu đúng' where code = 'PX-2611-031';

-- Phụ liệu (mỗi dòng một câu lệnh để kiểm tra tồn theo thứ tự)
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 5957, '2026-10-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-10-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'receipt', 3721, '2026-10-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-10-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'receipt', 142, '2026-10-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-10-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 78, '2026-10-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-10-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 5063, '2026-10-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-10-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 7557, '2026-10-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-10-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 3344, '2026-10-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-10-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'receipt', 132, '2026-10-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-10-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -64, '2026-10-31', (select id from production_orders where code = 'LSX-2610-001'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -64, '2026-10-31', (select id from production_orders where code = 'LSX-2610-001'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -64, '2026-10-31', (select id from production_orders where code = 'LSX-2610-001'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -1, '2026-10-31', (select id from production_orders where code = 'LSX-2610-001'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -103, '2026-10-31', (select id from production_orders where code = 'LSX-2610-002'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -103, '2026-10-31', (select id from production_orders where code = 'LSX-2610-002'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -103, '2026-10-31', (select id from production_orders where code = 'LSX-2610-002'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-10-31', (select id from production_orders where code = 'LSX-2610-002'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -265, '2026-10-31', (select id from production_orders where code = 'LSX-2610-003'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -265, '2026-10-31', (select id from production_orders where code = 'LSX-2610-003'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -265, '2026-10-31', (select id from production_orders where code = 'LSX-2610-003'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-10-31', (select id from production_orders where code = 'LSX-2610-003'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -63, '2026-10-31', (select id from production_orders where code = 'LSX-2610-004'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -63, '2026-10-31', (select id from production_orders where code = 'LSX-2610-004'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -63, '2026-10-31', (select id from production_orders where code = 'LSX-2610-004'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -1, '2026-10-31', (select id from production_orders where code = 'LSX-2610-004'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -63, '2026-10-31', (select id from production_orders where code = 'LSX-2610-004'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -378, '2026-10-31', (select id from production_orders where code = 'LSX-2610-004'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -2, '2026-10-31', (select id from production_orders where code = 'LSX-2610-004'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -221, '2026-10-31', (select id from production_orders where code = 'LSX-2610-005'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -221, '2026-10-31', (select id from production_orders where code = 'LSX-2610-005'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -221, '2026-10-31', (select id from production_orders where code = 'LSX-2610-005'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -4, '2026-10-31', (select id from production_orders where code = 'LSX-2610-005'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -663, '2026-10-31', (select id from production_orders where code = 'LSX-2610-005'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -262, '2026-10-31', (select id from production_orders where code = 'LSX-2610-006'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -262, '2026-10-31', (select id from production_orders where code = 'LSX-2610-006'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -262, '2026-10-31', (select id from production_orders where code = 'LSX-2610-006'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-10-31', (select id from production_orders where code = 'LSX-2610-006'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -327, '2026-10-31', (select id from production_orders where code = 'LSX-2610-008'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -327, '2026-10-31', (select id from production_orders where code = 'LSX-2610-008'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -327, '2026-10-31', (select id from production_orders where code = 'LSX-2610-008'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-10-31', (select id from production_orders where code = 'LSX-2610-008'), null, null, timestamptz '2026-10-31 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 3098, '2026-11-02', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 2743, '2026-11-02', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -322, '2026-11-02', (select id from production_orders where code = 'LSX-2610-007'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -322, '2026-11-02', (select id from production_orders where code = 'LSX-2610-007'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -322, '2026-11-02', (select id from production_orders where code = 'LSX-2610-007'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-11-02', (select id from production_orders where code = 'LSX-2610-007'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1288, '2026-11-02', (select id from production_orders where code = 'LSX-2610-007'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -111, '2026-11-02', (select id from production_orders where code = 'LSX-2611-001'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -111, '2026-11-02', (select id from production_orders where code = 'LSX-2611-001'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -111, '2026-11-02', (select id from production_orders where code = 'LSX-2611-001'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-02', (select id from production_orders where code = 'LSX-2611-001'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -444, '2026-11-02', (select id from production_orders where code = 'LSX-2611-001'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -4, '2026-11-02', (select id from production_orders where code = 'LSX-2611-001'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -619, '2026-11-02', (select id from production_orders where code = 'LSX-2611-008'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -619, '2026-11-02', (select id from production_orders where code = 'LSX-2611-008'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -619, '2026-11-02', (select id from production_orders where code = 'LSX-2611-008'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -13, '2026-11-02', (select id from production_orders where code = 'LSX-2611-008'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -619, '2026-11-02', (select id from production_orders where code = 'LSX-2611-008'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -2476, '2026-11-02', (select id from production_orders where code = 'LSX-2611-008'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -17, '2026-11-02', (select id from production_orders where code = 'LSX-2611-008'), null, null, timestamptz '2026-11-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 60, '2026-11-03', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -342, '2026-11-03', (select id from production_orders where code = 'LSX-2611-005'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -342, '2026-11-03', (select id from production_orders where code = 'LSX-2611-005'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -342, '2026-11-03', (select id from production_orders where code = 'LSX-2611-005'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-11-03', (select id from production_orders where code = 'LSX-2611-005'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -342, '2026-11-03', (select id from production_orders where code = 'LSX-2611-005'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1710, '2026-11-03', (select id from production_orders where code = 'LSX-2611-005'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -324, '2026-11-03', (select id from production_orders where code = 'LSX-2611-010'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -324, '2026-11-03', (select id from production_orders where code = 'LSX-2611-010'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -324, '2026-11-03', (select id from production_orders where code = 'LSX-2611-010'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-11-03', (select id from production_orders where code = 'LSX-2611-010'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -446, '2026-11-03', (select id from production_orders where code = 'LSX-2611-012'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -446, '2026-11-03', (select id from production_orders where code = 'LSX-2611-012'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -446, '2026-11-03', (select id from production_orders where code = 'LSX-2611-012'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-11-03', (select id from production_orders where code = 'LSX-2611-012'), null, null, timestamptz '2026-11-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 2985, '2026-11-04', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 2991, '2026-11-04', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -116, '2026-11-04', (select id from production_orders where code = 'LSX-2611-002'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -116, '2026-11-04', (select id from production_orders where code = 'LSX-2611-002'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -116, '2026-11-04', (select id from production_orders where code = 'LSX-2611-002'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-04', (select id from production_orders where code = 'LSX-2611-002'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -116, '2026-11-04', (select id from production_orders where code = 'LSX-2611-002'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -4, '2026-11-04', (select id from production_orders where code = 'LSX-2611-002'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -349, '2026-11-04', (select id from production_orders where code = 'LSX-2611-003'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -349, '2026-11-04', (select id from production_orders where code = 'LSX-2611-003'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -349, '2026-11-04', (select id from production_orders where code = 'LSX-2611-003'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-11-04', (select id from production_orders where code = 'LSX-2611-003'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1396, '2026-11-04', (select id from production_orders where code = 'LSX-2611-003'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -168, '2026-11-04', (select id from production_orders where code = 'LSX-2611-004'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -168, '2026-11-04', (select id from production_orders where code = 'LSX-2611-004'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -168, '2026-11-04', (select id from production_orders where code = 'LSX-2611-004'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -3, '2026-11-04', (select id from production_orders where code = 'LSX-2611-004'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -168, '2026-11-04', (select id from production_orders where code = 'LSX-2611-004'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -6, '2026-11-04', (select id from production_orders where code = 'LSX-2611-004'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -419, '2026-11-04', (select id from production_orders where code = 'LSX-2611-006'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -419, '2026-11-04', (select id from production_orders where code = 'LSX-2611-006'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -419, '2026-11-04', (select id from production_orders where code = 'LSX-2611-006'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-11-04', (select id from production_orders where code = 'LSX-2611-006'), null, null, timestamptz '2026-11-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 2327, '2026-11-05', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -525, '2026-11-05', (select id from production_orders where code = 'LSX-2611-007'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -525, '2026-11-05', (select id from production_orders where code = 'LSX-2611-007'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -525, '2026-11-05', (select id from production_orders where code = 'LSX-2611-007'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -11, '2026-11-05', (select id from production_orders where code = 'LSX-2611-007'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -575, '2026-11-05', (select id from production_orders where code = 'LSX-2611-013'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -575, '2026-11-05', (select id from production_orders where code = 'LSX-2611-013'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -575, '2026-11-05', (select id from production_orders where code = 'LSX-2611-013'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -12, '2026-11-05', (select id from production_orders where code = 'LSX-2611-013'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -62, '2026-11-05', (select id from production_orders where code = 'LSX-2611-014'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -62, '2026-11-05', (select id from production_orders where code = 'LSX-2611-014'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -62, '2026-11-05', (select id from production_orders where code = 'LSX-2611-014'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -1, '2026-11-05', (select id from production_orders where code = 'LSX-2611-014'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -186, '2026-11-05', (select id from production_orders where code = 'LSX-2611-014'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -305, '2026-11-05', (select id from production_orders where code = 'LSX-2611-017'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -305, '2026-11-05', (select id from production_orders where code = 'LSX-2611-017'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -305, '2026-11-05', (select id from production_orders where code = 'LSX-2611-017'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-11-05', (select id from production_orders where code = 'LSX-2611-017'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -305, '2026-11-05', (select id from production_orders where code = 'LSX-2611-017'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1830, '2026-11-05', (select id from production_orders where code = 'LSX-2611-017'), null, null, timestamptz '2026-11-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 44, '2026-11-06', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 965, '2026-11-06', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 2941, '2026-11-06', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -132, '2026-11-06', (select id from production_orders where code = 'LSX-2611-009'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -132, '2026-11-06', (select id from production_orders where code = 'LSX-2611-009'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -132, '2026-11-06', (select id from production_orders where code = 'LSX-2611-009'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-06', (select id from production_orders where code = 'LSX-2611-009'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -132, '2026-11-06', (select id from production_orders where code = 'LSX-2611-009'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -528, '2026-11-06', (select id from production_orders where code = 'LSX-2611-009'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -5, '2026-11-06', (select id from production_orders where code = 'LSX-2611-009'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -368, '2026-11-06', (select id from production_orders where code = 'LSX-2611-011'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -368, '2026-11-06', (select id from production_orders where code = 'LSX-2611-011'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -368, '2026-11-06', (select id from production_orders where code = 'LSX-2611-011'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-11-06', (select id from production_orders where code = 'LSX-2611-011'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -310, '2026-11-06', (select id from production_orders where code = 'LSX-2611-015'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -310, '2026-11-06', (select id from production_orders where code = 'LSX-2611-015'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -310, '2026-11-06', (select id from production_orders where code = 'LSX-2611-015'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-11-06', (select id from production_orders where code = 'LSX-2611-015'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -310, '2026-11-06', (select id from production_orders where code = 'LSX-2611-015'), null, null, timestamptz '2026-11-06 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 2493, '2026-11-07', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 2007, '2026-11-07', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -136, '2026-11-07', (select id from production_orders where code = 'LSX-2611-016'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -136, '2026-11-07', (select id from production_orders where code = 'LSX-2611-016'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -136, '2026-11-07', (select id from production_orders where code = 'LSX-2611-016'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -3, '2026-11-07', (select id from production_orders where code = 'LSX-2611-016'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -816, '2026-11-07', (select id from production_orders where code = 'LSX-2611-016'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -331, '2026-11-07', (select id from production_orders where code = 'LSX-2611-018'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -331, '2026-11-07', (select id from production_orders where code = 'LSX-2611-018'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -331, '2026-11-07', (select id from production_orders where code = 'LSX-2611-018'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-11-07', (select id from production_orders where code = 'LSX-2611-018'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -331, '2026-11-07', (select id from production_orders where code = 'LSX-2611-018'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -419, '2026-11-07', (select id from production_orders where code = 'LSX-2611-019'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -419, '2026-11-07', (select id from production_orders where code = 'LSX-2611-019'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -419, '2026-11-07', (select id from production_orders where code = 'LSX-2611-019'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-11-07', (select id from production_orders where code = 'LSX-2611-019'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -11, '2026-11-07', (select id from production_orders where code = 'LSX-2611-019'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -584, '2026-11-07', (select id from production_orders where code = 'LSX-2611-020'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -584, '2026-11-07', (select id from production_orders where code = 'LSX-2611-020'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -584, '2026-11-07', (select id from production_orders where code = 'LSX-2611-020'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -12, '2026-11-07', (select id from production_orders where code = 'LSX-2611-020'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -584, '2026-11-07', (select id from production_orders where code = 'LSX-2611-020'), null, null, timestamptz '2026-11-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 40, '2026-11-09', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 1677, '2026-11-09', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -104, '2026-11-09', (select id from production_orders where code = 'LSX-2611-022'), null, null, timestamptz '2026-11-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -104, '2026-11-09', (select id from production_orders where code = 'LSX-2611-022'), null, null, timestamptz '2026-11-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -104, '2026-11-09', (select id from production_orders where code = 'LSX-2611-022'), null, null, timestamptz '2026-11-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-09', (select id from production_orders where code = 'LSX-2611-022'), null, null, timestamptz '2026-11-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -526, '2026-11-09', (select id from production_orders where code = 'LSX-2611-026'), null, null, timestamptz '2026-11-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -526, '2026-11-09', (select id from production_orders where code = 'LSX-2611-026'), null, null, timestamptz '2026-11-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -526, '2026-11-09', (select id from production_orders where code = 'LSX-2611-026'), null, null, timestamptz '2026-11-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -11, '2026-11-09', (select id from production_orders where code = 'LSX-2611-026'), null, null, timestamptz '2026-11-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 2792, '2026-11-10', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1035, '2026-11-10', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 1161, '2026-11-10', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -392, '2026-11-10', (select id from production_orders where code = 'LSX-2611-021'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -392, '2026-11-10', (select id from production_orders where code = 'LSX-2611-021'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -392, '2026-11-10', (select id from production_orders where code = 'LSX-2611-021'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-11-10', (select id from production_orders where code = 'LSX-2611-021'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -266, '2026-11-10', (select id from production_orders where code = 'LSX-2611-025'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -266, '2026-11-10', (select id from production_orders where code = 'LSX-2611-025'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -266, '2026-11-10', (select id from production_orders where code = 'LSX-2611-025'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-11-10', (select id from production_orders where code = 'LSX-2611-025'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -798, '2026-11-10', (select id from production_orders where code = 'LSX-2611-025'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -410, '2026-11-10', (select id from production_orders where code = 'LSX-2611-031'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -410, '2026-11-10', (select id from production_orders where code = 'LSX-2611-031'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -410, '2026-11-10', (select id from production_orders where code = 'LSX-2611-031'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-11-10', (select id from production_orders where code = 'LSX-2611-031'), null, null, timestamptz '2026-11-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 1058, '2026-11-11', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 60, '2026-11-11', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 1085, '2026-11-11', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -82, '2026-11-11', (select id from production_orders where code = 'LSX-2611-023'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -82, '2026-11-11', (select id from production_orders where code = 'LSX-2611-023'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -82, '2026-11-11', (select id from production_orders where code = 'LSX-2611-023'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -1, '2026-11-11', (select id from production_orders where code = 'LSX-2611-023'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -492, '2026-11-11', (select id from production_orders where code = 'LSX-2611-023'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -387, '2026-11-11', (select id from production_orders where code = 'LSX-2611-030'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -387, '2026-11-11', (select id from production_orders where code = 'LSX-2611-030'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -387, '2026-11-11', (select id from production_orders where code = 'LSX-2611-030'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-11-11', (select id from production_orders where code = 'LSX-2611-030'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1935, '2026-11-11', (select id from production_orders where code = 'LSX-2611-030'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -482, '2026-11-11', (select id from production_orders where code = 'LSX-2611-034'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -482, '2026-11-11', (select id from production_orders where code = 'LSX-2611-034'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -482, '2026-11-11', (select id from production_orders where code = 'LSX-2611-034'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -10, '2026-11-11', (select id from production_orders where code = 'LSX-2611-034'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -13, '2026-11-11', (select id from production_orders where code = 'LSX-2611-034'), null, null, timestamptz '2026-11-11 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1717, '2026-11-12', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 1010, '2026-11-12', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'receipt', 1780, '2026-11-12', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 2036, '2026-11-12', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 4260, '2026-11-12', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 1625, '2026-11-12', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -83, '2026-11-12', (select id from production_orders where code = 'LSX-2611-024'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -83, '2026-11-12', (select id from production_orders where code = 'LSX-2611-024'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -83, '2026-11-12', (select id from production_orders where code = 'LSX-2611-024'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -1, '2026-11-12', (select id from production_orders where code = 'LSX-2611-024'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -83, '2026-11-12', (select id from production_orders where code = 'LSX-2611-024'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -3, '2026-11-12', (select id from production_orders where code = 'LSX-2611-024'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -246, '2026-11-12', (select id from production_orders where code = 'LSX-2611-028'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -246, '2026-11-12', (select id from production_orders where code = 'LSX-2611-028'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -246, '2026-11-12', (select id from production_orders where code = 'LSX-2611-028'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-11-12', (select id from production_orders where code = 'LSX-2611-028'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -246, '2026-11-12', (select id from production_orders where code = 'LSX-2611-028'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -326, '2026-11-12', (select id from production_orders where code = 'LSX-2611-029'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -326, '2026-11-12', (select id from production_orders where code = 'LSX-2611-029'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -326, '2026-11-12', (select id from production_orders where code = 'LSX-2611-029'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-11-12', (select id from production_orders where code = 'LSX-2611-029'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -290, '2026-11-12', (select id from production_orders where code = 'LSX-2611-035'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -290, '2026-11-12', (select id from production_orders where code = 'LSX-2611-035'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -290, '2026-11-12', (select id from production_orders where code = 'LSX-2611-035'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-11-12', (select id from production_orders where code = 'LSX-2611-035'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1160, '2026-11-12', (select id from production_orders where code = 'LSX-2611-035'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -8, '2026-11-12', (select id from production_orders where code = 'LSX-2611-035'), null, null, timestamptz '2026-11-12 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 4715, '2026-11-13', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1503, '2026-11-13', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 62, '2026-11-13', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -148, '2026-11-13', (select id from production_orders where code = 'LSX-2611-027'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -148, '2026-11-13', (select id from production_orders where code = 'LSX-2611-027'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -148, '2026-11-13', (select id from production_orders where code = 'LSX-2611-027'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -3, '2026-11-13', (select id from production_orders where code = 'LSX-2611-027'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -479, '2026-11-13', (select id from production_orders where code = 'LSX-2611-032'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -479, '2026-11-13', (select id from production_orders where code = 'LSX-2611-032'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -479, '2026-11-13', (select id from production_orders where code = 'LSX-2611-032'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -10, '2026-11-13', (select id from production_orders where code = 'LSX-2611-032'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -479, '2026-11-13', (select id from production_orders where code = 'LSX-2611-032'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -13, '2026-11-13', (select id from production_orders where code = 'LSX-2611-032'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -560, '2026-11-13', (select id from production_orders where code = 'LSX-2611-036'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -560, '2026-11-13', (select id from production_orders where code = 'LSX-2611-036'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -560, '2026-11-13', (select id from production_orders where code = 'LSX-2611-036'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -12, '2026-11-13', (select id from production_orders where code = 'LSX-2611-036'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -560, '2026-11-13', (select id from production_orders where code = 'LSX-2611-036'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -2800, '2026-11-13', (select id from production_orders where code = 'LSX-2611-036'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -101, '2026-11-13', (select id from production_orders where code = 'LSX-2611-037'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -101, '2026-11-13', (select id from production_orders where code = 'LSX-2611-037'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -101, '2026-11-13', (select id from production_orders where code = 'LSX-2611-037'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-13', (select id from production_orders where code = 'LSX-2611-037'), null, null, timestamptz '2026-11-13 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 1796, '2026-11-14', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 2900, '2026-11-14', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1104, '2026-11-14', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -460, '2026-11-14', (select id from production_orders where code = 'LSX-2611-033'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -460, '2026-11-14', (select id from production_orders where code = 'LSX-2611-033'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -460, '2026-11-14', (select id from production_orders where code = 'LSX-2611-033'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -10, '2026-11-14', (select id from production_orders where code = 'LSX-2611-033'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -460, '2026-11-14', (select id from production_orders where code = 'LSX-2611-033'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -2760, '2026-11-14', (select id from production_orders where code = 'LSX-2611-033'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -156, '2026-11-14', (select id from production_orders where code = 'LSX-2611-038'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -156, '2026-11-14', (select id from production_orders where code = 'LSX-2611-038'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -156, '2026-11-14', (select id from production_orders where code = 'LSX-2611-038'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -3, '2026-11-14', (select id from production_orders where code = 'LSX-2611-038'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -780, '2026-11-14', (select id from production_orders where code = 'LSX-2611-038'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -205, '2026-11-14', (select id from production_orders where code = 'LSX-2611-039'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -205, '2026-11-14', (select id from production_orders where code = 'LSX-2611-039'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -205, '2026-11-14', (select id from production_orders where code = 'LSX-2611-039'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -4, '2026-11-14', (select id from production_orders where code = 'LSX-2611-039'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -5, '2026-11-14', (select id from production_orders where code = 'LSX-2611-039'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -315, '2026-11-14', (select id from production_orders where code = 'LSX-2611-041'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -315, '2026-11-14', (select id from production_orders where code = 'LSX-2611-041'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -315, '2026-11-14', (select id from production_orders where code = 'LSX-2611-041'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-11-14', (select id from production_orders where code = 'LSX-2611-041'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -315, '2026-11-14', (select id from production_orders where code = 'LSX-2611-041'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -9, '2026-11-14', (select id from production_orders where code = 'LSX-2611-041'), null, null, timestamptz '2026-11-14 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1610, '2026-11-16', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 3306, '2026-11-16', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 1282, '2026-11-16', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'receipt', 1072, '2026-11-16', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -223, '2026-11-16', (select id from production_orders where code = 'LSX-2611-040'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -223, '2026-11-16', (select id from production_orders where code = 'LSX-2611-040'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -223, '2026-11-16', (select id from production_orders where code = 'LSX-2611-040'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -4, '2026-11-16', (select id from production_orders where code = 'LSX-2611-040'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -223, '2026-11-16', (select id from production_orders where code = 'LSX-2611-040'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -6, '2026-11-16', (select id from production_orders where code = 'LSX-2611-040'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -502, '2026-11-16', (select id from production_orders where code = 'LSX-2611-042'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -502, '2026-11-16', (select id from production_orders where code = 'LSX-2611-042'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -502, '2026-11-16', (select id from production_orders where code = 'LSX-2611-042'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -11, '2026-11-16', (select id from production_orders where code = 'LSX-2611-042'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1506, '2026-11-16', (select id from production_orders where code = 'LSX-2611-042'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -272, '2026-11-16', (select id from production_orders where code = 'LSX-2611-043'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -272, '2026-11-16', (select id from production_orders where code = 'LSX-2611-043'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -272, '2026-11-16', (select id from production_orders where code = 'LSX-2611-043'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-11-16', (select id from production_orders where code = 'LSX-2611-043'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -7, '2026-11-16', (select id from production_orders where code = 'LSX-2611-043'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -86, '2026-11-16', (select id from production_orders where code = 'LSX-2611-048'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -86, '2026-11-16', (select id from production_orders where code = 'LSX-2611-048'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -86, '2026-11-16', (select id from production_orders where code = 'LSX-2611-048'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -1, '2026-11-16', (select id from production_orders where code = 'LSX-2611-048'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -86, '2026-11-16', (select id from production_orders where code = 'LSX-2611-048'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -3, '2026-11-16', (select id from production_orders where code = 'LSX-2611-048'), null, null, timestamptz '2026-11-16 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 40, '2026-11-17', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 963, '2026-11-17', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 2731, '2026-11-17', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -492, '2026-11-17', (select id from production_orders where code = 'LSX-2611-046'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -492, '2026-11-17', (select id from production_orders where code = 'LSX-2611-046'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -492, '2026-11-17', (select id from production_orders where code = 'LSX-2611-046'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -10, '2026-11-17', (select id from production_orders where code = 'LSX-2611-046'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -14, '2026-11-17', (select id from production_orders where code = 'LSX-2611-046'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -602, '2026-11-17', (select id from production_orders where code = 'LSX-2611-047'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -602, '2026-11-17', (select id from production_orders where code = 'LSX-2611-047'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -602, '2026-11-17', (select id from production_orders where code = 'LSX-2611-047'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -13, '2026-11-17', (select id from production_orders where code = 'LSX-2611-047'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1806, '2026-11-17', (select id from production_orders where code = 'LSX-2611-047'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -303, '2026-11-17', (select id from production_orders where code = 'LSX-2611-051'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -303, '2026-11-17', (select id from production_orders where code = 'LSX-2611-051'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -303, '2026-11-17', (select id from production_orders where code = 'LSX-2611-051'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-11-17', (select id from production_orders where code = 'LSX-2611-051'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -303, '2026-11-17', (select id from production_orders where code = 'LSX-2611-051'), null, null, timestamptz '2026-11-17 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1295, '2026-11-18', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 2957, '2026-11-18', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 2759, '2026-11-18', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -359, '2026-11-18', (select id from production_orders where code = 'LSX-2611-044'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -359, '2026-11-18', (select id from production_orders where code = 'LSX-2611-044'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -359, '2026-11-18', (select id from production_orders where code = 'LSX-2611-044'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-11-18', (select id from production_orders where code = 'LSX-2611-044'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -404, '2026-11-18', (select id from production_orders where code = 'LSX-2611-045'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -404, '2026-11-18', (select id from production_orders where code = 'LSX-2611-045'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -404, '2026-11-18', (select id from production_orders where code = 'LSX-2611-045'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-11-18', (select id from production_orders where code = 'LSX-2611-045'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -2020, '2026-11-18', (select id from production_orders where code = 'LSX-2611-045'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -235, '2026-11-18', (select id from production_orders where code = 'LSX-2611-049'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -235, '2026-11-18', (select id from production_orders where code = 'LSX-2611-049'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -235, '2026-11-18', (select id from production_orders where code = 'LSX-2611-049'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-11-18', (select id from production_orders where code = 'LSX-2611-049'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -235, '2026-11-18', (select id from production_orders where code = 'LSX-2611-049'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -65, '2026-11-18', (select id from production_orders where code = 'LSX-2611-050'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -65, '2026-11-18', (select id from production_orders where code = 'LSX-2611-050'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -65, '2026-11-18', (select id from production_orders where code = 'LSX-2611-050'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -1, '2026-11-18', (select id from production_orders where code = 'LSX-2611-050'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -2, '2026-11-18', (select id from production_orders where code = 'LSX-2611-050'), null, null, timestamptz '2026-11-18 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 52, '2026-11-19', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 2142, '2026-11-19', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'receipt', 1243, '2026-11-19', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -257, '2026-11-19', (select id from production_orders where code = 'LSX-2611-054'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -257, '2026-11-19', (select id from production_orders where code = 'LSX-2611-054'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -257, '2026-11-19', (select id from production_orders where code = 'LSX-2611-054'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-11-19', (select id from production_orders where code = 'LSX-2611-054'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -416, '2026-11-19', (select id from production_orders where code = 'LSX-2611-055'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -416, '2026-11-19', (select id from production_orders where code = 'LSX-2611-055'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -416, '2026-11-19', (select id from production_orders where code = 'LSX-2611-055'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-11-19', (select id from production_orders where code = 'LSX-2611-055'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -2080, '2026-11-19', (select id from production_orders where code = 'LSX-2611-055'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -11, '2026-11-19', (select id from production_orders where code = 'LSX-2611-055'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -266, '2026-11-19', (select id from production_orders where code = 'LSX-2611-057'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -266, '2026-11-19', (select id from production_orders where code = 'LSX-2611-057'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -266, '2026-11-19', (select id from production_orders where code = 'LSX-2611-057'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-11-19', (select id from production_orders where code = 'LSX-2611-057'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -266, '2026-11-19', (select id from production_orders where code = 'LSX-2611-057'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -7, '2026-11-19', (select id from production_orders where code = 'LSX-2611-057'), null, null, timestamptz '2026-11-19 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 909, '2026-11-20', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 2986, '2026-11-20', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -253, '2026-11-20', (select id from production_orders where code = 'LSX-2611-053'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -253, '2026-11-20', (select id from production_orders where code = 'LSX-2611-053'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -253, '2026-11-20', (select id from production_orders where code = 'LSX-2611-053'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-11-20', (select id from production_orders where code = 'LSX-2611-053'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -397, '2026-11-20', (select id from production_orders where code = 'LSX-2611-058'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -397, '2026-11-20', (select id from production_orders where code = 'LSX-2611-058'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -397, '2026-11-20', (select id from production_orders where code = 'LSX-2611-058'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-11-20', (select id from production_orders where code = 'LSX-2611-058'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -397, '2026-11-20', (select id from production_orders where code = 'LSX-2611-058'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -461, '2026-11-20', (select id from production_orders where code = 'LSX-2611-059'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -461, '2026-11-20', (select id from production_orders where code = 'LSX-2611-059'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -461, '2026-11-20', (select id from production_orders where code = 'LSX-2611-059'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -10, '2026-11-20', (select id from production_orders where code = 'LSX-2611-059'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -107, '2026-11-20', (select id from production_orders where code = 'LSX-2611-060'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -107, '2026-11-20', (select id from production_orders where code = 'LSX-2611-060'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -107, '2026-11-20', (select id from production_orders where code = 'LSX-2611-060'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-20', (select id from production_orders where code = 'LSX-2611-060'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -642, '2026-11-20', (select id from production_orders where code = 'LSX-2611-060'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -4, '2026-11-20', (select id from production_orders where code = 'LSX-2611-060'), null, null, timestamptz '2026-11-20 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 1127, '2026-11-21', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 2636, '2026-11-21', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 1333, '2026-11-21', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 39, '2026-11-21', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'receipt', 39, '2026-11-21', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -138, '2026-11-21', (select id from production_orders where code = 'LSX-2611-052'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -138, '2026-11-21', (select id from production_orders where code = 'LSX-2611-052'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -138, '2026-11-21', (select id from production_orders where code = 'LSX-2611-052'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -3, '2026-11-21', (select id from production_orders where code = 'LSX-2611-052'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -552, '2026-11-21', (select id from production_orders where code = 'LSX-2611-052'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -91, '2026-11-21', (select id from production_orders where code = 'LSX-2611-056'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -91, '2026-11-21', (select id from production_orders where code = 'LSX-2611-056'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -91, '2026-11-21', (select id from production_orders where code = 'LSX-2611-056'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-21', (select id from production_orders where code = 'LSX-2611-056'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -91, '2026-11-21', (select id from production_orders where code = 'LSX-2611-056'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -3, '2026-11-21', (select id from production_orders where code = 'LSX-2611-056'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -279, '2026-11-21', (select id from production_orders where code = 'LSX-2611-061'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -279, '2026-11-21', (select id from production_orders where code = 'LSX-2611-061'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -279, '2026-11-21', (select id from production_orders where code = 'LSX-2611-061'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-11-21', (select id from production_orders where code = 'LSX-2611-061'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1116, '2026-11-21', (select id from production_orders where code = 'LSX-2611-061'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -7, '2026-11-21', (select id from production_orders where code = 'LSX-2611-061'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -462, '2026-11-21', (select id from production_orders where code = 'LSX-2611-062'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -462, '2026-11-21', (select id from production_orders where code = 'LSX-2611-062'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -462, '2026-11-21', (select id from production_orders where code = 'LSX-2611-062'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -10, '2026-11-21', (select id from production_orders where code = 'LSX-2611-062'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1848, '2026-11-21', (select id from production_orders where code = 'LSX-2611-062'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -157, '2026-11-21', (select id from production_orders where code = 'LSX-2611-064'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -157, '2026-11-21', (select id from production_orders where code = 'LSX-2611-064'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -157, '2026-11-21', (select id from production_orders where code = 'LSX-2611-064'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -3, '2026-11-21', (select id from production_orders where code = 'LSX-2611-064'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -157, '2026-11-21', (select id from production_orders where code = 'LSX-2611-064'), null, null, timestamptz '2026-11-21 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 2354, '2026-11-23', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 2715, '2026-11-23', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 3738, '2026-11-23', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 27, '2026-11-23', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -525, '2026-11-23', (select id from production_orders where code = 'LSX-2611-063'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -525, '2026-11-23', (select id from production_orders where code = 'LSX-2611-063'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -525, '2026-11-23', (select id from production_orders where code = 'LSX-2611-063'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -11, '2026-11-23', (select id from production_orders where code = 'LSX-2611-063'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -525, '2026-11-23', (select id from production_orders where code = 'LSX-2611-063'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -15, '2026-11-23', (select id from production_orders where code = 'LSX-2611-063'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -587, '2026-11-23', (select id from production_orders where code = 'LSX-2611-070'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -587, '2026-11-23', (select id from production_orders where code = 'LSX-2611-070'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -587, '2026-11-23', (select id from production_orders where code = 'LSX-2611-070'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -13, '2026-11-23', (select id from production_orders where code = 'LSX-2611-070'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -16, '2026-11-23', (select id from production_orders where code = 'LSX-2611-070'), null, null, timestamptz '2026-11-23 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1672, '2026-11-24', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'receipt', 1764, '2026-11-24', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -631, '2026-11-24', (select id from production_orders where code = 'LSX-2611-065'), null, null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -631, '2026-11-24', (select id from production_orders where code = 'LSX-2611-065'), null, null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -631, '2026-11-24', (select id from production_orders where code = 'LSX-2611-065'), null, null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -14, '2026-11-24', (select id from production_orders where code = 'LSX-2611-065'), null, null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -3155, '2026-11-24', (select id from production_orders where code = 'LSX-2611-065'), null, null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -285, '2026-11-24', (select id from production_orders where code = 'LSX-2611-066'), null, null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -285, '2026-11-24', (select id from production_orders where code = 'LSX-2611-066'), null, null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -285, '2026-11-24', (select id from production_orders where code = 'LSX-2611-066'), null, null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-11-24', (select id from production_orders where code = 'LSX-2611-066'), null, null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1140, '2026-11-24', (select id from production_orders where code = 'LSX-2611-066'), null, null, timestamptz '2026-11-24 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 38, '2026-11-25', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 2694, '2026-11-25', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 1560, '2026-11-25', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -99, '2026-11-25', (select id from production_orders where code = 'LSX-2611-067'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -99, '2026-11-25', (select id from production_orders where code = 'LSX-2611-067'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -99, '2026-11-25', (select id from production_orders where code = 'LSX-2611-067'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-25', (select id from production_orders where code = 'LSX-2611-067'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -99, '2026-11-25', (select id from production_orders where code = 'LSX-2611-067'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -383, '2026-11-25', (select id from production_orders where code = 'LSX-2611-069'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -383, '2026-11-25', (select id from production_orders where code = 'LSX-2611-069'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -383, '2026-11-25', (select id from production_orders where code = 'LSX-2611-069'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-11-25', (select id from production_orders where code = 'LSX-2611-069'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -351, '2026-11-25', (select id from production_orders where code = 'LSX-2611-075'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -351, '2026-11-25', (select id from production_orders where code = 'LSX-2611-075'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -351, '2026-11-25', (select id from production_orders where code = 'LSX-2611-075'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-11-25', (select id from production_orders where code = 'LSX-2611-075'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -351, '2026-11-25', (select id from production_orders where code = 'LSX-2611-075'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -408, '2026-11-25', (select id from production_orders where code = 'LSX-2611-076'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -408, '2026-11-25', (select id from production_orders where code = 'LSX-2611-076'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -408, '2026-11-25', (select id from production_orders where code = 'LSX-2611-076'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-11-25', (select id from production_orders where code = 'LSX-2611-076'), null, null, timestamptz '2026-11-25 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 2453, '2026-11-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 2244, '2026-11-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 61, '2026-11-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 4575, '2026-11-26', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -102, '2026-11-26', (select id from production_orders where code = 'LSX-2611-068'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -102, '2026-11-26', (select id from production_orders where code = 'LSX-2611-068'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -102, '2026-11-26', (select id from production_orders where code = 'LSX-2611-068'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-26', (select id from production_orders where code = 'LSX-2611-068'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -190, '2026-11-26', (select id from production_orders where code = 'LSX-2611-072'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -190, '2026-11-26', (select id from production_orders where code = 'LSX-2611-072'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -190, '2026-11-26', (select id from production_orders where code = 'LSX-2611-072'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -4, '2026-11-26', (select id from production_orders where code = 'LSX-2611-072'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -311, '2026-11-26', (select id from production_orders where code = 'LSX-2611-073'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -311, '2026-11-26', (select id from production_orders where code = 'LSX-2611-073'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -311, '2026-11-26', (select id from production_orders where code = 'LSX-2611-073'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-11-26', (select id from production_orders where code = 'LSX-2611-073'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -419, '2026-11-26', (select id from production_orders where code = 'LSX-2611-079'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -419, '2026-11-26', (select id from production_orders where code = 'LSX-2611-079'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -419, '2026-11-26', (select id from production_orders where code = 'LSX-2611-079'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-11-26', (select id from production_orders where code = 'LSX-2611-079'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -11, '2026-11-26', (select id from production_orders where code = 'LSX-2611-079'), null, null, timestamptz '2026-11-26 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 2640, '2026-11-27', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -119, '2026-11-27', (select id from production_orders where code = 'LSX-2611-071'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -119, '2026-11-27', (select id from production_orders where code = 'LSX-2611-071'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -119, '2026-11-27', (select id from production_orders where code = 'LSX-2611-071'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-27', (select id from production_orders where code = 'LSX-2611-071'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -119, '2026-11-27', (select id from production_orders where code = 'LSX-2611-071'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -476, '2026-11-27', (select id from production_orders where code = 'LSX-2611-071'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -340, '2026-11-27', (select id from production_orders where code = 'LSX-2611-074'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -340, '2026-11-27', (select id from production_orders where code = 'LSX-2611-074'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -340, '2026-11-27', (select id from production_orders where code = 'LSX-2611-074'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-11-27', (select id from production_orders where code = 'LSX-2611-074'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -340, '2026-11-27', (select id from production_orders where code = 'LSX-2611-074'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -518, '2026-11-27', (select id from production_orders where code = 'LSX-2611-078'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -518, '2026-11-27', (select id from production_orders where code = 'LSX-2611-078'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -518, '2026-11-27', (select id from production_orders where code = 'LSX-2611-078'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -11, '2026-11-27', (select id from production_orders where code = 'LSX-2611-078'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -3108, '2026-11-27', (select id from production_orders where code = 'LSX-2611-078'), null, null, timestamptz '2026-11-27 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 2459, '2026-11-28', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1334, '2026-11-28', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -417, '2026-11-28', (select id from production_orders where code = 'LSX-2611-077'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -417, '2026-11-28', (select id from production_orders where code = 'LSX-2611-077'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -417, '2026-11-28', (select id from production_orders where code = 'LSX-2611-077'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-11-28', (select id from production_orders where code = 'LSX-2611-077'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -419, '2026-11-28', (select id from production_orders where code = 'LSX-2611-080'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -419, '2026-11-28', (select id from production_orders where code = 'LSX-2611-080'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -419, '2026-11-28', (select id from production_orders where code = 'LSX-2611-080'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-11-28', (select id from production_orders where code = 'LSX-2611-080'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -11, '2026-11-28', (select id from production_orders where code = 'LSX-2611-080'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -106, '2026-11-28', (select id from production_orders where code = 'LSX-2611-081'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -106, '2026-11-28', (select id from production_orders where code = 'LSX-2611-081'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -106, '2026-11-28', (select id from production_orders where code = 'LSX-2611-081'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-28', (select id from production_orders where code = 'LSX-2611-081'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -213, '2026-11-28', (select id from production_orders where code = 'LSX-2611-082'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -213, '2026-11-28', (select id from production_orders where code = 'LSX-2611-082'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -213, '2026-11-28', (select id from production_orders where code = 'LSX-2611-082'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -4, '2026-11-28', (select id from production_orders where code = 'LSX-2611-082'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -213, '2026-11-28', (select id from production_orders where code = 'LSX-2611-082'), null, null, timestamptz '2026-11-28 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 3778, '2026-11-30', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1748, '2026-11-30', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 40, '2026-11-30', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 2503, '2026-11-30', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -291, '2026-11-30', (select id from production_orders where code = 'LSX-2611-083'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -291, '2026-11-30', (select id from production_orders where code = 'LSX-2611-083'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -291, '2026-11-30', (select id from production_orders where code = 'LSX-2611-083'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-11-30', (select id from production_orders where code = 'LSX-2611-083'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -290, '2026-11-30', (select id from production_orders where code = 'LSX-2611-086'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -290, '2026-11-30', (select id from production_orders where code = 'LSX-2611-086'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -290, '2026-11-30', (select id from production_orders where code = 'LSX-2611-086'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-11-30', (select id from production_orders where code = 'LSX-2611-086'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1450, '2026-11-30', (select id from production_orders where code = 'LSX-2611-086'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -374, '2026-11-30', (select id from production_orders where code = 'LSX-2611-087'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -374, '2026-11-30', (select id from production_orders where code = 'LSX-2611-087'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -374, '2026-11-30', (select id from production_orders where code = 'LSX-2611-087'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-11-30', (select id from production_orders where code = 'LSX-2611-087'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1122, '2026-11-30', (select id from production_orders where code = 'LSX-2611-087'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -92, '2026-11-30', (select id from production_orders where code = 'LSX-2611-088'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -92, '2026-11-30', (select id from production_orders where code = 'LSX-2611-088'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -92, '2026-11-30', (select id from production_orders where code = 'LSX-2611-088'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-11-30', (select id from production_orders where code = 'LSX-2611-088'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -92, '2026-11-30', (select id from production_orders where code = 'LSX-2611-088'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -3, '2026-11-30', (select id from production_orders where code = 'LSX-2611-088'), null, null, timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'adjust', -118, '2026-11-30', null, null, 'Kiểm kê: nhãn hao hụt, rách', timestamptz '2026-11-30 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 760, '2026-12-01', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'receipt', 1073, '2026-12-01', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -346, '2026-12-01', (select id from production_orders where code = 'LSX-2611-084'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -346, '2026-12-01', (select id from production_orders where code = 'LSX-2611-084'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -346, '2026-12-01', (select id from production_orders where code = 'LSX-2611-084'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-12-01', (select id from production_orders where code = 'LSX-2611-084'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1730, '2026-12-01', (select id from production_orders where code = 'LSX-2611-084'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -486, '2026-12-01', (select id from production_orders where code = 'LSX-2611-085'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -486, '2026-12-01', (select id from production_orders where code = 'LSX-2611-085'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -486, '2026-12-01', (select id from production_orders where code = 'LSX-2611-085'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -10, '2026-12-01', (select id from production_orders where code = 'LSX-2611-085'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -331, '2026-12-01', (select id from production_orders where code = 'LSX-2611-090'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -331, '2026-12-01', (select id from production_orders where code = 'LSX-2611-090'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -331, '2026-12-01', (select id from production_orders where code = 'LSX-2611-090'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-12-01', (select id from production_orders where code = 'LSX-2611-090'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -331, '2026-12-01', (select id from production_orders where code = 'LSX-2611-090'), null, null, timestamptz '2026-12-01 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 1142, '2026-12-02', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1481, '2026-12-02', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 54, '2026-12-02', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -360, '2026-12-02', (select id from production_orders where code = 'LSX-2611-091'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -360, '2026-12-02', (select id from production_orders where code = 'LSX-2611-091'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -360, '2026-12-02', (select id from production_orders where code = 'LSX-2611-091'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-12-02', (select id from production_orders where code = 'LSX-2611-091'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -360, '2026-12-02', (select id from production_orders where code = 'LSX-2611-091'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -137, '2026-12-02', (select id from production_orders where code = 'LSX-2612-001'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -137, '2026-12-02', (select id from production_orders where code = 'LSX-2612-001'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -137, '2026-12-02', (select id from production_orders where code = 'LSX-2612-001'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -3, '2026-12-02', (select id from production_orders where code = 'LSX-2612-001'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -211, '2026-12-02', (select id from production_orders where code = 'LSX-2612-002'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -211, '2026-12-02', (select id from production_orders where code = 'LSX-2612-002'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -211, '2026-12-02', (select id from production_orders where code = 'LSX-2612-002'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -4, '2026-12-02', (select id from production_orders where code = 'LSX-2612-002'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -844, '2026-12-02', (select id from production_orders where code = 'LSX-2612-002'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -410, '2026-12-02', (select id from production_orders where code = 'LSX-2612-004'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -410, '2026-12-02', (select id from production_orders where code = 'LSX-2612-004'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -410, '2026-12-02', (select id from production_orders where code = 'LSX-2612-004'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-12-02', (select id from production_orders where code = 'LSX-2612-004'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -410, '2026-12-02', (select id from production_orders where code = 'LSX-2612-004'), null, null, timestamptz '2026-12-02 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 2332, '2026-12-03', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 2865, '2026-12-03', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 961, '2026-12-03', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1278, '2026-12-03', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'receipt', 1979, '2026-12-03', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -125, '2026-12-03', (select id from production_orders where code = 'LSX-2611-089'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -125, '2026-12-03', (select id from production_orders where code = 'LSX-2611-089'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -125, '2026-12-03', (select id from production_orders where code = 'LSX-2611-089'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-12-03', (select id from production_orders where code = 'LSX-2611-089'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -5, '2026-12-03', (select id from production_orders where code = 'LSX-2611-089'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -390, '2026-12-03', (select id from production_orders where code = 'LSX-2611-092'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -390, '2026-12-03', (select id from production_orders where code = 'LSX-2611-092'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -390, '2026-12-03', (select id from production_orders where code = 'LSX-2611-092'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-12-03', (select id from production_orders where code = 'LSX-2611-092'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -390, '2026-12-03', (select id from production_orders where code = 'LSX-2611-092'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1950, '2026-12-03', (select id from production_orders where code = 'LSX-2611-092'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -409, '2026-12-03', (select id from production_orders where code = 'LSX-2612-003'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -409, '2026-12-03', (select id from production_orders where code = 'LSX-2612-003'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -409, '2026-12-03', (select id from production_orders where code = 'LSX-2612-003'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-12-03', (select id from production_orders where code = 'LSX-2612-003'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -409, '2026-12-03', (select id from production_orders where code = 'LSX-2612-003'), null, null, timestamptz '2026-12-03 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 2563, '2026-12-04', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 46, '2026-12-04', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 3502, '2026-12-04', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'receipt', 42, '2026-12-04', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -420, '2026-12-04', (select id from production_orders where code = 'LSX-2612-005'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -420, '2026-12-04', (select id from production_orders where code = 'LSX-2612-005'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -420, '2026-12-04', (select id from production_orders where code = 'LSX-2612-005'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-12-04', (select id from production_orders where code = 'LSX-2612-005'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -62, '2026-12-04', (select id from production_orders where code = 'LSX-2612-007'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -62, '2026-12-04', (select id from production_orders where code = 'LSX-2612-007'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -62, '2026-12-04', (select id from production_orders where code = 'LSX-2612-007'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -1, '2026-12-04', (select id from production_orders where code = 'LSX-2612-007'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -310, '2026-12-04', (select id from production_orders where code = 'LSX-2612-007'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -109, '2026-12-04', (select id from production_orders where code = 'LSX-2612-009'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -109, '2026-12-04', (select id from production_orders where code = 'LSX-2612-009'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -109, '2026-12-04', (select id from production_orders where code = 'LSX-2612-009'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-12-04', (select id from production_orders where code = 'LSX-2612-009'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -685, '2026-12-04', (select id from production_orders where code = 'LSX-2612-010'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -685, '2026-12-04', (select id from production_orders where code = 'LSX-2612-010'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -685, '2026-12-04', (select id from production_orders where code = 'LSX-2612-010'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -15, '2026-12-04', (select id from production_orders where code = 'LSX-2612-010'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -685, '2026-12-04', (select id from production_orders where code = 'LSX-2612-010'), null, null, timestamptz '2026-12-04 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 2774, '2026-12-05', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 2045, '2026-12-05', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -442, '2026-12-05', (select id from production_orders where code = 'LSX-2612-006'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -442, '2026-12-05', (select id from production_orders where code = 'LSX-2612-006'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -442, '2026-12-05', (select id from production_orders where code = 'LSX-2612-006'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-12-05', (select id from production_orders where code = 'LSX-2612-006'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -442, '2026-12-05', (select id from production_orders where code = 'LSX-2612-006'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -370, '2026-12-05', (select id from production_orders where code = 'LSX-2612-008'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -370, '2026-12-05', (select id from production_orders where code = 'LSX-2612-008'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -370, '2026-12-05', (select id from production_orders where code = 'LSX-2612-008'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-12-05', (select id from production_orders where code = 'LSX-2612-008'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -370, '2026-12-05', (select id from production_orders where code = 'LSX-2612-008'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1850, '2026-12-05', (select id from production_orders where code = 'LSX-2612-008'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -10, '2026-12-05', (select id from production_orders where code = 'LSX-2612-008'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -303, '2026-12-05', (select id from production_orders where code = 'LSX-2612-012'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -303, '2026-12-05', (select id from production_orders where code = 'LSX-2612-012'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -303, '2026-12-05', (select id from production_orders where code = 'LSX-2612-012'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-12-05', (select id from production_orders where code = 'LSX-2612-012'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -303, '2026-12-05', (select id from production_orders where code = 'LSX-2612-012'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -8, '2026-12-05', (select id from production_orders where code = 'LSX-2612-012'), null, null, timestamptz '2026-12-05 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 2412, '2026-12-07', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 63, '2026-12-07', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'receipt', 3489, '2026-12-07', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 2782, '2026-12-07', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'receipt', 1609, '2026-12-07', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'adjust', 43, '2026-12-07', null, null, 'Kiểm kê: tìm thấy gói khóa kéo bỏ sót', timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -163, '2026-12-07', (select id from production_orders where code = 'LSX-2612-011'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -163, '2026-12-07', (select id from production_orders where code = 'LSX-2612-011'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -163, '2026-12-07', (select id from production_orders where code = 'LSX-2612-011'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -3, '2026-12-07', (select id from production_orders where code = 'LSX-2612-011'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -294, '2026-12-07', (select id from production_orders where code = 'LSX-2612-019'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -294, '2026-12-07', (select id from production_orders where code = 'LSX-2612-019'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -294, '2026-12-07', (select id from production_orders where code = 'LSX-2612-019'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -6, '2026-12-07', (select id from production_orders where code = 'LSX-2612-019'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -882, '2026-12-07', (select id from production_orders where code = 'LSX-2612-019'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -492, '2026-12-07', (select id from production_orders where code = 'LSX-2612-020'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -492, '2026-12-07', (select id from production_orders where code = 'LSX-2612-020'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -492, '2026-12-07', (select id from production_orders where code = 'LSX-2612-020'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -10, '2026-12-07', (select id from production_orders where code = 'LSX-2612-020'), null, null, timestamptz '2026-12-07 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 1609, '2026-12-08', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'receipt', 2130, '2026-12-08', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -129, '2026-12-08', (select id from production_orders where code = 'LSX-2612-013'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -129, '2026-12-08', (select id from production_orders where code = 'LSX-2612-013'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -129, '2026-12-08', (select id from production_orders where code = 'LSX-2612-013'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-12-08', (select id from production_orders where code = 'LSX-2612-013'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -516, '2026-12-08', (select id from production_orders where code = 'LSX-2612-013'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -362, '2026-12-08', (select id from production_orders where code = 'LSX-2612-014'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -362, '2026-12-08', (select id from production_orders where code = 'LSX-2612-014'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -362, '2026-12-08', (select id from production_orders where code = 'LSX-2612-014'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-12-08', (select id from production_orders where code = 'LSX-2612-014'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1810, '2026-12-08', (select id from production_orders where code = 'LSX-2612-014'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -456, '2026-12-08', (select id from production_orders where code = 'LSX-2612-015'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -456, '2026-12-08', (select id from production_orders where code = 'LSX-2612-015'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -456, '2026-12-08', (select id from production_orders where code = 'LSX-2612-015'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -10, '2026-12-08', (select id from production_orders where code = 'LSX-2612-015'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -2280, '2026-12-08', (select id from production_orders where code = 'LSX-2612-015'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -329, '2026-12-08', (select id from production_orders where code = 'LSX-2612-025'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -329, '2026-12-08', (select id from production_orders where code = 'LSX-2612-025'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -329, '2026-12-08', (select id from production_orders where code = 'LSX-2612-025'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-12-08', (select id from production_orders where code = 'LSX-2612-025'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -329, '2026-12-08', (select id from production_orders where code = 'LSX-2612-025'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -9, '2026-12-08', (select id from production_orders where code = 'LSX-2612-025'), null, null, timestamptz '2026-12-08 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'receipt', 2269, '2026-12-09', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'receipt', 1526, '2026-12-09', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'receipt', 51, '2026-12-09', null, (select id from suppliers order by id offset 3 limit 1), null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -252, '2026-12-09', (select id from production_orders where code = 'LSX-2612-018'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -252, '2026-12-09', (select id from production_orders where code = 'LSX-2612-018'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -252, '2026-12-09', (select id from production_orders where code = 'LSX-2612-018'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-12-09', (select id from production_orders where code = 'LSX-2612-018'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -1008, '2026-12-09', (select id from production_orders where code = 'LSX-2612-018'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -133, '2026-12-09', (select id from production_orders where code = 'LSX-2612-022'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -133, '2026-12-09', (select id from production_orders where code = 'LSX-2612-022'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -133, '2026-12-09', (select id from production_orders where code = 'LSX-2612-022'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -2, '2026-12-09', (select id from production_orders where code = 'LSX-2612-022'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -133, '2026-12-09', (select id from production_orders where code = 'LSX-2612-022'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -5, '2026-12-09', (select id from production_orders where code = 'LSX-2612-022'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -333, '2026-12-09', (select id from production_orders where code = 'LSX-2612-026'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -333, '2026-12-09', (select id from production_orders where code = 'LSX-2612-026'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -333, '2026-12-09', (select id from production_orders where code = 'LSX-2612-026'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-12-09', (select id from production_orders where code = 'LSX-2612-026'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -333, '2026-12-09', (select id from production_orders where code = 'LSX-2612-026'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -999, '2026-12-09', (select id from production_orders where code = 'LSX-2612-026'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P03'), 'issue', -9, '2026-12-09', (select id from production_orders where code = 'LSX-2612-026'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -425, '2026-12-09', (select id from production_orders where code = 'LSX-2612-029'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -425, '2026-12-09', (select id from production_orders where code = 'LSX-2612-029'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -425, '2026-12-09', (select id from production_orders where code = 'LSX-2612-029'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -9, '2026-12-09', (select id from production_orders where code = 'LSX-2612-029'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -425, '2026-12-09', (select id from production_orders where code = 'LSX-2612-029'), null, null, timestamptz '2026-12-09 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -64, '2026-12-10', (select id from production_orders where code = 'LSX-2612-016'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -64, '2026-12-10', (select id from production_orders where code = 'LSX-2612-016'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -64, '2026-12-10', (select id from production_orders where code = 'LSX-2612-016'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -1, '2026-12-10', (select id from production_orders where code = 'LSX-2612-016'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -64, '2026-12-10', (select id from production_orders where code = 'LSX-2612-016'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P08'), 'issue', -2, '2026-12-10', (select id from production_orders where code = 'LSX-2612-016'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -249, '2026-12-10', (select id from production_orders where code = 'LSX-2612-017'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -249, '2026-12-10', (select id from production_orders where code = 'LSX-2612-017'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -249, '2026-12-10', (select id from production_orders where code = 'LSX-2612-017'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-12-10', (select id from production_orders where code = 'LSX-2612-017'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -63, '2026-12-10', (select id from production_orders where code = 'LSX-2612-021'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -63, '2026-12-10', (select id from production_orders where code = 'LSX-2612-021'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -63, '2026-12-10', (select id from production_orders where code = 'LSX-2612-021'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -1, '2026-12-10', (select id from production_orders where code = 'LSX-2612-021'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P01'), 'issue', -315, '2026-12-10', (select id from production_orders where code = 'LSX-2612-021'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -243, '2026-12-10', (select id from production_orders where code = 'LSX-2612-023'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -243, '2026-12-10', (select id from production_orders where code = 'LSX-2612-023'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -243, '2026-12-10', (select id from production_orders where code = 'LSX-2612-023'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-12-10', (select id from production_orders where code = 'LSX-2612-023'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -243, '2026-12-10', (select id from production_orders where code = 'LSX-2612-023'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -243, '2026-12-10', (select id from production_orders where code = 'LSX-2612-024'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -243, '2026-12-10', (select id from production_orders where code = 'LSX-2612-024'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -243, '2026-12-10', (select id from production_orders where code = 'LSX-2612-024'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -5, '2026-12-10', (select id from production_orders where code = 'LSX-2612-024'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P02'), 'issue', -243, '2026-12-10', (select id from production_orders where code = 'LSX-2612-024'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -365, '2026-12-10', (select id from production_orders where code = 'LSX-2612-027'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -365, '2026-12-10', (select id from production_orders where code = 'LSX-2612-027'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -365, '2026-12-10', (select id from production_orders where code = 'LSX-2612-027'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -8, '2026-12-10', (select id from production_orders where code = 'LSX-2612-027'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P05'), 'issue', -318, '2026-12-10', (select id from production_orders where code = 'LSX-2612-028'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P07'), 'issue', -318, '2026-12-10', (select id from production_orders where code = 'LSX-2612-028'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P06'), 'issue', -318, '2026-12-10', (select id from production_orders where code = 'LSX-2612-028'), null, null, timestamptz '2026-12-10 10:00:00+07');
insert into accessory_moves (accessory_id, kind, quantity, move_date, order_id, supplier_id, note, created_at) values ((select id from accessories where code = 'P04'), 'issue', -7, '2026-12-10', (select id from production_orders where code = 'LSX-2612-028'), null, null, timestamptz '2026-12-10 10:00:00+07');
select set_config('app.user_id', 'f7c1209d-4078-5527-9496-19745dbe070c', true);

-- Sản lượng
insert into production_logs (order_id, zone_id, employee_id, log_date, quantity, defect_quantity, note, created_at) select o.id, z.id, e.id, v.d::date, v.q, v.f, v.n, v.t::timestamptz from (values
  ('LSX-2610-001', 'cut', null, '2026-10-31', 64, 2, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-001', 'accessory', null, '2026-10-31', 64, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-001', 'sew', '0914772607', '2026-11-02', 31, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-001', 'sew', '0914772607', '2026-11-03', 28, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-001', 'sew', '0914772607', '2026-11-04', 5, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-001', 'iron', null, '2026-11-03', 31, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-001', 'iron', null, '2026-11-04', 28, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-001', 'iron', null, '2026-11-05', 5, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2610-001', 'pack', null, '2026-11-06', 64, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2610-002', 'cut', null, '2026-10-31', 103, 2, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-002', 'accessory', null, '2026-10-31', 103, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-002', 'sew', '0986571162', '2026-11-02', 32, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-002', 'sew', '0986571162', '2026-11-03', 32, 0, 'Làm thêm giờ cuối ngày', '2026-11-03 17:10:00+07'),
  ('LSX-2610-002', 'sew', '0986571162', '2026-11-04', 27, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-002', 'sew', '0986571162', '2026-11-05', 12, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2610-002', 'iron', null, '2026-11-03', 32, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-002', 'iron', null, '2026-11-04', 32, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-002', 'iron', null, '2026-11-05', 27, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2610-002', 'iron', null, '2026-11-06', 12, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2610-002', 'pack', null, '2026-11-07', 103, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2610-003', 'cut', null, '2026-10-31', 265, 1, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-003', 'accessory', null, '2026-10-31', 265, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0320992660', '2026-11-02', 20, 1, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0329906585', '2026-11-02', 21, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0356402984', '2026-11-02', 20, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0395225634', '2026-11-02', 20, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0785181924', '2026-11-02', 20, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0818461787', '2026-11-02', 20, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0855731584', '2026-11-02', 21, 1, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0859087360', '2026-11-02', 21, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0905132337', '2026-11-02', 20, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0932597534', '2026-11-02', 21, 1, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0947711429', '2026-11-02', 21, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0978165008', '2026-11-02', 20, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'sew', '0984198188', '2026-11-02', 20, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-003', 'iron', null, '2026-11-03', 265, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-003', 'pack', null, '2026-11-04', 265, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-004', 'cut', null, '2026-10-31', 63, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-004', 'accessory', null, '2026-10-31', 63, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-004', 'sew', '0916985427', '2026-11-02', 24, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-004', 'sew', '0916985427', '2026-11-03', 30, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-004', 'sew', '0916985427', '2026-11-04', 9, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-004', 'iron', null, '2026-11-03', 24, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-004', 'iron', null, '2026-11-04', 30, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-004', 'iron', null, '2026-11-05', 9, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2610-004', 'pack', null, '2026-11-06', 63, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2610-005', 'cut', null, '2026-10-31', 221, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-005', 'accessory', null, '2026-10-31', 221, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0320992660', '2026-11-02', 16, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0356402984', '2026-11-02', 7, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0371181271', '2026-11-02', 19, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0376244306', '2026-11-02', 19, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0378592716', '2026-11-02', 16, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0385300254', '2026-11-02', 19, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0392207124', '2026-11-02', 17, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0395225634', '2026-11-02', 17, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0707562159', '2026-11-02', 16, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0818461787', '2026-11-02', 19, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0833085208', '2026-11-02', 16, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0859087360', '2026-11-02', 8, 0, 'Làm thêm giờ cuối ngày', '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0905132337', '2026-11-02', 16, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'sew', '0974473975', '2026-11-02', 16, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-005', 'iron', null, '2026-11-03', 221, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-005', 'pack', null, '2026-11-04', 221, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-006', 'cut', null, '2026-10-31', 262, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-006', 'accessory', null, '2026-10-31', 262, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0324034745', '2026-11-02', 17, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0356402984', '2026-11-02', 17, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0376244306', '2026-11-02', 18, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0385300254', '2026-11-02', 18, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0392207124', '2026-11-02', 17, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0707562159', '2026-11-02', 18, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0785181924', '2026-11-02', 17, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0855731584', '2026-11-02', 18, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0859087360', '2026-11-02', 18, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0885404174', '2026-11-02', 17, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0889389909', '2026-11-02', 17, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0932597534', '2026-11-02', 18, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0947711429', '2026-11-02', 17, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0978165008', '2026-11-02', 17, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'sew', '0984198188', '2026-11-02', 18, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-006', 'iron', null, '2026-11-03', 262, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-006', 'pack', null, '2026-11-04', 262, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-007', 'cut', null, '2026-11-02', 322, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-007', 'accessory', null, '2026-11-02', 322, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0324034745', '2026-11-03', 27, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0378592716', '2026-11-03', 27, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0385300254', '2026-11-03', 27, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0395225634', '2026-11-03', 27, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0818461787', '2026-11-03', 27, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0855731584', '2026-11-03', 27, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0885404174', '2026-11-03', 27, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0932597534', '2026-11-03', 26, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0947711429', '2026-11-03', 27, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0972266151', '2026-11-03', 26, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0974473975', '2026-11-03', 27, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'sew', '0978165008', '2026-11-03', 27, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-007', 'iron', null, '2026-11-04', 322, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-007', 'pack', null, '2026-11-05', 322, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2610-008', 'cut', null, '2026-10-31', 327, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-008', 'accessory', null, '2026-10-31', 327, 0, null, '2026-10-31 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0320992660', '2026-11-02', 6, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0324034745', '2026-11-02', 24, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0329906585', '2026-11-02', 23, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0371181271', '2026-11-02', 21, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0376244306', '2026-11-02', 7, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0378592716', '2026-11-02', 27, 2, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0392207124', '2026-11-02', 7, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0818461787', '2026-11-02', 7, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0885404174', '2026-11-02', 22, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0889389909', '2026-11-02', 24, 1, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0932597534', '2026-11-02', 7, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0972266151', '2026-11-02', 28, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0974473975', '2026-11-02', 26, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0320992660', '2026-11-03', 7, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0324034745', '2026-11-03', 7, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0329906585', '2026-11-03', 8, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0371181271', '2026-11-03', 8, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0376244306', '2026-11-03', 7, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0378592716', '2026-11-03', 7, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0392207124', '2026-11-03', 7, 0, 'Chỉnh form theo khách', '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0818461787', '2026-11-03', 8, 0, 'Chỉnh form theo khách', '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0885404174', '2026-11-03', 8, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0889389909', '2026-11-03', 7, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0932597534', '2026-11-03', 8, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0972266151', '2026-11-03', 8, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'sew', '0974473975', '2026-11-03', 8, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'iron', null, '2026-11-03', 229, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2610-008', 'iron', null, '2026-11-04', 98, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2610-008', 'pack', null, '2026-11-05', 327, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-001', 'cut', null, '2026-11-02', 111, 2, null, '2026-11-02 17:10:00+07'),
  ('LSX-2611-001', 'accessory', null, '2026-11-02', 111, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2611-001', 'sew', '0791269060', '2026-11-03', 32, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-03 17:10:00+07'),
  ('LSX-2611-001', 'sew', '0791269060', '2026-11-04', 26, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-001', 'sew', '0791269060', '2026-11-05', 31, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-001', 'sew', '0791269060', '2026-11-06', 22, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-001', 'iron', null, '2026-11-04', 32, 1, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-001', 'iron', null, '2026-11-05', 26, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-001', 'iron', null, '2026-11-06', 31, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-001', 'iron', null, '2026-11-07', 22, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-001', 'pack', null, '2026-11-09', 111, 1, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-002', 'cut', null, '2026-11-04', 116, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-002', 'accessory', null, '2026-11-04', 116, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-002', 'sew', '0914772607', '2026-11-05', 29, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-002', 'sew', '0914772607', '2026-11-06', 28, 2, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-002', 'sew', '0914772607', '2026-11-07', 31, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-002', 'sew', '0914772607', '2026-11-09', 28, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-002', 'iron', null, '2026-11-06', 29, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-002', 'iron', null, '2026-11-07', 28, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-002', 'iron', null, '2026-11-09', 31, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-002', 'iron', null, '2026-11-10', 28, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-002', 'pack', null, '2026-11-11', 116, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-003', 'cut', null, '2026-11-04', 349, 2, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-003', 'accessory', null, '2026-11-04', 349, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0320992660', '2026-11-05', 23, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0356402984', '2026-11-05', 30, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0371181271', '2026-11-05', 29, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0376244306', '2026-11-05', 30, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0378592716', '2026-11-05', 30, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0395225634', '2026-11-05', 29, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0707562159', '2026-11-05', 29, 2, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0785181924', '2026-11-05', 30, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0818461787', '2026-11-05', 29, 2, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0905132337', '2026-11-05', 30, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0932597534', '2026-11-05', 29, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'sew', '0974473975', '2026-11-05', 31, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-003', 'iron', null, '2026-11-06', 349, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-003', 'pack', null, '2026-11-07', 349, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-004', 'cut', null, '2026-11-04', 168, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-004', 'accessory', null, '2026-11-04', 168, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-004', 'sew', '0916985427', '2026-11-05', 26, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-004', 'sew', '0916985427', '2026-11-06', 30, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-004', 'sew', '0916985427', '2026-11-07', 28, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-004', 'sew', '0916985427', '2026-11-09', 32, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-004', 'sew', '0916985427', '2026-11-10', 25, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-004', 'sew', '0916985427', '2026-11-11', 27, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-11 17:10:00+07'),
  ('LSX-2611-004', 'iron', null, '2026-11-06', 26, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-004', 'iron', null, '2026-11-07', 30, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-004', 'iron', null, '2026-11-09', 28, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-004', 'iron', null, '2026-11-10', 32, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-004', 'iron', null, '2026-11-11', 25, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-004', 'iron', null, '2026-11-12', 27, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-004', 'pack', null, '2026-11-13', 168, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-005', 'cut', null, '2026-11-03', 342, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-005', 'accessory', null, '2026-11-03', 342, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0320992660', '2026-11-04', 28, 1, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0329906585', '2026-11-04', 29, 2, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0376244306', '2026-11-04', 28, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0378592716', '2026-11-04', 29, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0385300254', '2026-11-04', 29, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0395225634', '2026-11-04', 28, 2, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0785181924', '2026-11-04', 28, 1, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0818461787', '2026-11-04', 29, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0853557158', '2026-11-04', 28, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0905132337', '2026-11-04', 29, 1, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0974473975', '2026-11-04', 29, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'sew', '0978165008', '2026-11-04', 28, 1, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-005', 'iron', null, '2026-11-05', 342, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-005', 'pack', null, '2026-11-06', 342, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-006', 'cut', null, '2026-11-04', 419, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-006', 'accessory', null, '2026-11-04', 419, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0324034745', '2026-11-05', 43, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0329906585', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0356402984', '2026-11-05', 14, 0, 'Làm thêm giờ cuối ngày', '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0376244306', '2026-11-05', 8, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0378592716', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0385300254', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0392207124', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0395225634', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0707562159', '2026-11-05', 10, 0, 'Làm thêm giờ cuối ngày', '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0771336451', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0785181924', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0818461787', '2026-11-05', 10, 0, 'Chỉnh form theo khách', '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0833085208', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0853557158', '2026-11-05', 23, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0855731584', '2026-11-05', 42, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0859087360', '2026-11-05', 26, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0885404174', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0889389909', '2026-11-05', 25, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0905132337', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0947711429', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0972266151', '2026-11-05', 41, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0974473975', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0978165008', '2026-11-05', 47, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'sew', '0984198188', '2026-11-05', 10, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-006', 'iron', null, '2026-11-06', 419, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-006', 'pack', null, '2026-11-07', 419, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'cut', null, '2026-11-05', 525, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-007', 'accessory', null, '2026-11-05', 525, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0320992660', '2026-11-06', 18, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0329906585', '2026-11-06', 20, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0356402984', '2026-11-06', 11, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0392207124', '2026-11-06', 16, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0395225634', '2026-11-06', 11, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0771336451', '2026-11-06', 15, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0833085208', '2026-11-06', 17, 0, 'Làm thêm giờ cuối ngày', '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0855731584', '2026-11-06', 42, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0885404174', '2026-11-06', 17, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0889389909', '2026-11-06', 17, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0947711429', '2026-11-06', 13, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0972266151', '2026-11-06', 11, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0984198188', '2026-11-06', 11, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0320992660', '2026-11-07', 26, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0329906585', '2026-11-07', 26, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0356402984', '2026-11-07', 25, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0392207124', '2026-11-07', 26, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0395225634', '2026-11-07', 26, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0771336451', '2026-11-07', 25, 2, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0833085208', '2026-11-07', 25, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0855731584', '2026-11-07', 26, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0885404174', '2026-11-07', 26, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0889389909', '2026-11-07', 25, 2, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0947711429', '2026-11-07', 25, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'sew', '0984198188', '2026-11-07', 25, 2, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'iron', null, '2026-11-07', 219, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-007', 'iron', null, '2026-11-09', 306, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-007', 'pack', null, '2026-11-10', 525, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-008', 'cut', null, '2026-11-02', 619, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2611-008', 'accessory', null, '2026-11-02', 619, 0, null, '2026-11-02 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0320992660', '2026-11-03', 38, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0324034745', '2026-11-03', 6, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0329906585', '2026-11-03', 33, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0356402984', '2026-11-03', 23, 2, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0371181271', '2026-11-03', 28, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0376244306', '2026-11-03', 28, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0378592716', '2026-11-03', 12, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0385300254', '2026-11-03', 15, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0392207124', '2026-11-03', 37, 2, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0395225634', '2026-11-03', 15, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0707562159', '2026-11-03', 44, 2, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0771336451', '2026-11-03', 38, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0785181924', '2026-11-03', 45, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0818461787', '2026-11-03', 9, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0853557158', '2026-11-03', 38, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0855731584', '2026-11-03', 19, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0885404174', '2026-11-03', 12, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0889389909', '2026-11-03', 31, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0905132337', '2026-11-03', 41, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0947711429', '2026-11-03', 19, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0972266151', '2026-11-03', 8, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0974473975', '2026-11-03', 10, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0978165008', '2026-11-03', 14, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0984198188', '2026-11-03', 23, 1, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0324034745', '2026-11-04', 2, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0329906585', '2026-11-04', 2, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0371181271', '2026-11-04', 3, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0376244306', '2026-11-04', 3, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0378592716', '2026-11-04', 3, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0385300254', '2026-11-04', 2, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0771336451', '2026-11-04', 3, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0818461787', '2026-11-04', 2, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0855731584', '2026-11-04', 3, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0885404174', '2026-11-04', 3, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0889389909', '2026-11-04', 2, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0974473975', '2026-11-04', 2, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'sew', '0984198188', '2026-11-04', 3, 0, 'Chỉnh form theo khách', '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'iron', null, '2026-11-04', 586, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-008', 'iron', null, '2026-11-05', 33, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-008', 'pack', null, '2026-11-06', 619, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-009', 'cut', null, '2026-11-06', 132, 2, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-009', 'accessory', null, '2026-11-06', 132, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-009', 'sew', '0791269060', '2026-11-07', 32, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-009', 'sew', '0791269060', '2026-11-09', 25, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-009', 'sew', '0791269060', '2026-11-10', 26, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-009', 'sew', '0791269060', '2026-11-11', 31, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-009', 'sew', '0791269060', '2026-11-12', 18, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-009', 'iron', null, '2026-11-09', 32, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-009', 'iron', null, '2026-11-10', 25, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-009', 'iron', null, '2026-11-11', 26, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-009', 'iron', null, '2026-11-12', 31, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-009', 'iron', null, '2026-11-13', 18, 1, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-009', 'pack', null, '2026-11-14', 132, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-010', 'cut', null, '2026-11-03', 324, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-010', 'accessory', null, '2026-11-03', 324, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0320992660', '2026-11-04', 16, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0371181271', '2026-11-04', 18, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0385300254', '2026-11-04', 10, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0771336451', '2026-11-04', 14, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0853557158', '2026-11-04', 14, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0859087360', '2026-11-04', 21, 2, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0885404174', '2026-11-04', 19, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0889389909', '2026-11-04', 14, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0932597534', '2026-11-04', 18, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0947711429', '2026-11-04', 18, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0320992660', '2026-11-05', 16, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0371181271', '2026-11-05', 16, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0385300254', '2026-11-05', 16, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0771336451', '2026-11-05', 16, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0853557158', '2026-11-05', 16, 0, 'Vải lỗi đường chỉ, làm lại', '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0859087360', '2026-11-05', 16, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0885404174', '2026-11-05', 16, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0889389909', '2026-11-05', 17, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0932597534', '2026-11-05', 16, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'sew', '0947711429', '2026-11-05', 17, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'iron', null, '2026-11-05', 162, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-010', 'iron', null, '2026-11-06', 162, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-010', 'pack', null, '2026-11-07', 324, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'cut', null, '2026-11-06', 368, 2, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-011', 'accessory', null, '2026-11-06', 368, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0356402984', '2026-11-07', 21, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0392207124', '2026-11-07', 21, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0395225634', '2026-11-07', 15, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0771336451', '2026-11-07', 19, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0785181924', '2026-11-07', 32, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0833085208', '2026-11-07', 21, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0859087360', '2026-11-07', 33, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0885404174', '2026-11-07', 21, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0889389909', '2026-11-07', 21, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0905132337', '2026-11-07', 37, 2, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0932597534', '2026-11-07', 36, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0974473975', '2026-11-07', 37, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0978165008', '2026-11-07', 34, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'sew', '0984198188', '2026-11-07', 20, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-011', 'iron', null, '2026-11-09', 368, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-011', 'pack', null, '2026-11-10', 368, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-012', 'cut', null, '2026-11-03', 446, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-012', 'accessory', null, '2026-11-03', 446, 0, null, '2026-11-03 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0324034745', '2026-11-04', 38, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0329906585', '2026-11-04', 11, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0371181271', '2026-11-04', 23, 1, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0376244306', '2026-11-04', 11, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0378592716', '2026-11-04', 13, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0395225634', '2026-11-04', 10, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0771336451', '2026-11-04', 24, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0785181924', '2026-11-04', 17, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0818461787', '2026-11-04', 8, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0833085208', '2026-11-04', 44, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0855731584', '2026-11-04', 35, 1, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0859087360', '2026-11-04', 24, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0885404174', '2026-11-04', 22, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0889389909', '2026-11-04', 22, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0905132337', '2026-11-04', 13, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0932597534', '2026-11-04', 22, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0947711429', '2026-11-04', 24, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0972266151', '2026-11-04', 24, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0974473975', '2026-11-04', 11, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0978165008', '2026-11-04', 14, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'sew', '0984198188', '2026-11-04', 36, 0, null, '2026-11-04 17:10:00+07'),
  ('LSX-2611-012', 'iron', null, '2026-11-05', 446, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-012', 'pack', null, '2026-11-06', 446, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'cut', null, '2026-11-05', 575, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-013', 'accessory', null, '2026-11-05', 575, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0320992660', '2026-11-06', 2, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0324034745', '2026-11-06', 41, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0356402984', '2026-11-06', 2, 0, 'Làm thêm giờ cuối ngày', '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0371181271', '2026-11-06', 44, 2, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0376244306', '2026-11-06', 47, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0378592716', '2026-11-06', 44, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0385300254', '2026-11-06', 39, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0392207124', '2026-11-06', 2, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0395225634', '2026-11-06', 2, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0707562159', '2026-11-06', 44, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0771336451', '2026-11-06', 2, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0785181924', '2026-11-06', 41, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0818461787', '2026-11-06', 44, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0833085208', '2026-11-06', 2, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0853557158', '2026-11-06', 39, 2, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0855731584', '2026-11-06', 3, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0859087360', '2026-11-06', 41, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0885404174', '2026-11-06', 2, 0, null, '2026-11-06 17:10:00+07')
) v(c, z, p, d, q, f, n, t) join production_orders o on o.code = v.c join zones z on z.code = v.z left join employees e on e.phone = v.p;
insert into production_logs (order_id, zone_id, employee_id, log_date, quantity, defect_quantity, note, created_at) select o.id, z.id, e.id, v.d::date, v.q, v.f, v.n, v.t::timestamptz from (values
  ('LSX-2611-013', 'sew', '0889389909', '2026-11-06', 2, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0905132337', '2026-11-06', 44, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0972266151', '2026-11-06', 2, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0974473975', '2026-11-06', 43, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0978165008', '2026-11-06', 41, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'sew', '0984198188', '2026-11-06', 2, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-013', 'iron', null, '2026-11-07', 575, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-013', 'pack', null, '2026-11-09', 575, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-014', 'cut', null, '2026-11-05', 62, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-014', 'accessory', null, '2026-11-05', 62, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-014', 'sew', '0986571162', '2026-11-06', 31, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-014', 'sew', '0986571162', '2026-11-07', 31, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-014', 'iron', null, '2026-11-07', 31, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-014', 'iron', null, '2026-11-09', 31, 1, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-014', 'pack', null, '2026-11-10', 62, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-015', 'cut', null, '2026-11-06', 310, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-015', 'accessory', null, '2026-11-06', 310, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-015', 'sew', '0320992660', '2026-11-07', 13, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-015', 'sew', '0324034745', '2026-11-07', 42, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-015', 'sew', '0329906585', '2026-11-07', 13, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-015', 'sew', '0371181271', '2026-11-07', 42, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-015', 'sew', '0376244306', '2026-11-07', 38, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-015', 'sew', '0378592716', '2026-11-07', 41, 2, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-015', 'sew', '0707562159', '2026-11-07', 38, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-015', 'sew', '0818461787', '2026-11-07', 42, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-015', 'sew', '0855731584', '2026-11-07', 21, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-015', 'sew', '0947711429', '2026-11-07', 20, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-015', 'iron', null, '2026-11-09', 310, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-015', 'pack', null, '2026-11-10', 310, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-016', 'cut', null, '2026-11-07', 136, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-016', 'accessory', null, '2026-11-07', 136, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-016', 'sew', '0986571162', '2026-11-09', 30, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-016', 'sew', '0986571162', '2026-11-10', 29, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-016', 'sew', '0986571162', '2026-11-11', 28, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-016', 'sew', '0986571162', '2026-11-12', 27, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-016', 'sew', '0986571162', '2026-11-13', 22, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-016', 'iron', null, '2026-11-10', 30, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-016', 'iron', null, '2026-11-11', 29, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-016', 'iron', null, '2026-11-12', 28, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-016', 'iron', null, '2026-11-13', 27, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-016', 'iron', null, '2026-11-14', 22, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-016', 'pack', null, '2026-11-16', 136, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-017', 'cut', null, '2026-11-05', 305, 1, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-017', 'accessory', null, '2026-11-05', 305, 0, null, '2026-11-05 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0320992660', '2026-11-06', 26, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0329906585', '2026-11-06', 25, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0356402984', '2026-11-06', 25, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0392207124', '2026-11-06', 26, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0395225634', '2026-11-06', 25, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0771336451', '2026-11-06', 25, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0833085208', '2026-11-06', 26, 2, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0885404174', '2026-11-06', 26, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0889389909', '2026-11-06', 26, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0947711429', '2026-11-06', 25, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0972266151', '2026-11-06', 25, 1, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'sew', '0984198188', '2026-11-06', 25, 0, null, '2026-11-06 17:10:00+07'),
  ('LSX-2611-017', 'iron', null, '2026-11-07', 305, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-017', 'pack', null, '2026-11-09', 305, 1, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'cut', null, '2026-11-07', 331, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-018', 'accessory', null, '2026-11-07', 331, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0324034745', '2026-11-09', 26, 1, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0329906585', '2026-11-09', 25, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0356402984', '2026-11-09', 25, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0371181271', '2026-11-09', 25, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0376244306', '2026-11-09', 26, 1, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0385300254', '2026-11-09', 26, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0771336451', '2026-11-09', 26, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0818461787', '2026-11-09', 26, 1, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0833085208', '2026-11-09', 26, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0853557158', '2026-11-09', 25, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0855731584', '2026-11-09', 25, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0905132337', '2026-11-09', 25, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'sew', '0978165008', '2026-11-09', 25, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-018', 'iron', null, '2026-11-10', 331, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-018', 'pack', null, '2026-11-11', 331, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-019', 'cut', null, '2026-11-07', 419, 1, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-019', 'accessory', null, '2026-11-07', 419, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0329906585', '2026-11-09', 14, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0356402984', '2026-11-09', 13, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0371181271', '2026-11-09', 10, 0, 'Vải lỗi đường chỉ, làm lại', '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0376244306', '2026-11-09', 8, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0385300254', '2026-11-09', 8, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0771336451', '2026-11-09', 16, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0818461787', '2026-11-09', 13, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0853557158', '2026-11-09', 15, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0855731584', '2026-11-09', 14, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0905132337', '2026-11-09', 12, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0947711429', '2026-11-09', 40, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0329906585', '2026-11-10', 26, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0356402984', '2026-11-10', 26, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0371181271', '2026-11-10', 25, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0376244306', '2026-11-10', 25, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0771336451', '2026-11-10', 25, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0818461787', '2026-11-10', 26, 2, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0853557158', '2026-11-10', 25, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0855731584', '2026-11-10', 26, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0905132337', '2026-11-10', 26, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'sew', '0947711429', '2026-11-10', 26, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'iron', null, '2026-11-10', 163, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-019', 'iron', null, '2026-11-11', 256, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-019', 'pack', null, '2026-11-12', 419, 1, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-020', 'cut', null, '2026-11-07', 584, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-020', 'accessory', null, '2026-11-07', 584, 0, null, '2026-11-07 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0320992660', '2026-11-09', 45, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0329906585', '2026-11-09', 5, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0356402984', '2026-11-09', 5, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0371181271', '2026-11-09', 5, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0376244306', '2026-11-09', 4, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0378592716', '2026-11-09', 44, 2, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0385300254', '2026-11-09', 5, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0392207124', '2026-11-09', 39, 2, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0395225634', '2026-11-09', 42, 1, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0707562159', '2026-11-09', 42, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0771336451', '2026-11-09', 5, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0785181924', '2026-11-09', 46, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0833085208', '2026-11-09', 5, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0853557158', '2026-11-09', 5, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0855731584', '2026-11-09', 5, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0859087360', '2026-11-09', 5, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0885404174', '2026-11-09', 41, 0, 'Vải lỗi đường chỉ, làm lại', '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0889389909', '2026-11-09', 47, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0905132337', '2026-11-09', 4, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0932597534', '2026-11-09', 46, 1, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0947711429', '2026-11-09', 4, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0972266151', '2026-11-09', 43, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0974473975', '2026-11-09', 45, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0978165008', '2026-11-09', 5, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'sew', '0984198188', '2026-11-09', 42, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-020', 'iron', null, '2026-11-10', 584, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-020', 'pack', null, '2026-11-11', 584, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'cut', null, '2026-11-10', 392, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-021', 'accessory', null, '2026-11-10', 392, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-021', 'sew', '0324034745', '2026-11-11', 39, 2, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'sew', '0371181271', '2026-11-11', 40, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'sew', '0818461787', '2026-11-11', 38, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'sew', '0853557158', '2026-11-11', 39, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'sew', '0885404174', '2026-11-11', 39, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'sew', '0889389909', '2026-11-11', 39, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'sew', '0905132337', '2026-11-11', 39, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'sew', '0972266151', '2026-11-11', 39, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'sew', '0974473975', '2026-11-11', 40, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'sew', '0978165008', '2026-11-11', 40, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-021', 'iron', null, '2026-11-12', 392, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-021', 'pack', null, '2026-11-13', 392, 1, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-022', 'cut', null, '2026-11-09', 104, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-022', 'accessory', null, '2026-11-09', 104, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-022', 'sew', '0914772607', '2026-11-10', 27, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-022', 'sew', '0914772607', '2026-11-11', 25, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-022', 'sew', '0914772607', '2026-11-12', 28, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-022', 'sew', '0914772607', '2026-11-13', 24, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-022', 'iron', null, '2026-11-11', 27, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-022', 'iron', null, '2026-11-12', 25, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-022', 'iron', null, '2026-11-13', 28, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-022', 'iron', null, '2026-11-14', 24, 1, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-022', 'pack', null, '2026-11-16', 104, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-023', 'cut', null, '2026-11-11', 82, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-023', 'accessory', null, '2026-11-11', 82, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-023', 'sew', '0916985427', '2026-11-12', 27, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-023', 'sew', '0916985427', '2026-11-13', 27, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-023', 'sew', '0916985427', '2026-11-14', 28, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-023', 'iron', null, '2026-11-13', 27, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-023', 'iron', null, '2026-11-14', 27, 1, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-023', 'iron', null, '2026-11-16', 28, 1, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-023', 'pack', null, '2026-11-17', 82, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-024', 'cut', null, '2026-11-12', 83, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-024', 'accessory', null, '2026-11-12', 83, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-024', 'sew', '0791269060', '2026-11-13', 30, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-024', 'sew', '0791269060', '2026-11-14', 31, 1, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-024', 'sew', '0791269060', '2026-11-16', 22, 1, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-024', 'iron', null, '2026-11-14', 30, 1, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-024', 'iron', null, '2026-11-16', 31, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-024', 'iron', null, '2026-11-17', 22, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-024', 'pack', null, '2026-11-18', 83, 1, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-025', 'cut', null, '2026-11-10', 266, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-025', 'accessory', null, '2026-11-10', 266, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0329906585', '2026-11-11', 36, 2, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0356402984', '2026-11-11', 44, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0376244306', '2026-11-11', 16, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0378592716', '2026-11-11', 10, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0707562159', '2026-11-11', 7, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0833085208', '2026-11-11', 16, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0859087360', '2026-11-11', 38, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0932597534', '2026-11-11', 7, 0, 'Làm thêm giờ cuối ngày', '2026-11-11 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0947711429', '2026-11-11', 39, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0984198188', '2026-11-11', 11, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0356402984', '2026-11-12', 5, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0376244306', '2026-11-12', 5, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0378592716', '2026-11-12', 5, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0833085208', '2026-11-12', 5, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0859087360', '2026-11-12', 6, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0932597534', '2026-11-12', 5, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0947711429', '2026-11-12', 6, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-025', 'sew', '0984198188', '2026-11-12', 5, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-025', 'iron', null, '2026-11-12', 224, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-025', 'iron', null, '2026-11-13', 42, 1, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-025', 'pack', null, '2026-11-14', 266, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-026', 'cut', null, '2026-11-09', 526, 1, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-026', 'accessory', null, '2026-11-09', 526, 0, null, '2026-11-09 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0320992660', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0329906585', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0356402984', '2026-11-10', 12, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0371181271', '2026-11-10', 16, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0376244306', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0378592716', '2026-11-10', 13, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0392207124', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0395225634', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0771336451', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0785181924', '2026-11-10', 42, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0818461787', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0833085208', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0853557158', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0855731584', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0859087360', '2026-11-10', 47, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0885404174', '2026-11-10', 43, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0889389909', '2026-11-10', 45, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0905132337', '2026-11-10', 17, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0932597534', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0947711429', '2026-11-10', 19, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0972266151', '2026-11-10', 46, 1, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0974473975', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0978165008', '2026-11-10', 44, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'sew', '0984198188', '2026-11-10', 14, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-026', 'iron', null, '2026-11-11', 526, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-026', 'pack', null, '2026-11-12', 526, 1, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-027', 'cut', null, '2026-11-13', 148, 2, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-027', 'accessory', null, '2026-11-13', 148, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-027', 'sew', '0986571162', '2026-11-14', 29, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-027', 'sew', '0986571162', '2026-11-16', 28, 2, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-027', 'sew', '0986571162', '2026-11-17', 28, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-027', 'sew', '0986571162', '2026-11-18', 32, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-027', 'sew', '0986571162', '2026-11-19', 26, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-027', 'sew', '0986571162', '2026-11-20', 5, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-027', 'iron', null, '2026-11-16', 29, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-027', 'iron', null, '2026-11-17', 28, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-027', 'iron', null, '2026-11-18', 28, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-027', 'iron', null, '2026-11-19', 32, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-027', 'iron', null, '2026-11-20', 26, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-027', 'iron', null, '2026-11-21', 5, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-027', 'pack', null, '2026-11-23', 148, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-028', 'cut', null, '2026-11-12', 246, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-028', 'accessory', null, '2026-11-12', 246, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0356402984', '2026-11-13', 20, 1, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0376244306', '2026-11-13', 17, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0392207124', '2026-11-13', 20, 1, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0395225634', '2026-11-13', 19, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0707562159', '2026-11-13', 20, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0771336451', '2026-11-13', 19, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0785181924', '2026-11-13', 19, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0833085208', '2026-11-13', 16, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0853557158', '2026-11-13', 20, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0889389909', '2026-11-13', 19, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0932597534', '2026-11-13', 20, 2, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0974473975', '2026-11-13', 17, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'sew', '0984198188', '2026-11-13', 20, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-028', 'iron', null, '2026-11-14', 246, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-028', 'pack', null, '2026-11-16', 246, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-029', 'cut', null, '2026-11-12', 326, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-029', 'accessory', null, '2026-11-12', 326, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0320992660', '2026-11-13', 23, 1, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0329906585', '2026-11-13', 20, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0356402984', '2026-11-13', 20, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0371181271', '2026-11-13', 1, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0378592716', '2026-11-13', 23, 1, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0385300254', '2026-11-13', 1, 0, 'Chỉnh form theo khách', '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0392207124', '2026-11-13', 25, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0395225634', '2026-11-13', 22, 2, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0785181924', '2026-11-13', 23, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0818461787', '2026-11-13', 22, 2, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0853557158', '2026-11-13', 19, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0855731584', '2026-11-13', 1, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0859087360', '2026-11-13', 22, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0885404174', '2026-11-13', 21, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0905132337', '2026-11-13', 16, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0932597534', '2026-11-13', 19, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0947711429', '2026-11-13', 1, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0978165008', '2026-11-13', 24, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'sew', '0984198188', '2026-11-13', 23, 1, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-029', 'iron', null, '2026-11-14', 326, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-029', 'pack', null, '2026-11-16', 326, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-030', 'cut', null, '2026-11-11', 387, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-030', 'accessory', null, '2026-11-11', 387, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0320992660', '2026-11-12', 28, 2, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0324034745', '2026-11-12', 28, 1, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0356402984', '2026-11-12', 27, 1, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0371181271', '2026-11-12', 28, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0378592716', '2026-11-12', 27, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0385300254', '2026-11-12', 28, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0392207124', '2026-11-12', 28, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0395225634', '2026-11-12', 28, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0771336451', '2026-11-12', 28, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0853557158', '2026-11-12', 27, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0855731584', '2026-11-12', 27, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0889389909', '2026-11-12', 27, 1, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0974473975', '2026-11-12', 28, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'sew', '0978165008', '2026-11-12', 28, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-030', 'iron', null, '2026-11-13', 387, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-030', 'pack', null, '2026-11-14', 387, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-031', 'cut', null, '2026-11-10', 410, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-031', 'accessory', null, '2026-11-10', 410, 0, null, '2026-11-10 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0371181271', '2026-11-11', 7, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0376244306', '2026-11-11', 31, 2, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0378592716', '2026-11-11', 31, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0385300254', '2026-11-11', 39, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0392207124', '2026-11-11', 38, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0395225634', '2026-11-11', 40, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0707562159', '2026-11-11', 39, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0771336451', '2026-11-11', 40, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0833085208', '2026-11-11', 31, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0853557158', '2026-11-11', 6, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0855731584', '2026-11-11', 40, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0932597534', '2026-11-11', 31, 1, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0972266151', '2026-11-11', 6, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'sew', '0984198188', '2026-11-11', 31, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-031', 'iron', null, '2026-11-12', 410, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-031', 'pack', null, '2026-11-13', 410, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-032', 'cut', null, '2026-11-13', 479, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-032', 'accessory', null, '2026-11-13', 479, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0320992660', '2026-11-14', 34, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0329906585', '2026-11-14', 34, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0356402984', '2026-11-14', 34, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0376244306', '2026-11-14', 34, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0378592716', '2026-11-14', 34, 2, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0392207124', '2026-11-14', 34, 1, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0395225634', '2026-11-14', 34, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0785181924', '2026-11-14', 35, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0818461787', '2026-11-14', 35, 2, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0855731584', '2026-11-14', 34, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0859087360', '2026-11-14', 34, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0947711429', '2026-11-14', 34, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0974473975', '2026-11-14', 35, 2, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'sew', '0984198188', '2026-11-14', 34, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-032', 'iron', null, '2026-11-16', 479, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-032', 'pack', null, '2026-11-17', 479, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-033', 'cut', null, '2026-11-14', 460, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-033', 'accessory', null, '2026-11-14', 460, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0320992660', '2026-11-16', 46, 1, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0329906585', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0356402984', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0371181271', '2026-11-16', 6, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0376244306', '2026-11-16', 6, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0378592716', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0385300254', '2026-11-16', 15, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0392207124', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0395225634', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0707562159', '2026-11-16', 42, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0771336451', '2026-11-16', 40, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0785181924', '2026-11-16', 7, 0, 'Làm thêm giờ cuối ngày', '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0818461787', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0833085208', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0853557158', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0855731584', '2026-11-16', 15, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0859087360', '2026-11-16', 11, 0, 'Chỉnh form theo khách', '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0885404174', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0889389909', '2026-11-16', 45, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0905132337', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0932597534', '2026-11-16', 44, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0941225962', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0947711429', '2026-11-16', 44, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0972266151', '2026-11-16', 13, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0978165008', '2026-11-16', 7, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'sew', '0984198188', '2026-11-16', 42, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-033', 'iron', null, '2026-11-17', 460, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-033', 'pack', null, '2026-11-18', 460, 1, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-034', 'cut', null, '2026-11-11', 482, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-034', 'accessory', null, '2026-11-11', 482, 0, null, '2026-11-11 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0320992660', '2026-11-12', 14, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0324034745', '2026-11-12', 13, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0356402984', '2026-11-12', 11, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0371181271', '2026-11-12', 13, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0376244306', '2026-11-12', 41, 1, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0378592716', '2026-11-12', 9, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0385300254', '2026-11-12', 11, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0392207124', '2026-11-12', 12, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0395225634', '2026-11-12', 15, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0771336451', '2026-11-12', 19, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0785181924', '2026-11-12', 45, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0818461787', '2026-11-12', 21, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0833085208', '2026-11-12', 22, 1, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0853557158', '2026-11-12', 16, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0855731584', '2026-11-12', 16, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0859087360', '2026-11-12', 21, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0885404174', '2026-11-12', 24, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0889389909', '2026-11-12', 17, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0932597534', '2026-11-12', 21, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0947711429', '2026-11-12', 19, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0972266151', '2026-11-12', 45, 1, 'Chỉnh form theo khách', '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0974473975', '2026-11-12', 13, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0978165008', '2026-11-12', 11, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'sew', '0984198188', '2026-11-12', 33, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-034', 'iron', null, '2026-11-13', 482, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-034', 'pack', null, '2026-11-14', 482, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-035', 'cut', null, '2026-11-12', 290, 1, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-035', 'accessory', null, '2026-11-12', 290, 0, null, '2026-11-12 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0320992660', '2026-11-13', 22, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0329906585', '2026-11-13', 22, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0376244306', '2026-11-13', 22, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0707562159', '2026-11-13', 22, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0818461787', '2026-11-13', 22, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0833085208', '2026-11-13', 22, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0855731584', '2026-11-13', 22, 0, 'Chỉnh form theo khách', '2026-11-13 17:10:00+07')
) v(c, z, p, d, q, f, n, t) join production_orders o on o.code = v.c join zones z on z.code = v.z left join employees e on e.phone = v.p;
insert into production_logs (order_id, zone_id, employee_id, log_date, quantity, defect_quantity, note, created_at) select o.id, z.id, e.id, v.d::date, v.q, v.f, v.n, v.t::timestamptz from (values
  ('LSX-2611-035', 'sew', '0859087360', '2026-11-13', 23, 1, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0885404174', '2026-11-13', 22, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0905132337', '2026-11-13', 23, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0947711429', '2026-11-13', 22, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0972266151', '2026-11-13', 23, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'sew', '0974473975', '2026-11-13', 23, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-035', 'iron', null, '2026-11-14', 290, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-035', 'pack', null, '2026-11-16', 290, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-036', 'cut', null, '2026-11-13', 560, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-036', 'accessory', null, '2026-11-13', 560, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0320992660', '2026-11-14', 7, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0324034745', '2026-11-14', 37, 1, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0329906585', '2026-11-14', 9, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0356402984', '2026-11-14', 11, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0371181271', '2026-11-14', 35, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0376244306', '2026-11-14', 7, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0385300254', '2026-11-14', 41, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0392207124', '2026-11-14', 6, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0395225634', '2026-11-14', 7, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0707562159', '2026-11-14', 34, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0785181924', '2026-11-14', 9, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0818461787', '2026-11-14', 6, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0833085208', '2026-11-14', 43, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0853557158', '2026-11-14', 41, 1, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0855731584', '2026-11-14', 12, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0859087360', '2026-11-14', 13, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0885404174', '2026-11-14', 44, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0889389909', '2026-11-14', 39, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0905132337', '2026-11-14', 37, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0932597534', '2026-11-14', 35, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0947711429', '2026-11-14', 6, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0972266151', '2026-11-14', 44, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'sew', '0978165008', '2026-11-14', 37, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-036', 'iron', null, '2026-11-16', 560, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-036', 'pack', null, '2026-11-17', 560, 1, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-037', 'cut', null, '2026-11-13', 101, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-037', 'accessory', null, '2026-11-13', 101, 0, null, '2026-11-13 17:10:00+07'),
  ('LSX-2611-037', 'sew', '0914772607', '2026-11-14', 32, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-037', 'sew', '0914772607', '2026-11-16', 27, 1, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-037', 'sew', '0914772607', '2026-11-17', 24, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-037', 'sew', '0914772607', '2026-11-18', 18, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-037', 'iron', null, '2026-11-16', 32, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-037', 'iron', null, '2026-11-17', 27, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-037', 'iron', null, '2026-11-18', 24, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-037', 'iron', null, '2026-11-19', 18, 1, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-037', 'pack', null, '2026-11-20', 101, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-038', 'cut', null, '2026-11-14', 156, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-038', 'accessory', null, '2026-11-14', 156, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-038', 'sew', '0916985427', '2026-11-16', 29, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-038', 'sew', '0916985427', '2026-11-17', 32, 1, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-038', 'sew', '0916985427', '2026-11-18', 30, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-038', 'sew', '0916985427', '2026-11-19', 31, 1, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-038', 'sew', '0916985427', '2026-11-20', 28, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-038', 'sew', '0916985427', '2026-11-21', 6, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-038', 'iron', null, '2026-11-17', 29, 1, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-038', 'iron', null, '2026-11-18', 32, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-038', 'iron', null, '2026-11-19', 30, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-038', 'iron', null, '2026-11-20', 31, 1, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-038', 'iron', null, '2026-11-21', 28, 1, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-038', 'iron', null, '2026-11-23', 6, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-038', 'pack', null, '2026-11-24', 156, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-039', 'cut', null, '2026-11-14', 205, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-039', 'accessory', null, '2026-11-14', 205, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0329906585', '2026-11-16', 21, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0376244306', '2026-11-16', 20, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0378592716', '2026-11-16', 8, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0392207124', '2026-11-16', 27, 1, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0395225634', '2026-11-16', 11, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0818461787', '2026-11-16', 20, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0833085208', '2026-11-16', 21, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0853557158', '2026-11-16', 22, 2, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0885404174', '2026-11-16', 26, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0941225962', '2026-11-16', 8, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'sew', '0978165008', '2026-11-16', 21, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-039', 'iron', null, '2026-11-17', 205, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-039', 'pack', null, '2026-11-18', 205, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-040', 'cut', null, '2026-11-16', 223, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-040', 'accessory', null, '2026-11-16', 223, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-040', 'sew', '0329906585', '2026-11-17', 27, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-040', 'sew', '0376244306', '2026-11-17', 29, 1, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-040', 'sew', '0392207124', '2026-11-17', 27, 1, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-040', 'sew', '0818461787', '2026-11-17', 10, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-040', 'sew', '0853557158', '2026-11-17', 13, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-040', 'sew', '0885404174', '2026-11-17', 13, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-17 17:10:00+07'),
  ('LSX-2611-040', 'sew', '0905132337', '2026-11-17', 21, 2, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-040', 'sew', '0932597534', '2026-11-17', 27, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-040', 'sew', '0972266151', '2026-11-17', 27, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-040', 'sew', '0974473975', '2026-11-17', 29, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-040', 'iron', null, '2026-11-18', 223, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-040', 'pack', null, '2026-11-19', 223, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-041', 'cut', null, '2026-11-14', 315, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-041', 'accessory', null, '2026-11-14', 315, 0, null, '2026-11-14 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0356402984', '2026-11-16', 29, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0371181271', '2026-11-16', 29, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0378592716', '2026-11-16', 28, 2, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0385300254', '2026-11-16', 29, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0395225634', '2026-11-16', 28, 0, 'Chỉnh form theo khách', '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0785181924', '2026-11-16', 29, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0855731584', '2026-11-16', 29, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0859087360', '2026-11-16', 29, 1, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0905132337', '2026-11-16', 29, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0941225962', '2026-11-16', 28, 1, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'sew', '0972266151', '2026-11-16', 28, 1, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-041', 'iron', null, '2026-11-17', 315, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-041', 'pack', null, '2026-11-18', 315, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-042', 'cut', null, '2026-11-16', 502, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-042', 'accessory', null, '2026-11-16', 502, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0320992660', '2026-11-17', 25, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0329906585', '2026-11-17', 12, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0356402984', '2026-11-17', 39, 1, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0371181271', '2026-11-17', 11, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0376244306', '2026-11-17', 12, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0378592716', '2026-11-17', 21, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0385300254', '2026-11-17', 28, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0392207124', '2026-11-17', 12, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0395225634', '2026-11-17', 12, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0707562159', '2026-11-17', 27, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0771336451', '2026-11-17', 24, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0785181924', '2026-11-17', 23, 2, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0818461787', '2026-11-17', 12, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0833085208', '2026-11-17', 43, 1, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0853557158', '2026-11-17', 12, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0855731584', '2026-11-17', 11, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0859087360', '2026-11-17', 12, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0885404174', '2026-11-17', 12, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0889389909', '2026-11-17', 24, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0932597534', '2026-11-17', 12, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0947711429', '2026-11-17', 43, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0972266151', '2026-11-17', 12, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0974473975', '2026-11-17', 11, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0978165008', '2026-11-17', 28, 1, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'sew', '0984198188', '2026-11-17', 24, 1, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-042', 'iron', null, '2026-11-18', 502, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-042', 'pack', null, '2026-11-19', 502, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-043', 'cut', null, '2026-11-16', 272, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-043', 'accessory', null, '2026-11-16', 272, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0320992660', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0378592716', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0385300254', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0395225634', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0707562159', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0771336451', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0785181924', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0818461787', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0853557158', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0855731584', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0885404174', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0889389909', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0905132337', '2026-11-17', 19, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0978165008', '2026-11-17', 18, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'sew', '0984198188', '2026-11-17', 19, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-043', 'iron', null, '2026-11-18', 272, 1, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-043', 'pack', null, '2026-11-19', 272, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'cut', null, '2026-11-18', 359, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-044', 'accessory', null, '2026-11-18', 359, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0320992660', '2026-11-19', 27, 1, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0324034745', '2026-11-19', 25, 2, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0329906585', '2026-11-19', 46, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0378592716', '2026-11-19', 19, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0392207124', '2026-11-19', 18, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0395225634', '2026-11-19', 34, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0771336451', '2026-11-19', 25, 1, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0853557158', '2026-11-19', 26, 2, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0859087360', '2026-11-19', 39, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0978165008', '2026-11-19', 7, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0984198188', '2026-11-19', 40, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0320992660', '2026-11-20', 5, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0324034745', '2026-11-20', 5, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0329906585', '2026-11-20', 5, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0378592716', '2026-11-20', 5, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0392207124', '2026-11-20', 5, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0395225634', '2026-11-20', 5, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0771336451', '2026-11-20', 5, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0853557158', '2026-11-20', 5, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0859087360', '2026-11-20', 4, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0978165008', '2026-11-20', 5, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'sew', '0984198188', '2026-11-20', 4, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'iron', null, '2026-11-20', 306, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-044', 'iron', null, '2026-11-21', 53, 1, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-044', 'pack', null, '2026-11-23', 359, 1, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-045', 'cut', null, '2026-11-18', 404, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-045', 'accessory', null, '2026-11-18', 404, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0324034745', '2026-11-19', 7, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0356402984', '2026-11-19', 6, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0371181271', '2026-11-19', 41, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0376244306', '2026-11-19', 28, 1, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0378592716', '2026-11-19', 6, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0385300254', '2026-11-19', 22, 1, 'Vải lỗi đường chỉ, làm lại', '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0392207124', '2026-11-19', 6, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0395225634', '2026-11-19', 7, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0707562159', '2026-11-19', 18, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0771336451', '2026-11-19', 7, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0785181924', '2026-11-19', 6, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0818461787', '2026-11-19', 24, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0833085208', '2026-11-19', 34, 1, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0855731584', '2026-11-19', 40, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0859087360', '2026-11-19', 6, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0885404174', '2026-11-19', 6, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0889389909', '2026-11-19', 31, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0932597534', '2026-11-19', 25, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0947711429', '2026-11-19', 24, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0972266151', '2026-11-19', 24, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0974473975', '2026-11-19', 29, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'sew', '0984198188', '2026-11-19', 7, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-045', 'iron', null, '2026-11-20', 404, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-045', 'pack', null, '2026-11-21', 404, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-046', 'cut', null, '2026-11-17', 492, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-046', 'accessory', null, '2026-11-17', 492, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0324034745', '2026-11-18', 12, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0356402984', '2026-11-18', 33, 1, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0376244306', '2026-11-18', 14, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0392207124', '2026-11-18', 37, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0771336451', '2026-11-18', 38, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0785181924', '2026-11-18', 33, 1, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0833085208', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0853557158', '2026-11-18', 7, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0885404174', '2026-11-18', 15, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0889389909', '2026-11-18', 36, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0941225962', '2026-11-18', 10, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0947711429', '2026-11-18', 35, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0974473975', '2026-11-18', 10, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0978165008', '2026-11-18', 16, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0324034745', '2026-11-19', 13, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0356402984', '2026-11-19', 13, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0376244306', '2026-11-19', 14, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0392207124', '2026-11-19', 14, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0771336451', '2026-11-19', 13, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0785181924', '2026-11-19', 14, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0833085208', '2026-11-19', 13, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0853557158', '2026-11-19', 13, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0885404174', '2026-11-19', 13, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0889389909', '2026-11-19', 13, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0941225962', '2026-11-19', 14, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0947711429', '2026-11-19', 14, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0974473975', '2026-11-19', 13, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'sew', '0978165008', '2026-11-19', 13, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'iron', null, '2026-11-19', 305, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-046', 'iron', null, '2026-11-20', 187, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-046', 'pack', null, '2026-11-21', 492, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-047', 'cut', null, '2026-11-17', 602, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-047', 'accessory', null, '2026-11-17', 602, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0320992660', '2026-11-18', 45, 1, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0324034745', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0329906585', '2026-11-18', 25, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0356402984', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0371181271', '2026-11-18', 43, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0376244306', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0378592716', '2026-11-18', 47, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0385300254', '2026-11-18', 18, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0392207124', '2026-11-18', 8, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0395225634', '2026-11-18', 21, 1, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0707562159', '2026-11-18', 19, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0771336451', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0785181924', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0818461787', '2026-11-18', 42, 1, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0833085208', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0853557158', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0855731584', '2026-11-18', 20, 2, 'Chỉnh form theo khách', '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0859087360', '2026-11-18', 45, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0885404174', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0889389909', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0905132337', '2026-11-18', 25, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0932597534', '2026-11-18', 43, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0941225962', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0947711429', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0972266151', '2026-11-18', 38, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0974473975', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0978165008', '2026-11-18', 9, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'sew', '0984198188', '2026-11-18', 46, 2, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-047', 'iron', null, '2026-11-19', 602, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-047', 'pack', null, '2026-11-20', 602, 1, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-048', 'cut', null, '2026-11-16', 86, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-048', 'accessory', null, '2026-11-16', 86, 0, null, '2026-11-16 17:10:00+07'),
  ('LSX-2611-048', 'sew', '0791269060', '2026-11-17', 30, 1, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-048', 'sew', '0791269060', '2026-11-18', 24, 2, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-048', 'sew', '0791269060', '2026-11-20', 29, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-048', 'sew', '0791269060', '2026-11-21', 3, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-048', 'iron', null, '2026-11-18', 30, 1, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-048', 'iron', null, '2026-11-19', 24, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-048', 'iron', null, '2026-11-21', 29, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-048', 'iron', null, '2026-11-23', 3, 1, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-048', 'pack', null, '2026-11-24', 86, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-049', 'cut', null, '2026-11-18', 235, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-049', 'accessory', null, '2026-11-18', 235, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0320992660', '2026-11-19', 19, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0356402984', '2026-11-19', 19, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0378592716', '2026-11-19', 19, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0385300254', '2026-11-19', 19, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0707562159', '2026-11-19', 20, 1, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0785181924', '2026-11-19', 20, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0818461787', '2026-11-19', 20, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0885404174', '2026-11-19', 20, 1, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0932597534', '2026-11-19', 19, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0941225962', '2026-11-19', 20, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0972266151', '2026-11-19', 20, 2, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'sew', '0978165008', '2026-11-19', 20, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-049', 'iron', null, '2026-11-20', 235, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-049', 'pack', null, '2026-11-21', 235, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-050', 'cut', null, '2026-11-18', 65, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-050', 'accessory', null, '2026-11-18', 65, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-050', 'sew', '0914772607', '2026-11-19', 30, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-050', 'sew', '0914772607', '2026-11-20', 26, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-050', 'sew', '0914772607', '2026-11-21', 9, 0, 'Làm thêm giờ cuối ngày', '2026-11-21 17:10:00+07'),
  ('LSX-2611-050', 'iron', null, '2026-11-20', 30, 1, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-050', 'iron', null, '2026-11-21', 26, 1, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-050', 'iron', null, '2026-11-23', 9, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-050', 'pack', null, '2026-11-24', 65, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-051', 'cut', null, '2026-11-17', 303, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-051', 'accessory', null, '2026-11-17', 303, 0, null, '2026-11-17 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0324034745', '2026-11-18', 22, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0329906585', '2026-11-18', 21, 2, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0376244306', '2026-11-18', 21, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0385300254', '2026-11-18', 22, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0395225634', '2026-11-18', 21, 2, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0707562159', '2026-11-18', 22, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0833085208', '2026-11-18', 22, 2, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0853557158', '2026-11-18', 22, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0855731584', '2026-11-18', 22, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0885404174', '2026-11-18', 22, 2, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0905132337', '2026-11-18', 22, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0941225962', '2026-11-18', 21, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0974473975', '2026-11-18', 22, 0, 'Làm thêm giờ cuối ngày', '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'sew', '0978165008', '2026-11-18', 21, 0, null, '2026-11-18 17:10:00+07'),
  ('LSX-2611-051', 'iron', null, '2026-11-19', 303, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-051', 'pack', null, '2026-11-20', 303, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-052', 'cut', null, '2026-11-21', 138, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-052', 'accessory', null, '2026-11-21', 138, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-052', 'sew', '0916985427', '2026-11-23', 28, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-052', 'sew', '0916985427', '2026-11-24', 26, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-052', 'sew', '0916985427', '2026-11-25', 24, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-052', 'sew', '0916985427', '2026-11-26', 29, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-052', 'sew', '0916985427', '2026-11-27', 31, 2, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-052', 'iron', null, '2026-11-24', 28, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-052', 'iron', null, '2026-11-25', 26, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-052', 'iron', null, '2026-11-26', 24, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-052', 'iron', null, '2026-11-27', 29, 1, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-052', 'iron', null, '2026-11-28', 31, 1, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-052', 'pack', null, '2026-11-30', 138, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-053', 'cut', null, '2026-11-20', 253, 2, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-053', 'accessory', null, '2026-11-20', 253, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0320992660', '2026-11-21', 21, 1, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0324034745', '2026-11-21', 21, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0356402984', '2026-11-21', 21, 2, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0385300254', '2026-11-21', 21, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0707562159', '2026-11-21', 21, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0785181924', '2026-11-21', 21, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0818461787', '2026-11-21', 21, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0853557158', '2026-11-21', 21, 1, 'Làm thêm giờ cuối ngày', '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0855731584', '2026-11-21', 21, 1, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0905132337', '2026-11-21', 21, 1, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0941225962', '2026-11-21', 22, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'sew', '0947711429', '2026-11-21', 21, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-053', 'iron', null, '2026-11-23', 253, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-053', 'pack', null, '2026-11-24', 253, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-054', 'cut', null, '2026-11-19', 257, 2, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-054', 'accessory', null, '2026-11-19', 257, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0329906585', '2026-11-20', 17, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0376244306', '2026-11-20', 20, 2, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0392207124', '2026-11-20', 10, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0395225634', '2026-11-20', 19, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0707562159', '2026-11-20', 17, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0785181924', '2026-11-20', 18, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0818461787', '2026-11-20', 17, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0833085208', '2026-11-20', 18, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0853557158', '2026-11-20', 12, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0859087360', '2026-11-20', 18, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0889389909', '2026-11-20', 18, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0905132337', '2026-11-20', 19, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0941225962', '2026-11-20', 17, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0974473975', '2026-11-20', 20, 1, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'sew', '0984198188', '2026-11-20', 17, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-054', 'iron', null, '2026-11-21', 257, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-054', 'pack', null, '2026-11-23', 257, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-055', 'cut', null, '2026-11-19', 416, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-055', 'accessory', null, '2026-11-19', 416, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0324034745', '2026-11-20', 37, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0356402984', '2026-11-20', 38, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0376244306', '2026-11-20', 1, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0378592716', '2026-11-20', 33, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0385300254', '2026-11-20', 40, 2, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0392207124', '2026-11-20', 2, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0395225634', '2026-11-20', 1, 0, 'Chỉnh form theo khách', '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0771336451', '2026-11-20', 39, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0785181924', '2026-11-20', 2, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0818461787', '2026-11-20', 2, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0853557158', '2026-11-20', 2, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0855731584', '2026-11-20', 45, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0859087360', '2026-11-20', 2, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0885404174', '2026-11-20', 40, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0889389909', '2026-11-20', 2, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0905132337', '2026-11-20', 2, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0932597534', '2026-11-20', 1, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0941225962', '2026-11-20', 2, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0947711429', '2026-11-20', 42, 1, 'Chỉnh form theo khách', '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0972266151', '2026-11-20', 46, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0974473975', '2026-11-20', 2, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'sew', '0978165008', '2026-11-20', 35, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-055', 'iron', null, '2026-11-21', 416, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-055', 'pack', null, '2026-11-23', 416, 1, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-056', 'cut', null, '2026-11-21', 91, 0, null, '2026-11-21 17:10:00+07')
) v(c, z, p, d, q, f, n, t) join production_orders o on o.code = v.c join zones z on z.code = v.z left join employees e on e.phone = v.p;
insert into production_logs (order_id, zone_id, employee_id, log_date, quantity, defect_quantity, note, created_at) select o.id, z.id, e.id, v.d::date, v.q, v.f, v.n, v.t::timestamptz from (values
  ('LSX-2611-056', 'accessory', null, '2026-11-21', 91, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-056', 'sew', '0791269060', '2026-11-23', 26, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-056', 'sew', '0791269060', '2026-11-24', 25, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-056', 'sew', '0791269060', '2026-11-25', 27, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-056', 'sew', '0791269060', '2026-11-26', 13, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-056', 'iron', null, '2026-11-24', 26, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-056', 'iron', null, '2026-11-25', 25, 1, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-056', 'iron', null, '2026-11-26', 27, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-056', 'iron', null, '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-056', 'pack', null, '2026-11-28', 91, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-057', 'cut', null, '2026-11-19', 266, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-057', 'accessory', null, '2026-11-19', 266, 0, null, '2026-11-19 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0320992660', '2026-11-20', 22, 1, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0329906585', '2026-11-20', 22, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0392207124', '2026-11-20', 22, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0707562159', '2026-11-20', 22, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0785181924', '2026-11-20', 22, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0818461787', '2026-11-20', 23, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0853557158', '2026-11-20', 23, 2, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0859087360', '2026-11-20', 22, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0889389909', '2026-11-20', 22, 1, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0941225962', '2026-11-20', 22, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0974473975', '2026-11-20', 22, 1, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'sew', '0984198188', '2026-11-20', 22, 2, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-057', 'iron', null, '2026-11-21', 266, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-057', 'pack', null, '2026-11-23', 266, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-058', 'cut', null, '2026-11-20', 397, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-058', 'accessory', null, '2026-11-20', 397, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0320992660', '2026-11-21', 22, 2, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0324034745', '2026-11-21', 17, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0329906585', '2026-11-21', 39, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0376244306', '2026-11-21', 31, 1, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0378592716', '2026-11-21', 30, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0392207124', '2026-11-21', 28, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0771336451', '2026-11-21', 35, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0785181924', '2026-11-21', 21, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0818461787', '2026-11-21', 19, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0853557158', '2026-11-21', 21, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0855731584', '2026-11-21', 21, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0889389909', '2026-11-21', 38, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0941225962', '2026-11-21', 21, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0947711429', '2026-11-21', 23, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'sew', '0972266151', '2026-11-21', 31, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-058', 'iron', null, '2026-11-23', 397, 1, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-058', 'pack', null, '2026-11-24', 397, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-059', 'cut', null, '2026-11-20', 461, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-059', 'accessory', null, '2026-11-20', 461, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0356402984', '2026-11-21', 19, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0371181271', '2026-11-21', 40, 1, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0378592716', '2026-11-21', 8, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0385300254', '2026-11-21', 19, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0392207124', '2026-11-21', 12, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0707562159', '2026-11-21', 22, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0771336451', '2026-11-21', 7, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0833085208', '2026-11-21', 38, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0859087360', '2026-11-21', 47, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0889389909', '2026-11-21', 6, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0905132337', '2026-11-21', 26, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0984198188', '2026-11-21', 41, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0356402984', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0371181271', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0378592716', '2026-11-23', 20, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-23 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0385300254', '2026-11-23', 20, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0392207124', '2026-11-23', 20, 1, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0707562159', '2026-11-23', 20, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0833085208', '2026-11-23', 20, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0859087360', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-059', 'sew', '0984198188', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-059', 'iron', null, '2026-11-23', 285, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-059', 'iron', null, '2026-11-24', 176, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-059', 'pack', null, '2026-11-25', 461, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-060', 'cut', null, '2026-11-20', 107, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-060', 'accessory', null, '2026-11-20', 107, 0, null, '2026-11-20 17:10:00+07'),
  ('LSX-2611-060', 'sew', '0986571162', '2026-11-21', 28, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-060', 'sew', '0986571162', '2026-11-23', 28, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-060', 'sew', '0986571162', '2026-11-24', 25, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-060', 'sew', '0986571162', '2026-11-25', 26, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-060', 'iron', null, '2026-11-23', 28, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-060', 'iron', null, '2026-11-24', 28, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-060', 'iron', null, '2026-11-25', 25, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-060', 'iron', null, '2026-11-26', 26, 1, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-060', 'pack', null, '2026-11-27', 107, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-061', 'cut', null, '2026-11-21', 279, 1, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-061', 'accessory', null, '2026-11-21', 279, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0320992660', '2026-11-23', 18, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0324034745', '2026-11-23', 18, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0371181271', '2026-11-23', 18, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0376244306', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0378592716', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0385300254', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0395225634', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0785181924', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0853557158', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0855731584', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0859087360', '2026-11-23', 18, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0941225962', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0972266151', '2026-11-23', 19, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0974473975', '2026-11-23', 18, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'sew', '0978165008', '2026-11-23', 18, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-061', 'iron', null, '2026-11-24', 279, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-061', 'pack', null, '2026-11-25', 279, 1, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-062', 'cut', null, '2026-11-21', 462, 1, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-062', 'accessory', null, '2026-11-21', 462, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0320992660', '2026-11-23', 14, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0324034745', '2026-11-23', 26, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0329906585', '2026-11-23', 45, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0356402984', '2026-11-23', 27, 2, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0371181271', '2026-11-23', 10, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0376244306', '2026-11-23', 21, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0378592716', '2026-11-23', 7, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0392207124', '2026-11-23', 22, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0395225634', '2026-11-23', 22, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0707562159', '2026-11-23', 15, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0785181924', '2026-11-23', 11, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0833085208', '2026-11-23', 25, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0853557158', '2026-11-23', 22, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0855731584', '2026-11-23', 23, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0885404174', '2026-11-23', 38, 0, 'Làm thêm giờ cuối ngày', '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0932597534', '2026-11-23', 11, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0941225962', '2026-11-23', 12, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0947711429', '2026-11-23', 38, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0972266151', '2026-11-23', 12, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0974473975', '2026-11-23', 12, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0978165008', '2026-11-23', 25, 2, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'sew', '0984198188', '2026-11-23', 24, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-062', 'iron', null, '2026-11-24', 462, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-062', 'pack', null, '2026-11-25', 462, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'cut', null, '2026-11-23', 525, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-063', 'accessory', null, '2026-11-23', 525, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0356402984', '2026-11-24', 26, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0378592716', '2026-11-24', 27, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0395225634', '2026-11-24', 28, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0707562159', '2026-11-24', 31, 2, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0818461787', '2026-11-24', 45, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0859087360', '2026-11-24', 33, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0885404174', '2026-11-24', 38, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0889389909', '2026-11-24', 45, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0905132337', '2026-11-24', 27, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0932597534', '2026-11-24', 24, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0941225962', '2026-11-24', 47, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0974473975', '2026-11-24', 38, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0978165008', '2026-11-24', 30, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0984198188', '2026-11-24', 47, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0356402984', '2026-11-25', 4, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0378592716', '2026-11-25', 3, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0395225634', '2026-11-25', 4, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0707562159', '2026-11-25', 3, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0859087360', '2026-11-25', 3, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0885404174', '2026-11-25', 3, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0889389909', '2026-11-25', 3, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0905132337', '2026-11-25', 3, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0932597534', '2026-11-25', 4, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0941225962', '2026-11-25', 3, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0978165008', '2026-11-25', 3, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'sew', '0984198188', '2026-11-25', 3, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'iron', null, '2026-11-25', 486, 1, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-063', 'iron', null, '2026-11-26', 39, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-063', 'pack', null, '2026-11-27', 525, 1, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-064', 'cut', null, '2026-11-21', 157, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-064', 'accessory', null, '2026-11-21', 157, 0, null, '2026-11-21 17:10:00+07'),
  ('LSX-2611-064', 'sew', '0914772607', '2026-11-23', 27, 1, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-064', 'sew', '0914772607', '2026-11-24', 28, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-064', 'sew', '0914772607', '2026-11-25', 31, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-064', 'sew', '0914772607', '2026-11-26', 28, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-064', 'sew', '0914772607', '2026-11-27', 25, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-064', 'sew', '0914772607', '2026-11-28', 18, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-064', 'iron', null, '2026-11-24', 27, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-064', 'iron', null, '2026-11-25', 28, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-064', 'iron', null, '2026-11-26', 31, 1, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-064', 'iron', null, '2026-11-27', 28, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-064', 'iron', null, '2026-11-28', 25, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-064', 'iron', null, '2026-11-30', 18, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-064', 'pack', null, '2026-12-01', 157, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-065', 'cut', null, '2026-11-24', 631, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-065', 'accessory', null, '2026-11-24', 631, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0320992660', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0324034745', '2026-11-25', 46, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0329906585', '2026-11-25', 42, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0356402984', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0376244306', '2026-11-25', 38, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0378592716', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0385300254', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0392207124', '2026-11-25', 45, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0395225634', '2026-11-25', 38, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0771336451', '2026-11-25', 46, 2, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0785181924', '2026-11-25', 19, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0855731584', '2026-11-25', 43, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0859087360', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0885404174', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0889389909', '2026-11-25', 37, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0905132337', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0932597534', '2026-11-25', 19, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0941225962', '2026-11-25', 35, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0947711429', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0972266151', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0978165008', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'sew', '0984198188', '2026-11-25', 43, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-065', 'iron', null, '2026-11-26', 631, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-065', 'pack', null, '2026-11-27', 631, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-066', 'cut', null, '2026-11-24', 285, 2, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-066', 'accessory', null, '2026-11-24', 285, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0356402984', '2026-11-25', 22, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0371181271', '2026-11-25', 23, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0378592716', '2026-11-25', 18, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0385300254', '2026-11-25', 22, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0707562159', '2026-11-25', 23, 1, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0785181924', '2026-11-25', 19, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0833085208', '2026-11-25', 24, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0853557158', '2026-11-25', 25, 2, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0859087360', '2026-11-25', 22, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0905132337', '2026-11-25', 20, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0932597534', '2026-11-25', 22, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0972266151', '2026-11-25', 23, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'sew', '0978165008', '2026-11-25', 22, 1, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-066', 'iron', null, '2026-11-26', 285, 1, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-066', 'pack', null, '2026-11-27', 285, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-067', 'cut', null, '2026-11-25', 99, 2, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-067', 'accessory', null, '2026-11-25', 99, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-067', 'sew', '0986571162', '2026-11-26', 25, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-067', 'sew', '0986571162', '2026-11-27', 32, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-067', 'sew', '0986571162', '2026-11-28', 32, 2, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-067', 'sew', '0986571162', '2026-11-30', 10, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-067', 'iron', null, '2026-11-27', 25, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-067', 'iron', null, '2026-11-28', 32, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-067', 'iron', null, '2026-11-30', 32, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-067', 'iron', null, '2026-12-01', 10, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-067', 'pack', null, '2026-12-02', 99, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-068', 'cut', null, '2026-11-26', 102, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-068', 'accessory', null, '2026-11-26', 102, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-068', 'sew', '0791269060', '2026-11-27', 25, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-068', 'sew', '0791269060', '2026-11-28', 28, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-068', 'sew', '0791269060', '2026-11-30', 24, 2, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-068', 'sew', '0791269060', '2026-12-02', 25, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-068', 'iron', null, '2026-11-28', 25, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-068', 'iron', null, '2026-11-30', 28, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-068', 'iron', null, '2026-12-01', 24, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-068', 'iron', null, '2026-12-03', 25, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-068', 'pack', null, '2026-12-04', 102, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-069', 'cut', null, '2026-11-25', 383, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-069', 'accessory', null, '2026-11-25', 383, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-069', 'sew', '0329906585', '2026-11-26', 38, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-069', 'sew', '0376244306', '2026-11-26', 39, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-069', 'sew', '0378592716', '2026-11-26', 38, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-069', 'sew', '0395225634', '2026-11-26', 39, 2, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-069', 'sew', '0771336451', '2026-11-26', 38, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-069', 'sew', '0859087360', '2026-11-26', 38, 2, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-069', 'sew', '0885404174', '2026-11-26', 38, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-069', 'sew', '0889389909', '2026-11-26', 39, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-069', 'sew', '0905132337', '2026-11-26', 38, 2, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-069', 'sew', '0947711429', '2026-11-26', 38, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-069', 'iron', null, '2026-11-27', 383, 1, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-069', 'pack', null, '2026-11-28', 383, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-070', 'cut', null, '2026-11-23', 587, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-070', 'accessory', null, '2026-11-23', 587, 0, null, '2026-11-23 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0324034745', '2026-11-24', 47, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0329906585', '2026-11-24', 42, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0356402984', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0371181271', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0376244306', '2026-11-24', 46, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0378592716', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0385300254', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0392207124', '2026-11-24', 39, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0395225634', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0707562159', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0771336451', '2026-11-24', 43, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0785181924', '2026-11-24', 46, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0833085208', '2026-11-24', 39, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0853557158', '2026-11-24', 43, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0855731584', '2026-11-24', 47, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0859087360', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0905132337', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0932597534', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0947711429', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0972266151', '2026-11-24', 41, 1, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'sew', '0978165008', '2026-11-24', 14, 0, null, '2026-11-24 17:10:00+07'),
  ('LSX-2611-070', 'iron', null, '2026-11-25', 587, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-070', 'pack', null, '2026-11-26', 587, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-071', 'cut', null, '2026-11-27', 119, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-071', 'accessory', null, '2026-11-27', 119, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-071', 'sew', '0916985427', '2026-11-28', 27, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-071', 'sew', '0916985427', '2026-11-30', 29, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-071', 'sew', '0916985427', '2026-12-01', 25, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-071', 'sew', '0916985427', '2026-12-02', 29, 2, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-071', 'sew', '0916985427', '2026-12-03', 9, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-071', 'iron', null, '2026-11-30', 27, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-071', 'iron', null, '2026-12-01', 29, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-071', 'iron', null, '2026-12-02', 25, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-071', 'iron', null, '2026-12-03', 29, 1, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-071', 'iron', null, '2026-12-04', 9, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-071', 'pack', null, '2026-12-05', 119, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2611-072', 'cut', null, '2026-11-26', 190, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-072', 'accessory', null, '2026-11-26', 190, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0320992660', '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0324034745', '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0329906585', '2026-11-27', 12, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0356402984', '2026-11-27', 12, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0371181271', '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0376244306', '2026-11-27', 12, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0378592716', '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0385300254', '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0785181924', '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0818461787', '2026-11-27', 12, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0853557158', '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0859087360', '2026-11-27', 12, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0885404174', '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0905132337', '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'sew', '0972266151', '2026-11-27', 13, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-072', 'iron', null, '2026-11-28', 190, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-072', 'pack', null, '2026-11-30', 190, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-073', 'cut', null, '2026-11-26', 311, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-073', 'accessory', null, '2026-11-26', 311, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0320992660', '2026-11-27', 26, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0324034745', '2026-11-27', 15, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0329906585', '2026-11-27', 25, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0371181271', '2026-11-27', 24, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0376244306', '2026-11-27', 26, 1, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0385300254', '2026-11-27', 26, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0785181924', '2026-11-27', 24, 2, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0818461787', '2026-11-27', 14, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0853557158', '2026-11-27', 14, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0859087360', '2026-11-27', 33, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0885404174', '2026-11-27', 14, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0905132337', '2026-11-27', 29, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0972266151', '2026-11-27', 21, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0320992660', '2026-11-28', 1, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0324034745', '2026-11-28', 2, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0329906585', '2026-11-28', 2, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0371181271', '2026-11-28', 2, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0385300254', '2026-11-28', 2, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0785181924', '2026-11-28', 2, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0818461787', '2026-11-28', 1, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0853557158', '2026-11-28', 2, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0859087360', '2026-11-28', 1, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0885404174', '2026-11-28', 1, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0905132337', '2026-11-28', 2, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'sew', '0972266151', '2026-11-28', 2, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'iron', null, '2026-11-28', 291, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-073', 'iron', null, '2026-11-30', 20, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-073', 'pack', null, '2026-12-01', 311, 1, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-074', 'cut', null, '2026-11-27', 340, 2, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-074', 'accessory', null, '2026-11-27', 340, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0320992660', '2026-11-28', 28, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0324034745', '2026-11-28', 28, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0371181271', '2026-11-28', 29, 2, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0378592716', '2026-11-28', 28, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0785181924', '2026-11-28', 28, 1, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0833085208', '2026-11-28', 29, 2, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0853557158', '2026-11-28', 28, 1, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0855731584', '2026-11-28', 28, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0859087360', '2026-11-28', 29, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0889389909', '2026-11-28', 29, 2, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0947711429', '2026-11-28', 28, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'sew', '0978165008', '2026-11-28', 28, 1, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-074', 'iron', null, '2026-11-30', 340, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-074', 'pack', null, '2026-12-01', 340, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-075', 'cut', null, '2026-11-25', 351, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-075', 'accessory', null, '2026-11-25', 351, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0324034745', '2026-11-26', 38, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0392207124', '2026-11-26', 35, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0818461787', '2026-11-26', 46, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0833085208', '2026-11-26', 43, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0853557158', '2026-11-26', 6, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0855731584', '2026-11-26', 35, 1, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0885404174', '2026-11-26', 8, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0889389909', '2026-11-26', 7, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0972266151', '2026-11-26', 35, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0984198188', '2026-11-26', 10, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0324034745', '2026-11-27', 10, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0392207124', '2026-11-27', 10, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0818461787', '2026-11-27', 10, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0853557158', '2026-11-27', 9, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0855731584', '2026-11-27', 10, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0885404174', '2026-11-27', 10, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0889389909', '2026-11-27', 9, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0972266151', '2026-11-27', 10, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-075', 'sew', '0984198188', '2026-11-27', 10, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-075', 'iron', null, '2026-11-27', 263, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-075', 'iron', null, '2026-11-28', 88, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-075', 'pack', null, '2026-11-30', 351, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-076', 'cut', null, '2026-11-25', 408, 1, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-076', 'accessory', null, '2026-11-25', 408, 0, null, '2026-11-25 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0320992660', '2026-11-26', 44, 1, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0329906585', '2026-11-26', 6, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0356402984', '2026-11-26', 41, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0371181271', '2026-11-26', 41, 2, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0385300254', '2026-11-26', 39, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0707562159', '2026-11-26', 41, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0771336451', '2026-11-26', 6, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0785181924', '2026-11-26', 39, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0853557158', '2026-11-26', 40, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0932597534', '2026-11-26', 37, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0978165008', '2026-11-26', 37, 1, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'sew', '0984198188', '2026-11-26', 37, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-076', 'iron', null, '2026-11-27', 408, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-076', 'pack', null, '2026-11-28', 408, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-077', 'cut', null, '2026-11-28', 417, 2, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-077', 'accessory', null, '2026-11-28', 417, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0329906585', '2026-11-30', 35, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0371181271', '2026-11-30', 34, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0376244306', '2026-11-30', 35, 0, null, '2026-11-30 17:10:00+07')
) v(c, z, p, d, q, f, n, t) join production_orders o on o.code = v.c join zones z on z.code = v.z left join employees e on e.phone = v.p;
insert into production_logs (order_id, zone_id, employee_id, log_date, quantity, defect_quantity, note, created_at) select o.id, z.id, e.id, v.d::date, v.q, v.f, v.n, v.t::timestamptz from (values
  ('LSX-2611-077', 'sew', '0378592716', '2026-11-30', 35, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0385300254', '2026-11-30', 35, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0707562159', '2026-11-30', 35, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0818461787', '2026-11-30', 35, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0853557158', '2026-11-30', 35, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0855731584', '2026-11-30', 35, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0859087360', '2026-11-30', 35, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0885404174', '2026-11-30', 34, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'sew', '0978165008', '2026-11-30', 34, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-077', 'iron', null, '2026-12-01', 417, 1, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-077', 'pack', null, '2026-12-02', 417, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-078', 'cut', null, '2026-11-27', 518, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-078', 'accessory', null, '2026-11-27', 518, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0320992660', '2026-11-28', 11, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0324034745', '2026-11-28', 9, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0329906585', '2026-11-28', 45, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0356402984', '2026-11-28', 12, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0371181271', '2026-11-28', 7, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0378592716', '2026-11-28', 16, 0, 'Làm thêm giờ cuối ngày', '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0385300254', '2026-11-28', 40, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0392207124', '2026-11-28', 12, 0, 'Chỉnh form theo khách', '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0395225634', '2026-11-28', 12, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0707562159', '2026-11-28', 38, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0771336451', '2026-11-28', 39, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0785181924', '2026-11-28', 8, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0818461787', '2026-11-28', 12, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0833085208', '2026-11-28', 15, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0853557158', '2026-11-28', 10, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0855731584', '2026-11-28', 12, 0, 'Đổi cúc theo yêu cầu khách', '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0859087360', '2026-11-28', 8, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0885404174', '2026-11-28', 37, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0889389909', '2026-11-28', 10, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0905132337', '2026-11-28', 41, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0932597534', '2026-11-28', 46, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0941225962', '2026-11-28', 38, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0947711429', '2026-11-28', 12, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0972266151', '2026-11-28', 11, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'sew', '0978165008', '2026-11-28', 17, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-078', 'iron', null, '2026-11-30', 518, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-078', 'pack', null, '2026-12-01', 518, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-079', 'cut', null, '2026-11-26', 419, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-079', 'accessory', null, '2026-11-26', 419, 0, null, '2026-11-26 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0320992660', '2026-11-27', 3, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0324034745', '2026-11-27', 2, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0329906585', '2026-11-27', 2, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0356402984', '2026-11-27', 3, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0371181271', '2026-11-27', 2, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0376244306', '2026-11-27', 3, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0378592716', '2026-11-27', 2, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0385300254', '2026-11-27', 2, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0392207124', '2026-11-27', 32, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0395225634', '2026-11-27', 43, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0707562159', '2026-11-27', 42, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0771336451', '2026-11-27', 47, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0818461787', '2026-11-27', 2, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0853557158', '2026-11-27', 3, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0855731584', '2026-11-27', 28, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0859087360', '2026-11-27', 2, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0885404174', '2026-11-27', 3, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0889389909', '2026-11-27', 30, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0905132337', '2026-11-27', 3, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0932597534', '2026-11-27', 43, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0941225962', '2026-11-27', 42, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0947711429', '2026-11-27', 3, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0972266151', '2026-11-27', 3, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0978165008', '2026-11-27', 44, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'sew', '0984198188', '2026-11-27', 30, 0, null, '2026-11-27 17:10:00+07'),
  ('LSX-2611-079', 'iron', null, '2026-11-28', 419, 1, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-079', 'pack', null, '2026-11-30', 419, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'cut', null, '2026-11-28', 419, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-080', 'accessory', null, '2026-11-28', 419, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0324034745', '2026-11-30', 34, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0329906585', '2026-11-30', 7, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0378592716', '2026-11-30', 9, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0385300254', '2026-11-30', 10, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0392207124', '2026-11-30', 33, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0785181924', '2026-11-30', 42, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0833085208', '2026-11-30', 42, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0855731584', '2026-11-30', 11, 0, 'Vải lỗi đường chỉ, làm lại', '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0889389909', '2026-11-30', 35, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0905132337', '2026-11-30', 34, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0932597534', '2026-11-30', 38, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0941225962', '2026-11-30', 38, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0947711429', '2026-11-30', 40, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0978165008', '2026-11-30', 8, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'sew', '0984198188', '2026-11-30', 38, 1, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-080', 'iron', null, '2026-12-01', 419, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-080', 'pack', null, '2026-12-02', 419, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-081', 'cut', null, '2026-11-28', 106, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-081', 'accessory', null, '2026-11-28', 106, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-081', 'sew', '0914772607', '2026-11-30', 29, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-081', 'sew', '0914772607', '2026-12-01', 27, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-081', 'sew', '0914772607', '2026-12-02', 28, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-081', 'sew', '0914772607', '2026-12-04', 22, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-081', 'iron', null, '2026-12-01', 29, 1, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-081', 'iron', null, '2026-12-02', 27, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-081', 'iron', null, '2026-12-03', 28, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-081', 'iron', null, '2026-12-05', 22, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2611-081', 'pack', null, '2026-12-07', 106, 1, null, '2026-12-07 17:10:00+07'),
  ('LSX-2611-082', 'cut', null, '2026-11-28', 213, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-082', 'accessory', null, '2026-11-28', 213, 0, null, '2026-11-28 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0320992660', '2026-11-30', 40, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0324034745', '2026-11-30', 7, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0356402984', '2026-11-30', 24, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0392207124', '2026-11-30', 13, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0771336451', '2026-11-30', 43, 0, 'Làm thêm giờ cuối ngày', '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0853557158', '2026-11-30', 12, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0859087360', '2026-11-30', 6, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0905132337', '2026-11-30', 12, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0932597534', '2026-11-30', 6, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0972266151', '2026-11-30', 20, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0984198188', '2026-11-30', 8, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0320992660', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0324034745', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0356402984', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0392207124', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0771336451', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0853557158', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0859087360', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0905132337', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0932597534', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0972266151', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'sew', '0984198188', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'iron', null, '2026-12-01', 191, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-082', 'iron', null, '2026-12-02', 22, 1, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-082', 'pack', null, '2026-12-03', 213, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-083', 'cut', null, '2026-11-30', 291, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-083', 'accessory', null, '2026-11-30', 291, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-083', 'sew', '0376244306', '2026-12-01', 9, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-083', 'sew', '0385300254', '2026-12-01', 36, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-083', 'sew', '0818461787', '2026-12-01', 37, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-083', 'sew', '0859087360', '2026-12-01', 7, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-083', 'sew', '0885404174', '2026-12-01', 36, 2, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-083', 'sew', '0889389909', '2026-12-01', 41, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-083', 'sew', '0905132337', '2026-12-01', 37, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-083', 'sew', '0932597534', '2026-12-01', 40, 1, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-083', 'sew', '0941225962', '2026-12-01', 35, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-083', 'sew', '0972266151', '2026-12-01', 13, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-083', 'iron', null, '2026-12-02', 291, 1, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-083', 'pack', null, '2026-12-03', 291, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-084', 'cut', null, '2026-12-01', 346, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-084', 'accessory', null, '2026-12-01', 346, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0320992660', '2026-12-02', 47, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0329906585', '2026-12-02', 46, 2, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0371181271', '2026-12-02', 1, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0392207124', '2026-12-02', 23, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0707562159', '2026-12-02', 1, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0771336451', '2026-12-02', 14, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0818461787', '2026-12-02', 1, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0853557158', '2026-12-02', 23, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0855731584', '2026-12-02', 15, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0905132337', '2026-12-02', 24, 2, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0932597534', '2026-12-02', 37, 2, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0941225962', '2026-12-02', 46, 1, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0947711429', '2026-12-02', 43, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0972266151', '2026-12-02', 24, 1, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'sew', '0978165008', '2026-12-02', 1, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-084', 'iron', null, '2026-12-03', 346, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-084', 'pack', null, '2026-12-04', 346, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-085', 'cut', null, '2026-12-01', 486, 1, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-085', 'accessory', null, '2026-12-01', 486, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0324034745', '2026-12-02', 21, 2, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0356402984', '2026-12-02', 16, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0371181271', '2026-12-02', 19, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0376244306', '2026-12-02', 41, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0378592716', '2026-12-02', 41, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0385300254', '2026-12-02', 20, 2, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0395225634', '2026-12-02', 14, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0707562159', '2026-12-02', 32, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0785181924', '2026-12-02', 40, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0818461787', '2026-12-02', 14, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0859087360', '2026-12-02', 17, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0885404174', '2026-12-02', 33, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0889389909', '2026-12-02', 33, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0978165008', '2026-12-02', 46, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0984198188', '2026-12-02', 45, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0324034745', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0371181271', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0376244306', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0378592716', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0385300254', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0395225634', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0707562159', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0785181924', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0818461787', '2026-12-03', 3, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0859087360', '2026-12-03', 3, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0885404174', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0889389909', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0978165008', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'sew', '0984198188', '2026-12-03', 4, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'iron', null, '2026-12-03', 432, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-085', 'iron', null, '2026-12-04', 54, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-085', 'pack', null, '2026-12-05', 486, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2611-086', 'cut', null, '2026-11-30', 290, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-086', 'accessory', null, '2026-11-30', 290, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0320992660', '2026-12-01', 7, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0324034745', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0329906585', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0356402984', '2026-12-01', 41, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0376244306', '2026-12-01', 1, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0378592716', '2026-12-01', 13, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0385300254', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0392207124', '2026-12-01', 12, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0395225634', '2026-12-01', 12, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0707562159', '2026-12-01', 9, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0771336451', '2026-12-01', 1, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0785181924', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0818461787', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0833085208', '2026-12-01', 6, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0853557158', '2026-12-01', 42, 1, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0855731584', '2026-12-01', 38, 1, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0859087360', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0885404174', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0889389909', '2026-12-01', 1, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0905132337', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0932597534', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0941225962', '2026-12-01', 2, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0972266151', '2026-12-01', 1, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0978165008', '2026-12-01', 47, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'sew', '0984198188', '2026-12-01', 39, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-086', 'iron', null, '2026-12-02', 290, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-086', 'pack', null, '2026-12-03', 290, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-087', 'cut', null, '2026-11-30', 374, 2, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-087', 'accessory', null, '2026-11-30', 374, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0320992660', '2026-12-01', 31, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0324034745', '2026-12-01', 31, 1, 'Làm thêm giờ cuối ngày', '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0329906585', '2026-12-01', 32, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0376244306', '2026-12-01', 31, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0378592716', '2026-12-01', 31, 1, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0392207124', '2026-12-01', 31, 2, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0395225634', '2026-12-01', 31, 0, 'Chỉnh form theo khách', '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0707562159', '2026-12-01', 31, 2, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0785181924', '2026-12-01', 31, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0833085208', '2026-12-01', 32, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0859087360', '2026-12-01', 31, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'sew', '0972266151', '2026-12-01', 31, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-087', 'iron', null, '2026-12-02', 374, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-087', 'pack', null, '2026-12-03', 374, 1, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-088', 'cut', null, '2026-11-30', 92, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-088', 'accessory', null, '2026-11-30', 92, 0, null, '2026-11-30 17:10:00+07'),
  ('LSX-2611-088', 'sew', '0986571162', '2026-12-01', 29, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-088', 'sew', '0986571162', '2026-12-02', 25, 1, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-088', 'sew', '0986571162', '2026-12-03', 30, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-088', 'sew', '0986571162', '2026-12-04', 8, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-088', 'iron', null, '2026-12-02', 29, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-088', 'iron', null, '2026-12-03', 25, 1, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-088', 'iron', null, '2026-12-04', 30, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-088', 'iron', null, '2026-12-05', 8, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2611-088', 'pack', null, '2026-12-07', 92, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2611-089', 'cut', null, '2026-12-03', 125, 2, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-089', 'accessory', null, '2026-12-03', 125, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-089', 'sew', '0916985427', '2026-12-04', 25, 2, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-089', 'sew', '0916985427', '2026-12-05', 29, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2611-089', 'sew', '0916985427', '2026-12-08', 25, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2611-089', 'sew', '0916985427', '2026-12-09', 28, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2611-089', 'sew', '0916985427', '2026-12-10', 18, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2611-089', 'iron', null, '2026-12-05', 25, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2611-089', 'iron', null, '2026-12-07', 29, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2611-089', 'iron', null, '2026-12-09', 25, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2611-089', 'iron', null, '2026-12-10', 28, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2611-089', 'iron', null, '2026-12-11', 18, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2611-090', 'cut', null, '2026-12-01', 331, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-090', 'accessory', null, '2026-12-01', 331, 0, null, '2026-12-01 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0324034745', '2026-12-02', 23, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0356402984', '2026-12-02', 24, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0371181271', '2026-12-02', 23, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0385300254', '2026-12-02', 24, 2, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0392207124', '2026-12-02', 24, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0395225634', '2026-12-02', 24, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0771336451', '2026-12-02', 24, 1, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0818461787', '2026-12-02', 24, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0833085208', '2026-12-02', 24, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0853557158', '2026-12-02', 24, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0855731584', '2026-12-02', 23, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0859087360', '2026-12-02', 24, 2, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0905132337', '2026-12-02', 23, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'sew', '0972266151', '2026-12-02', 23, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-090', 'iron', null, '2026-12-03', 331, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-090', 'pack', null, '2026-12-04', 331, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-091', 'cut', null, '2026-12-02', 360, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-091', 'accessory', null, '2026-12-02', 360, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0371181271', '2026-12-03', 5, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0376244306', '2026-12-03', 6, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0378592716', '2026-12-03', 5, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0385300254', '2026-12-03', 26, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0392207124', '2026-12-03', 41, 2, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0395225634', '2026-12-03', 21, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0771336451', '2026-12-03', 43, 1, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0785181924', '2026-12-03', 26, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0833085208', '2026-12-03', 5, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0855731584', '2026-12-03', 16, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0859087360', '2026-12-03', 5, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0885404174', '2026-12-03', 33, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0905132337', '2026-12-03', 30, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0932597534', '2026-12-03', 6, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0941225962', '2026-12-03', 16, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0972266151', '2026-12-03', 38, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'sew', '0984198188', '2026-12-03', 38, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-091', 'iron', null, '2026-12-04', 360, 1, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-091', 'pack', null, '2026-12-05', 360, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2611-092', 'cut', null, '2026-12-03', 390, 1, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-092', 'accessory', null, '2026-12-03', 390, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0329906585', '2026-12-04', 32, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0356402984', '2026-12-04', 32, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0371181271', '2026-12-04', 33, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0392207124', '2026-12-04', 32, 2, 'Đổi cúc theo yêu cầu khách', '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0771336451', '2026-12-04', 33, 1, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0818461787', '2026-12-04', 33, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0853557158', '2026-12-04', 32, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0859087360', '2026-12-04', 33, 1, 'Chỉnh form theo khách', '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0889389909', '2026-12-04', 33, 1, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0905132337', '2026-12-04', 32, 1, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0932597534', '2026-12-04', 32, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'sew', '0984198188', '2026-12-04', 33, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2611-092', 'iron', null, '2026-12-05', 390, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2611-092', 'pack', null, '2026-12-07', 390, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-001', 'cut', null, '2026-12-02', 137, 1, null, '2026-12-02 17:10:00+07'),
  ('LSX-2612-001', 'accessory', null, '2026-12-02', 137, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2612-001', 'sew', '0791269060', '2026-12-03', 24, 1, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-001', 'sew', '0791269060', '2026-12-05', 31, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-001', 'sew', '0791269060', '2026-12-07', 27, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-001', 'sew', '0791269060', '2026-12-08', 24, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-001', 'sew', '0791269060', '2026-12-09', 30, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-001', 'sew', '0791269060', '2026-12-10', 1, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-001', 'iron', null, '2026-12-04', 24, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-001', 'iron', null, '2026-12-07', 31, 1, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-001', 'iron', null, '2026-12-08', 27, 1, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-001', 'iron', null, '2026-12-09', 24, 1, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-001', 'iron', null, '2026-12-10', 30, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-001', 'iron', null, '2026-12-11', 1, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-002', 'cut', null, '2026-12-02', 211, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2612-002', 'accessory', null, '2026-12-02', 211, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0320992660', '2026-12-03', 13, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0324034745', '2026-12-03', 13, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0329906585', '2026-12-03', 10, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0371181271', '2026-12-03', 17, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0385300254', '2026-12-03', 16, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0395225634', '2026-12-03', 22, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0707562159', '2026-12-03', 12, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0785181924', '2026-12-03', 16, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0818461787', '2026-12-03', 14, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0833085208', '2026-12-03', 15, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0853557158', '2026-12-03', 14, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0889389909', '2026-12-03', 6, 0, 'Vải lỗi đường chỉ, làm lại', '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0905132337', '2026-12-03', 15, 0, 'Chỉnh form theo khách', '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0947711429', '2026-12-03', 14, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'sew', '0978165008', '2026-12-03', 14, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-002', 'iron', null, '2026-12-04', 211, 1, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-002', 'pack', null, '2026-12-05', 211, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-003', 'cut', null, '2026-12-03', 409, 1, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-003', 'accessory', null, '2026-12-03', 409, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0320992660', '2026-12-04', 39, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0324034745', '2026-12-04', 44, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0329906585', '2026-12-04', 4, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0356402984', '2026-12-04', 15, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0371181271', '2026-12-04', 8, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0376244306', '2026-12-04', 34, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0378592716', '2026-12-04', 46, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0392207124', '2026-12-04', 9, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0395225634', '2026-12-04', 44, 2, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0707562159', '2026-12-04', 46, 2, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0771336451', '2026-12-04', 3, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0818461787', '2026-12-04', 4, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0833085208', '2026-12-04', 3, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0853557158', '2026-12-04', 11, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0855731584', '2026-12-04', 4, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0859087360', '2026-12-04', 3, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0885404174', '2026-12-04', 34, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0889389909', '2026-12-04', 4, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0905132337', '2026-12-04', 3, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0932597534', '2026-12-04', 4, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0941225962', '2026-12-04', 3, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0947711429', '2026-12-04', 40, 1, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'sew', '0984198188', '2026-12-04', 4, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-003', 'iron', null, '2026-12-05', 409, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-003', 'pack', null, '2026-12-07', 409, 1, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-004', 'cut', null, '2026-12-02', 410, 2, null, '2026-12-02 17:10:00+07'),
  ('LSX-2612-004', 'accessory', null, '2026-12-02', 410, 0, null, '2026-12-02 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0320992660', '2026-12-03', 30, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0324034745', '2026-12-03', 29, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0329906585', '2026-12-03', 30, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0376244306', '2026-12-03', 29, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0378592716', '2026-12-03', 29, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0707562159', '2026-12-03', 29, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0818461787', '2026-12-03', 30, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0853557158', '2026-12-03', 29, 1, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0855731584', '2026-12-03', 29, 1, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0859087360', '2026-12-03', 29, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0889389909', '2026-12-03', 29, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0941225962', '2026-12-03', 30, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0947711429', '2026-12-03', 29, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'sew', '0978165008', '2026-12-03', 29, 0, null, '2026-12-03 17:10:00+07'),
  ('LSX-2612-004', 'iron', null, '2026-12-04', 410, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-004', 'pack', null, '2026-12-05', 410, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'cut', null, '2026-12-04', 420, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-005', 'accessory', null, '2026-12-04', 420, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0356402984', '2026-12-05', 33, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0376244306', '2026-12-05', 33, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0378592716', '2026-12-05', 32, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0392207124', '2026-12-05', 32, 2, null, '2026-12-05 17:10:00+07')
) v(c, z, p, d, q, f, n, t) join production_orders o on o.code = v.c join zones z on z.code = v.z left join employees e on e.phone = v.p;
insert into production_logs (order_id, zone_id, employee_id, log_date, quantity, defect_quantity, note, created_at) select o.id, z.id, e.id, v.d::date, v.q, v.f, v.n, v.t::timestamptz from (values
  ('LSX-2612-005', 'sew', '0707562159', '2026-12-05', 33, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0771336451', '2026-12-05', 32, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0833085208', '2026-12-05', 32, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0853557158', '2026-12-05', 32, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0855731584', '2026-12-05', 32, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0889389909', '2026-12-05', 32, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0905132337', '2026-12-05', 33, 2, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0941225962', '2026-12-05', 32, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'sew', '0972266151', '2026-12-05', 32, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-005', 'iron', null, '2026-12-07', 420, 1, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-005', 'pack', null, '2026-12-08', 420, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-006', 'cut', null, '2026-12-05', 442, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-006', 'accessory', null, '2026-12-05', 442, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0320992660', '2026-12-07', 38, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0324034745', '2026-12-07', 1, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0329906585', '2026-12-07', 1, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0356402984', '2026-12-07', 2, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0371181271', '2026-12-07', 46, 2, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0376244306', '2026-12-07', 2, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0378592716', '2026-12-07', 41, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0385300254', '2026-12-07', 42, 2, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0395225634', '2026-12-07', 45, 1, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0707562159', '2026-12-07', 43, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0771336451', '2026-12-07', 2, 0, 'Đổi cúc theo yêu cầu khách', '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0785181924', '2026-12-07', 1, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0818461787', '2026-12-07', 2, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0833085208', '2026-12-07', 2, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0853557158', '2026-12-07', 45, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0855731584', '2026-12-07', 39, 1, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0859087360', '2026-12-07', 2, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0905132337', '2026-12-07', 41, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0932597534', '2026-12-07', 39, 2, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0941225962', '2026-12-07', 2, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0947711429', '2026-12-07', 2, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0978165008', '2026-12-07', 2, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'sew', '0984198188', '2026-12-07', 2, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-006', 'iron', null, '2026-12-08', 442, 1, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-006', 'pack', null, '2026-12-09', 442, 1, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-007', 'cut', null, '2026-12-04', 62, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-007', 'accessory', null, '2026-12-04', 62, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-007', 'sew', '0914772607', '2026-12-05', 31, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-007', 'sew', '0914772607', '2026-12-07', 26, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-007', 'sew', '0914772607', '2026-12-08', 5, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-007', 'iron', null, '2026-12-07', 31, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-007', 'iron', null, '2026-12-08', 26, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-007', 'iron', null, '2026-12-09', 5, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-007', 'pack', null, '2026-12-10', 62, 1, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-008', 'cut', null, '2026-12-05', 370, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-008', 'accessory', null, '2026-12-05', 370, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0324034745', '2026-12-07', 24, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0329906585', '2026-12-07', 25, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0356402984', '2026-12-07', 24, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0376244306', '2026-12-07', 24, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0771336451', '2026-12-07', 25, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0785181924', '2026-12-07', 25, 1, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0818461787', '2026-12-07', 25, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0833085208', '2026-12-07', 25, 2, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0885404174', '2026-12-07', 24, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0889389909', '2026-12-07', 25, 0, 'Làm thêm giờ cuối ngày', '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0941225962', '2026-12-07', 25, 2, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0947711429', '2026-12-07', 25, 1, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0972266151', '2026-12-07', 25, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0978165008', '2026-12-07', 24, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'sew', '0984198188', '2026-12-07', 25, 1, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-008', 'iron', null, '2026-12-08', 370, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-008', 'pack', null, '2026-12-09', 370, 1, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-009', 'cut', null, '2026-12-04', 109, 1, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-009', 'accessory', null, '2026-12-04', 109, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-009', 'sew', '0986571162', '2026-12-05', 27, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-009', 'sew', '0986571162', '2026-12-07', 29, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-009', 'sew', '0986571162', '2026-12-08', 32, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-009', 'sew', '0986571162', '2026-12-09', 21, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-009', 'iron', null, '2026-12-07', 27, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-009', 'iron', null, '2026-12-08', 29, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-009', 'iron', null, '2026-12-09', 32, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-009', 'iron', null, '2026-12-10', 21, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-009', 'pack', null, '2026-12-11', 109, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-010', 'cut', null, '2026-12-04', 685, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-010', 'accessory', null, '2026-12-04', 685, 0, null, '2026-12-04 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0324034745', '2026-12-05', 36, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0329906585', '2026-12-05', 43, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0356402984', '2026-12-05', 9, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0371181271', '2026-12-05', 46, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0376244306', '2026-12-05', 13, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0385300254', '2026-12-05', 36, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0392207124', '2026-12-05', 8, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0395225634', '2026-12-05', 45, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0707562159', '2026-12-05', 11, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0771336451', '2026-12-05', 8, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0785181924', '2026-12-05', 43, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0818461787', '2026-12-05', 38, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0833085208', '2026-12-05', 13, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0853557158', '2026-12-05', 11, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0855731584', '2026-12-05', 10, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0859087360', '2026-12-05', 45, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0885404174', '2026-12-05', 43, 2, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0889389909', '2026-12-05', 14, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0905132337', '2026-12-05', 11, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0932597534', '2026-12-05', 42, 2, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0941225962', '2026-12-05', 15, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0947711429', '2026-12-05', 47, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0972266151', '2026-12-05', 10, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0978165008', '2026-12-05', 43, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0984198188', '2026-12-05', 43, 1, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0324034745', '2026-12-07', 1, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-010', 'sew', '0771336451', '2026-12-07', 1, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-010', 'iron', null, '2026-12-07', 683, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-010', 'iron', null, '2026-12-08', 2, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-010', 'pack', null, '2026-12-09', 685, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-011', 'cut', null, '2026-12-07', 163, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-011', 'accessory', null, '2026-12-07', 163, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-011', 'sew', '0324034745', '2026-12-08', 17, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-011', 'sew', '0329906585', '2026-12-08', 16, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-011', 'sew', '0371181271', '2026-12-08', 17, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-011', 'sew', '0771336451', '2026-12-08', 16, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-011', 'sew', '0785181924', '2026-12-08', 16, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-011', 'sew', '0833085208', '2026-12-08', 17, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-011', 'sew', '0885404174', '2026-12-08', 16, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-011', 'sew', '0905132337', '2026-12-08', 16, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-011', 'sew', '0932597534', '2026-12-08', 16, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-011', 'sew', '0984198188', '2026-12-08', 16, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-011', 'iron', null, '2026-12-09', 163, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-011', 'pack', null, '2026-12-10', 163, 1, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-012', 'cut', null, '2026-12-05', 303, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-012', 'accessory', null, '2026-12-05', 303, 0, null, '2026-12-05 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0324034745', '2026-12-07', 15, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0329906585', '2026-12-07', 20, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0356402984', '2026-12-07', 13, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0376244306', '2026-12-07', 20, 1, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0771336451', '2026-12-07', 18, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0785181924', '2026-12-07', 14, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0818461787', '2026-12-07', 11, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0833085208', '2026-12-07', 17, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0859087360', '2026-12-07', 43, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0885404174', '2026-12-07', 17, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0889389909', '2026-12-07', 14, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0941225962', '2026-12-07', 12, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0947711429', '2026-12-07', 13, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0972266151', '2026-12-07', 13, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0978165008', '2026-12-07', 19, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0984198188', '2026-12-07', 12, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0785181924', '2026-12-08', 5, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0818461787', '2026-12-08', 5, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0885404174', '2026-12-08', 5, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0941225962', '2026-12-08', 5, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0978165008', '2026-12-08', 6, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-012', 'sew', '0984198188', '2026-12-08', 6, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-012', 'iron', null, '2026-12-08', 271, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-012', 'iron', null, '2026-12-09', 32, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-012', 'pack', null, '2026-12-10', 303, 1, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-013', 'cut', null, '2026-12-08', 129, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-013', 'accessory', null, '2026-12-08', 129, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-013', 'sew', '0914772607', '2026-12-09', 24, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-013', 'sew', '0914772607', '2026-12-10', 31, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-013', 'sew', '0914772607', '2026-12-11', 25, 1, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-013', 'iron', null, '2026-12-10', 24, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-013', 'iron', null, '2026-12-11', 31, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-014', 'cut', null, '2026-12-08', 362, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-014', 'accessory', null, '2026-12-08', 362, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0376244306', '2026-12-09', 40, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0385300254', '2026-12-09', 29, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0395225634', '2026-12-09', 32, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0771336451', '2026-12-09', 27, 1, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0818461787', '2026-12-09', 32, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0853557158', '2026-12-09', 36, 1, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0855731584', '2026-12-09', 29, 2, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0932597534', '2026-12-09', 34, 2, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0941225962', '2026-12-09', 41, 1, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0972266151', '2026-12-09', 34, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0376244306', '2026-12-10', 3, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0385300254', '2026-12-10', 2, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0395225634', '2026-12-10', 3, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0771336451', '2026-12-10', 3, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0818461787', '2026-12-10', 3, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0853557158', '2026-12-10', 2, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0855731584', '2026-12-10', 3, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0932597534', '2026-12-10', 3, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0941225962', '2026-12-10', 3, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'sew', '0972266151', '2026-12-10', 3, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'iron', null, '2026-12-10', 334, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-014', 'iron', null, '2026-12-11', 28, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-015', 'cut', null, '2026-12-08', 456, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-015', 'accessory', null, '2026-12-08', 456, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0320992660', '2026-12-09', 19, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0324034745', '2026-12-09', 10, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0329906585', '2026-12-09', 11, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0356402984', '2026-12-09', 47, 1, 'Vải lỗi đường chỉ, làm lại', '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0371181271', '2026-12-09', 15, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0378592716', '2026-12-09', 11, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0385300254', '2026-12-09', 11, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0392207124', '2026-12-09', 44, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0395225634', '2026-12-09', 10, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0707562159', '2026-12-09', 18, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0771336451', '2026-12-09', 11, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0785181924', '2026-12-09', 11, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0818461787', '2026-12-09', 12, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0833085208', '2026-12-09', 17, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0855731584', '2026-12-09', 11, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0859087360', '2026-12-09', 41, 1, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0885404174', '2026-12-09', 10, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0889389909', '2026-12-09', 10, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0905132337', '2026-12-09', 42, 1, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0932597534', '2026-12-09', 11, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0947711429', '2026-12-09', 11, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0972266151', '2026-12-09', 11, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0978165008', '2026-12-09', 18, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'sew', '0984198188', '2026-12-09', 44, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-015', 'iron', null, '2026-12-10', 456, 1, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-015', 'pack', null, '2026-12-11', 456, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-016', 'cut', null, '2026-12-10', 64, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-016', 'accessory', null, '2026-12-10', 64, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-016', 'sew', '0791269060', '2026-12-11', 30, 1, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'cut', null, '2026-12-10', 249, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-017', 'accessory', null, '2026-12-10', 249, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0324034745', '2026-12-11', 23, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0329906585', '2026-12-11', 24, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0385300254', '2026-12-11', 19, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0392207124', '2026-12-11', 23, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0785181924', '2026-12-11', 23, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0833085208', '2026-12-11', 24, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0855731584', '2026-12-11', 21, 1, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0885404174', '2026-12-11', 23, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0905132337', '2026-12-11', 23, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0932597534', '2026-12-11', 23, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-017', 'sew', '0941225962', '2026-12-11', 23, 1, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-018', 'cut', null, '2026-12-09', 252, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-018', 'accessory', null, '2026-12-09', 252, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0320992660', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0324034745', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0329906585', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0371181271', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0376244306', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0378592716', '2026-12-10', 16, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0392207124', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0395225634', '2026-12-10', 16, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0853557158', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0855731584', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0905132337', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0932597534', '2026-12-10', 16, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0941225962', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0972266151', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'sew', '0978165008', '2026-12-10', 17, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-018', 'iron', null, '2026-12-11', 252, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-019', 'cut', null, '2026-12-07', 294, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-019', 'accessory', null, '2026-12-07', 294, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0324034745', '2026-12-08', 23, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0329906585', '2026-12-08', 22, 2, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0356402984', '2026-12-08', 23, 0, 'Chỉnh form theo khách', '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0371181271', '2026-12-08', 22, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0771336451', '2026-12-08', 23, 1, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0785181924', '2026-12-08', 22, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0833085208', '2026-12-08', 22, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0885404174', '2026-12-08', 23, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0889389909', '2026-12-08', 23, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0905132337', '2026-12-08', 23, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0932597534', '2026-12-08', 23, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0978165008', '2026-12-08', 23, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0984198188', '2026-12-08', 21, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-019', 'sew', '0329906585', '2026-12-09', 1, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-019', 'iron', null, '2026-12-09', 293, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-019', 'iron', null, '2026-12-10', 1, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-019', 'pack', null, '2026-12-11', 294, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-020', 'cut', null, '2026-12-07', 492, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-020', 'accessory', null, '2026-12-07', 492, 0, null, '2026-12-07 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0320992660', '2026-12-08', 42, 1, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0376244306', '2026-12-08', 42, 1, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0385300254', '2026-12-08', 41, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0392207124', '2026-12-08', 43, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0395225634', '2026-12-08', 38, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0707562159', '2026-12-08', 40, 2, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0818461787', '2026-12-08', 40, 0, 'Làm thêm giờ cuối ngày', '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0853557158', '2026-12-08', 43, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0855731584', '2026-12-08', 42, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0859087360', '2026-12-08', 41, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0941225962', '2026-12-08', 42, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'sew', '0947711429', '2026-12-08', 38, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-020', 'iron', null, '2026-12-09', 492, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-020', 'pack', null, '2026-12-10', 492, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-021', 'cut', null, '2026-12-10', 63, 1, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-021', 'accessory', null, '2026-12-10', 63, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-021', 'sew', '0916985427', '2026-12-11', 29, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-022', 'cut', null, '2026-12-09', 133, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-022', 'accessory', null, '2026-12-09', 133, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-022', 'sew', '0986571162', '2026-12-10', 26, 0, 'Vải lỗi đường chỉ, làm lại', '2026-12-10 17:10:00+07'),
  ('LSX-2612-022', 'sew', '0986571162', '2026-12-11', 27, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-022', 'iron', null, '2026-12-11', 26, 1, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'cut', null, '2026-12-10', 243, 1, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-023', 'accessory', null, '2026-12-10', 243, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0320992660', '2026-12-11', 19, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0329906585', '2026-12-11', 18, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0376244306', '2026-12-11', 19, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0378592716', '2026-12-11', 19, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0385300254', '2026-12-11', 19, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0392207124', '2026-12-11', 18, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0818461787', '2026-12-11', 18, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0833085208', '2026-12-11', 19, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0853557158', '2026-12-11', 19, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0855731584', '2026-12-11', 19, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0889389909', '2026-12-11', 19, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0932597534', '2026-12-11', 18, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-023', 'sew', '0941225962', '2026-12-11', 19, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-024', 'cut', null, '2026-12-10', 243, 2, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-024', 'accessory', null, '2026-12-10', 243, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-025', 'cut', null, '2026-12-08', 329, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-025', 'accessory', null, '2026-12-08', 329, 0, null, '2026-12-08 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0320992660', '2026-12-09', 28, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0324034745', '2026-12-09', 28, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0329906585', '2026-12-09', 27, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0371181271', '2026-12-09', 27, 1, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0378592716', '2026-12-09', 27, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0707562159', '2026-12-09', 28, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0785181924', '2026-12-09', 27, 2, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0833085208', '2026-12-09', 27, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0885404174', '2026-12-09', 28, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0889389909', '2026-12-09', 28, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0947711429', '2026-12-09', 27, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'sew', '0978165008', '2026-12-09', 27, 1, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-025', 'iron', null, '2026-12-10', 329, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-025', 'pack', null, '2026-12-11', 329, 1, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-026', 'cut', null, '2026-12-09', 333, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-026', 'accessory', null, '2026-12-09', 333, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0320992660', '2026-12-10', 15, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0324034745', '2026-12-10', 25, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0329906585', '2026-12-10', 24, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0371181271', '2026-12-10', 28, 2, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0385300254', '2026-12-10', 15, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0392207124', '2026-12-10', 14, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0395225634', '2026-12-10', 22, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0707562159', '2026-12-10', 33, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0785181924', '2026-12-10', 15, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0818461787', '2026-12-10', 14, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0885404174', '2026-12-10', 7, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0889389909', '2026-12-10', 14, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0905132337', '2026-12-10', 15, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0932597534', '2026-12-10', 16, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0972266151', '2026-12-10', 18, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0978165008', '2026-12-10', 25, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'sew', '0984198188', '2026-12-10', 33, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-026', 'iron', null, '2026-12-11', 333, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'cut', null, '2026-12-10', 365, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-027', 'accessory', null, '2026-12-10', 365, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0320992660', '2026-12-11', 20, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0324034745', '2026-12-11', 16, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0371181271', '2026-12-11', 9, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0376244306', '2026-12-11', 27, 2, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0378592716', '2026-12-11', 27, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0395225634', '2026-12-11', 9, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0707562159', '2026-12-11', 42, 2, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0771336451', '2026-12-11', 45, 0, 'Chỉnh form theo khách', '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0785181924', '2026-12-11', 8, 0, 'Vải lỗi đường chỉ, làm lại', '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0818461787', '2026-12-11', 28, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0853557158', '2026-12-11', 27, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0885404174', '2026-12-11', 8, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0889389909', '2026-12-11', 8, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0905132337', '2026-12-11', 23, 1, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0947711429', '2026-12-11', 9, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0972266151', '2026-12-11', 9, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0978165008', '2026-12-11', 9, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-027', 'sew', '0984198188', '2026-12-11', 41, 0, null, '2026-12-11 17:10:00+07'),
  ('LSX-2612-028', 'cut', null, '2026-12-10', 318, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'cut', null, '2026-12-09', 425, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-029', 'accessory', null, '2026-12-09', 425, 0, null, '2026-12-09 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0320992660', '2026-12-10', 5, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0324034745', '2026-12-10', 5, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0329906585', '2026-12-10', 6, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0356402984', '2026-12-10', 38, 1, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0376244306', '2026-12-10', 22, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0378592716', '2026-12-10', 28, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0385300254', '2026-12-10', 5, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0395225634', '2026-12-10', 5, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0707562159', '2026-12-10', 5, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0771336451', '2026-12-10', 38, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0818461787', '2026-12-10', 5, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0833085208', '2026-12-10', 43, 1, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0853557158', '2026-12-10', 21, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0855731584', '2026-12-10', 27, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0859087360', '2026-12-10', 41, 1, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0885404174', '2026-12-10', 40, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0889389909', '2026-12-10', 6, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0905132337', '2026-12-10', 5, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0932597534', '2026-12-10', 5, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0941225962', '2026-12-10', 24, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0947711429', '2026-12-10', 46, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'sew', '0972266151', '2026-12-10', 5, 0, null, '2026-12-10 17:10:00+07'),
  ('LSX-2612-029', 'iron', null, '2026-12-11', 425, 0, null, '2026-12-11 17:10:00+07')
) v(c, z, p, d, q, f, n, t) join production_orders o on o.code = v.c join zones z on z.code = v.z left join employees e on e.phone = v.p;
select set_config('app.user_id', 'd471c467-7420-558f-a86c-215e6505a49f', true);

-- Chấm công khu tính giờ
insert into attendance (employee_id, work_date, time_in, time_out, hours, overtime_hours, absence, created_at) select e.id, v.d::date, v.i::time, v.o::time, v.h, v.t, v.a::absence_kind, v.c::timestamptz from (values
  ('0358858231', '2026-11-02', '07:28', '16:28', 8, 0, null, '2026-11-02 17:30:00+07'),
  ('0358858231', '2026-11-03', '07:33', '16:33', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0358858231', '2026-11-04', '07:28', '17:58', 8, 1.5, null, '2026-11-04 17:30:00+07'),
  ('0358858231', '2026-11-05', '07:41', '16:41', 8, 0, null, '2026-11-05 17:30:00+07'),
  ('0358858231', '2026-11-06', '07:40', '16:40', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0358858231', '2026-11-07', '07:22', '15:52', 7.5, 0, null, '2026-11-07 17:30:00+07'),
  ('0358858231', '2026-11-09', '07:33', '16:33', 8, 0, null, '2026-11-09 17:30:00+07'),
  ('0358858231', '2026-11-10', '07:29', '14:59', 6.5, 0, null, '2026-11-10 17:30:00+07'),
  ('0358858231', '2026-11-11', '07:36', '16:06', 7.5, 0, null, '2026-11-11 17:30:00+07'),
  ('0358858231', '2026-11-12', '07:41', '19:11', 8, 2.5, null, '2026-11-12 17:30:00+07'),
  ('0358858231', '2026-11-13', '07:43', '15:43', 7, 0, null, '2026-11-13 17:30:00+07'),
  ('0358858231', '2026-11-14', '07:34', '16:34', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0358858231', '2026-11-16', '07:47', '16:47', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0358858231', '2026-11-17', '07:43', '16:43', 8, 0, null, '2026-11-17 17:30:00+07'),
  ('0358858231', '2026-11-18', '07:40', '16:40', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0358858231', '2026-11-19', null, null, 0, 0, 'leave', '2026-11-19 17:30:00+07'),
  ('0358858231', '2026-11-20', '07:43', '16:43', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0358858231', '2026-11-21', null, null, 0, 0, 'leave', '2026-11-21 17:30:00+07'),
  ('0358858231', '2026-11-23', '07:32', '16:32', 8, 0, null, '2026-11-23 17:30:00+07'),
  ('0358858231', '2026-11-24', '07:40', '15:10', 6.5, 0, null, '2026-11-24 17:30:00+07'),
  ('0358858231', '2026-11-25', '07:22', '15:52', 7.5, 0, null, '2026-11-25 17:30:00+07'),
  ('0358858231', '2026-11-26', null, null, 0, 0, 'unpaid', '2026-11-26 17:30:00+07'),
  ('0358858231', '2026-11-27', '07:30', '16:30', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0358858231', '2026-11-28', '07:48', '16:48', 8, 0, null, '2026-11-28 17:30:00+07'),
  ('0358858231', '2026-11-30', '07:25', '16:25', 8, 0, null, '2026-11-30 17:30:00+07'),
  ('0358858231', '2026-12-01', '07:24', '18:54', 8, 2.5, null, '2026-12-01 17:30:00+07'),
  ('0358858231', '2026-12-02', null, null, 0, 0, 'leave', '2026-12-02 17:30:00+07'),
  ('0358858231', '2026-12-03', '07:46', '19:16', 8, 2.5, null, '2026-12-03 17:30:00+07'),
  ('0358858231', '2026-12-04', '07:22', '15:22', 7, 0, null, '2026-12-04 17:30:00+07'),
  ('0358858231', '2026-12-05', '07:41', '15:41', 7, 0, null, '2026-12-05 17:30:00+07'),
  ('0358858231', '2026-12-07', '07:33', '15:03', 6.5, 0, null, '2026-12-07 17:30:00+07'),
  ('0358858231', '2026-12-08', '07:32', '16:32', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0358858231', '2026-12-09', '07:38', '16:38', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0358858231', '2026-12-10', '07:33', '16:33', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0358858231', '2026-12-11', '07:41', '16:41', 8, 0, null, '2026-12-11 17:30:00+07'),
  ('0338189679', '2026-11-02', '07:34', '16:34', 8, 0, null, '2026-11-02 17:30:00+07'),
  ('0338189679', '2026-11-03', '07:39', '18:09', 8, 1.5, null, '2026-11-03 17:30:00+07'),
  ('0338189679', '2026-11-04', '07:34', '15:34', 7, 0, null, '2026-11-04 17:30:00+07'),
  ('0338189679', '2026-11-05', '07:39', '19:09', 8, 2.5, null, '2026-11-05 17:30:00+07'),
  ('0338189679', '2026-11-06', '07:40', '18:10', 8, 1.5, null, '2026-11-06 17:30:00+07'),
  ('0338189679', '2026-11-07', '07:42', '16:42', 8, 0, null, '2026-11-07 17:30:00+07'),
  ('0338189679', '2026-11-09', '07:47', '16:47', 8, 0, null, '2026-11-09 17:30:00+07'),
  ('0338189679', '2026-11-10', '07:34', '16:34', 8, 0, null, '2026-11-10 17:30:00+07'),
  ('0338189679', '2026-11-11', '07:33', '16:33', 8, 0, null, '2026-11-11 17:30:00+07'),
  ('0338189679', '2026-11-12', '07:37', '18:37', 8, 2, null, '2026-11-12 17:30:00+07'),
  ('0338189679', '2026-11-13', '07:26', '17:26', 8, 1, null, '2026-11-13 17:30:00+07'),
  ('0338189679', '2026-11-14', '07:39', '16:39', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0338189679', '2026-11-16', '07:40', '18:10', 8, 1.5, null, '2026-11-16 17:30:00+07'),
  ('0338189679', '2026-11-17', '07:38', '16:38', 8, 0, null, '2026-11-17 17:30:00+07'),
  ('0338189679', '2026-11-18', '07:23', '16:23', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0338189679', '2026-11-19', '07:45', '17:45', 8, 1, null, '2026-11-19 17:30:00+07'),
  ('0338189679', '2026-11-20', '07:30', '16:30', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0338189679', '2026-11-21', '07:32', '18:02', 8, 1.5, null, '2026-11-21 17:30:00+07'),
  ('0338189679', '2026-11-23', '07:44', '16:44', 8, 0, null, '2026-11-23 17:30:00+07'),
  ('0338189679', '2026-11-24', '07:24', '16:54', 8, 0.5, null, '2026-11-24 17:30:00+07'),
  ('0338189679', '2026-11-25', '07:26', '16:26', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0338189679', '2026-11-26', '07:26', '18:56', 8, 2.5, null, '2026-11-26 17:30:00+07'),
  ('0338189679', '2026-11-27', '07:33', '19:03', 8, 2.5, null, '2026-11-27 17:30:00+07'),
  ('0338189679', '2026-11-28', '07:26', '16:26', 8, 0, null, '2026-11-28 17:30:00+07'),
  ('0338189679', '2026-11-30', '07:41', '17:41', 8, 1, null, '2026-11-30 17:30:00+07'),
  ('0338189679', '2026-12-01', '07:47', '18:17', 8, 1.5, null, '2026-12-01 17:30:00+07'),
  ('0338189679', '2026-12-02', '07:42', '16:42', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0338189679', '2026-12-03', '07:30', '16:30', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0338189679', '2026-12-04', '07:25', '15:25', 7, 0, null, '2026-12-04 17:30:00+07'),
  ('0338189679', '2026-12-05', '07:31', '16:31', 8, 0, null, '2026-12-05 17:30:00+07'),
  ('0338189679', '2026-12-07', '07:22', '16:22', 8, 0, null, '2026-12-07 17:30:00+07'),
  ('0338189679', '2026-12-08', '07:31', '16:31', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0338189679', '2026-12-09', '07:47', '16:47', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0338189679', '2026-12-10', '07:31', '18:31', 8, 2, null, '2026-12-10 17:30:00+07'),
  ('0338189679', '2026-12-11', '07:23', '18:53', 8, 2.5, null, '2026-12-11 17:30:00+07'),
  ('0919347629', '2026-11-02', '07:36', '16:36', 8, 0, null, '2026-11-02 17:30:00+07'),
  ('0919347629', '2026-11-03', '07:39', '16:39', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0919347629', '2026-11-04', '07:36', '18:36', 8, 2, null, '2026-11-04 17:30:00+07'),
  ('0919347629', '2026-11-05', '07:22', '18:22', 8, 2, null, '2026-11-05 17:30:00+07'),
  ('0919347629', '2026-11-06', '07:26', '18:56', 8, 2.5, null, '2026-11-06 17:30:00+07'),
  ('0919347629', '2026-11-07', '07:47', '16:17', 7.5, 0, null, '2026-11-07 17:30:00+07'),
  ('0919347629', '2026-11-09', '07:43', '15:13', 6.5, 0, null, '2026-11-09 17:30:00+07'),
  ('0919347629', '2026-11-10', '07:23', '14:53', 6.5, 0, null, '2026-11-10 17:30:00+07'),
  ('0919347629', '2026-11-11', '07:29', '16:59', 8, 0.5, null, '2026-11-11 17:30:00+07'),
  ('0919347629', '2026-11-12', '07:45', '16:45', 8, 0, null, '2026-11-12 17:30:00+07'),
  ('0919347629', '2026-11-13', '07:28', '14:58', 6.5, 0, null, '2026-11-13 17:30:00+07'),
  ('0919347629', '2026-11-14', '07:31', '16:31', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0919347629', '2026-11-16', '07:22', '16:22', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0919347629', '2026-11-17', '07:33', '18:33', 8, 2, null, '2026-11-17 17:30:00+07'),
  ('0919347629', '2026-11-18', '07:44', '16:44', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0919347629', '2026-11-19', '07:45', '16:45', 8, 0, null, '2026-11-19 17:30:00+07'),
  ('0919347629', '2026-11-20', '07:35', '16:05', 7.5, 0, null, '2026-11-20 17:30:00+07'),
  ('0919347629', '2026-11-21', '07:44', '16:44', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0919347629', '2026-11-23', null, null, 0, 0, 'unpaid', '2026-11-23 17:30:00+07'),
  ('0919347629', '2026-11-24', '07:36', '16:36', 8, 0, null, '2026-11-24 17:30:00+07'),
  ('0919347629', '2026-11-25', '07:33', '15:33', 7, 0, null, '2026-11-25 17:30:00+07'),
  ('0919347629', '2026-11-26', '07:24', '16:24', 8, 0, null, '2026-11-26 17:30:00+07'),
  ('0919347629', '2026-11-27', '07:26', '16:26', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0919347629', '2026-11-28', '07:39', '16:09', 7.5, 0, null, '2026-11-28 17:30:00+07'),
  ('0919347629', '2026-11-30', '07:37', '16:37', 8, 0, null, '2026-11-30 17:30:00+07'),
  ('0919347629', '2026-12-01', '07:32', '16:32', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0919347629', '2026-12-02', '07:32', '16:32', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0919347629', '2026-12-03', '07:24', '15:54', 7.5, 0, null, '2026-12-03 17:30:00+07'),
  ('0919347629', '2026-12-04', '07:45', '15:45', 7, 0, null, '2026-12-04 17:30:00+07'),
  ('0919347629', '2026-12-05', '07:26', '16:26', 8, 0, null, '2026-12-05 17:30:00+07'),
  ('0919347629', '2026-12-07', null, null, 0, 0, 'leave', '2026-12-07 17:30:00+07'),
  ('0919347629', '2026-12-08', '07:48', '15:18', 6.5, 0, null, '2026-12-08 17:30:00+07'),
  ('0919347629', '2026-12-09', '07:45', '15:15', 6.5, 0, null, '2026-12-09 17:30:00+07'),
  ('0919347629', '2026-12-10', '07:28', '16:28', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0919347629', '2026-12-11', '07:26', '15:26', 7, 0, null, '2026-12-11 17:30:00+07'),
  ('0793325167', '2026-11-02', '07:43', '17:13', 8, 0.5, null, '2026-11-02 17:30:00+07'),
  ('0793325167', '2026-11-03', '07:44', '16:44', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0793325167', '2026-11-04', '07:37', '16:37', 8, 0, null, '2026-11-04 17:30:00+07'),
  ('0793325167', '2026-11-05', '07:34', '16:34', 8, 0, null, '2026-11-05 17:30:00+07'),
  ('0793325167', '2026-11-06', '07:22', '16:22', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0793325167', '2026-11-07', '07:29', '16:29', 8, 0, null, '2026-11-07 17:30:00+07'),
  ('0793325167', '2026-11-09', '07:33', '15:33', 7, 0, null, '2026-11-09 17:30:00+07'),
  ('0793325167', '2026-11-10', '07:29', '16:29', 8, 0, null, '2026-11-10 17:30:00+07'),
  ('0793325167', '2026-11-11', '07:45', '16:45', 8, 0, null, '2026-11-11 17:30:00+07'),
  ('0793325167', '2026-11-12', '07:43', '18:43', 8, 2, null, '2026-11-12 17:30:00+07'),
  ('0793325167', '2026-11-13', '07:33', '19:03', 8, 2.5, null, '2026-11-13 17:30:00+07'),
  ('0793325167', '2026-11-14', '07:29', '16:59', 8, 0.5, null, '2026-11-14 17:30:00+07'),
  ('0793325167', '2026-11-16', '07:44', '16:44', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0793325167', '2026-11-17', '07:39', '15:09', 6.5, 0, null, '2026-11-17 17:30:00+07'),
  ('0793325167', '2026-11-18', '07:28', '16:28', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0793325167', '2026-11-19', '07:34', '18:04', 8, 1.5, null, '2026-11-19 17:30:00+07'),
  ('0793325167', '2026-11-20', '07:46', '16:46', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0793325167', '2026-11-21', '07:47', '16:47', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0793325167', '2026-11-23', '07:24', '16:24', 8, 0, null, '2026-11-23 17:30:00+07'),
  ('0793325167', '2026-11-24', '07:37', '16:37', 8, 0, null, '2026-11-24 17:30:00+07'),
  ('0793325167', '2026-11-25', '07:22', '16:22', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0793325167', '2026-11-26', '07:33', '16:33', 8, 0, null, '2026-11-26 17:30:00+07'),
  ('0793325167', '2026-11-27', '07:47', '16:47', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0793325167', '2026-11-28', '07:26', '17:26', 8, 1, null, '2026-11-28 17:30:00+07'),
  ('0793325167', '2026-11-30', '07:39', '16:39', 8, 0, null, '2026-11-30 17:30:00+07'),
  ('0793325167', '2026-12-01', '07:38', '16:38', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0793325167', '2026-12-02', '07:27', '16:27', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0793325167', '2026-12-03', '07:40', '16:40', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0793325167', '2026-12-04', '07:35', '16:35', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0793325167', '2026-12-05', '07:26', '16:26', 8, 0, null, '2026-12-05 17:30:00+07'),
  ('0793325167', '2026-12-07', '07:32', '16:32', 8, 0, null, '2026-12-07 17:30:00+07'),
  ('0793325167', '2026-12-08', '07:24', '16:24', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0793325167', '2026-12-09', '07:35', '16:35', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0793325167', '2026-12-10', '07:26', '16:26', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0793325167', '2026-12-11', '07:28', '16:58', 8, 0.5, null, '2026-12-11 17:30:00+07'),
  ('0815973462', '2026-11-02', '07:41', '15:11', 6.5, 0, null, '2026-11-02 17:30:00+07'),
  ('0815973462', '2026-11-03', '07:22', '15:52', 7.5, 0, null, '2026-11-03 17:30:00+07'),
  ('0815973462', '2026-11-04', '07:22', '16:22', 8, 0, null, '2026-11-04 17:30:00+07'),
  ('0815973462', '2026-11-05', '07:28', '16:28', 8, 0, null, '2026-11-05 17:30:00+07'),
  ('0815973462', '2026-11-06', '07:46', '16:46', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0815973462', '2026-11-07', '07:28', '16:28', 8, 0, null, '2026-11-07 17:30:00+07'),
  ('0815973462', '2026-11-09', '07:41', '15:41', 7, 0, null, '2026-11-09 17:30:00+07'),
  ('0815973462', '2026-11-10', '07:26', '16:26', 8, 0, null, '2026-11-10 17:30:00+07'),
  ('0815973462', '2026-11-11', '07:32', '17:32', 8, 1, null, '2026-11-11 17:30:00+07'),
  ('0815973462', '2026-11-12', null, null, 0, 0, 'unpaid', '2026-11-12 17:30:00+07'),
  ('0815973462', '2026-11-13', '07:42', '16:42', 8, 0, null, '2026-11-13 17:30:00+07'),
  ('0815973462', '2026-11-14', '07:33', '16:33', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0815973462', '2026-11-16', '07:41', '16:11', 7.5, 0, null, '2026-11-16 17:30:00+07'),
  ('0815973462', '2026-11-17', '07:24', '14:54', 6.5, 0, null, '2026-11-17 17:30:00+07'),
  ('0815973462', '2026-11-18', '07:47', '16:47', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0815973462', '2026-11-19', '07:33', '16:33', 8, 0, null, '2026-11-19 17:30:00+07'),
  ('0815973462', '2026-11-20', '07:39', '16:39', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0815973462', '2026-11-21', '07:31', '16:31', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0815973462', '2026-11-23', '07:48', '16:48', 8, 0, null, '2026-11-23 17:30:00+07'),
  ('0815973462', '2026-11-24', '07:42', '16:42', 8, 0, null, '2026-11-24 17:30:00+07'),
  ('0815973462', '2026-11-25', '07:36', '16:36', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0815973462', '2026-11-26', '07:47', '16:47', 8, 0, null, '2026-11-26 17:30:00+07'),
  ('0815973462', '2026-11-27', '07:40', '16:40', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0815973462', '2026-11-28', null, null, 0, 0, 'unpaid', '2026-11-28 17:30:00+07'),
  ('0815973462', '2026-11-30', '07:40', '15:40', 7, 0, null, '2026-11-30 17:30:00+07'),
  ('0815973462', '2026-12-01', '07:41', '16:11', 7.5, 0, null, '2026-12-01 17:30:00+07'),
  ('0815973462', '2026-12-02', '07:46', '16:46', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0815973462', '2026-12-03', '07:37', '16:37', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0815973462', '2026-12-04', '07:31', '16:31', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0815973462', '2026-12-05', '07:41', '16:41', 8, 0, null, '2026-12-05 17:30:00+07'),
  ('0815973462', '2026-12-07', '07:44', '16:44', 8, 0, null, '2026-12-07 17:30:00+07'),
  ('0815973462', '2026-12-08', '07:27', '14:57', 6.5, 0, null, '2026-12-08 17:30:00+07'),
  ('0815973462', '2026-12-09', '07:24', '16:24', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0815973462', '2026-12-10', '07:45', '16:45', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0815973462', '2026-12-11', '07:24', '16:24', 8, 0, null, '2026-12-11 17:30:00+07'),
  ('0781359828', '2026-11-02', '07:37', '16:37', 8, 0, null, '2026-11-02 17:30:00+07'),
  ('0781359828', '2026-11-03', '07:44', '16:44', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0781359828', '2026-11-04', '07:22', '16:22', 8, 0, null, '2026-11-04 17:30:00+07'),
  ('0781359828', '2026-11-05', '07:26', '16:26', 8, 0, null, '2026-11-05 17:30:00+07'),
  ('0781359828', '2026-11-06', '07:27', '16:27', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0781359828', '2026-11-07', '07:35', '16:35', 8, 0, null, '2026-11-07 17:30:00+07'),
  ('0781359828', '2026-11-09', '07:23', '16:23', 8, 0, null, '2026-11-09 17:30:00+07'),
  ('0781359828', '2026-11-10', '07:33', '19:03', 8, 2.5, null, '2026-11-10 17:30:00+07'),
  ('0781359828', '2026-11-11', '07:22', '16:22', 8, 0, null, '2026-11-11 17:30:00+07'),
  ('0781359828', '2026-11-12', '07:28', '16:28', 8, 0, null, '2026-11-12 17:30:00+07'),
  ('0781359828', '2026-11-13', '07:37', '16:37', 8, 0, null, '2026-11-13 17:30:00+07'),
  ('0781359828', '2026-11-14', '07:44', '16:44', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0781359828', '2026-11-16', '07:26', '16:26', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0781359828', '2026-11-17', '07:45', '16:45', 8, 0, null, '2026-11-17 17:30:00+07'),
  ('0781359828', '2026-11-18', '07:41', '15:41', 7, 0, null, '2026-11-18 17:30:00+07'),
  ('0781359828', '2026-11-19', '07:28', '15:58', 7.5, 0, null, '2026-11-19 17:30:00+07'),
  ('0781359828', '2026-11-20', '07:47', '15:17', 6.5, 0, null, '2026-11-20 17:30:00+07'),
  ('0781359828', '2026-11-21', '07:37', '17:37', 8, 1, null, '2026-11-21 17:30:00+07'),
  ('0781359828', '2026-11-23', '07:29', '14:59', 6.5, 0, null, '2026-11-23 17:30:00+07'),
  ('0781359828', '2026-11-24', '07:40', '16:40', 8, 0, null, '2026-11-24 17:30:00+07'),
  ('0781359828', '2026-11-25', '07:33', '16:33', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0781359828', '2026-11-26', '07:29', '16:29', 8, 0, null, '2026-11-26 17:30:00+07'),
  ('0781359828', '2026-11-27', '07:46', '16:46', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0781359828', '2026-11-28', '07:43', '16:43', 8, 0, null, '2026-11-28 17:30:00+07'),
  ('0781359828', '2026-11-30', '07:45', '19:15', 8, 2.5, null, '2026-11-30 17:30:00+07'),
  ('0781359828', '2026-12-01', '07:29', '16:29', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0781359828', '2026-12-02', '07:38', '16:38', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0781359828', '2026-12-03', '07:43', '17:43', 8, 1, null, '2026-12-03 17:30:00+07'),
  ('0781359828', '2026-12-04', '07:30', '19:00', 8, 2.5, null, '2026-12-04 17:30:00+07'),
  ('0781359828', '2026-12-05', '07:32', '16:02', 7.5, 0, null, '2026-12-05 17:30:00+07'),
  ('0781359828', '2026-12-07', '07:29', '16:29', 8, 0, null, '2026-12-07 17:30:00+07'),
  ('0781359828', '2026-12-08', '07:28', '16:28', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0781359828', '2026-12-09', '07:22', '16:22', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0781359828', '2026-12-10', '07:24', '16:24', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0781359828', '2026-12-11', '07:25', '16:25', 8, 0, null, '2026-12-11 17:30:00+07'),
  ('0762313084', '2026-11-02', '07:23', '16:23', 8, 0, null, '2026-11-02 17:30:00+07'),
  ('0762313084', '2026-11-03', null, null, 0, 0, 'unpaid', '2026-11-03 17:30:00+07'),
  ('0762313084', '2026-11-04', '07:26', '17:26', 8, 1, null, '2026-11-04 17:30:00+07'),
  ('0762313084', '2026-11-05', '07:41', '18:41', 8, 2, null, '2026-11-05 17:30:00+07'),
  ('0762313084', '2026-11-06', '07:25', '16:25', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0762313084', '2026-11-07', '07:47', '16:47', 8, 0, null, '2026-11-07 17:30:00+07'),
  ('0762313084', '2026-11-09', '07:28', '18:28', 8, 2, null, '2026-11-09 17:30:00+07'),
  ('0762313084', '2026-11-10', '07:44', '16:44', 8, 0, null, '2026-11-10 17:30:00+07'),
  ('0762313084', '2026-11-11', '07:48', '16:48', 8, 0, null, '2026-11-11 17:30:00+07'),
  ('0762313084', '2026-11-12', '07:45', '16:45', 8, 0, null, '2026-11-12 17:30:00+07'),
  ('0762313084', '2026-11-13', '07:41', '16:41', 8, 0, null, '2026-11-13 17:30:00+07'),
  ('0762313084', '2026-11-14', '07:27', '16:27', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0762313084', '2026-11-16', '07:33', '16:33', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0762313084', '2026-11-17', '07:39', '16:39', 8, 0, null, '2026-11-17 17:30:00+07'),
  ('0762313084', '2026-11-18', '07:33', '18:03', 8, 1.5, null, '2026-11-18 17:30:00+07'),
  ('0762313084', '2026-11-19', '07:22', '16:22', 8, 0, null, '2026-11-19 17:30:00+07'),
  ('0762313084', '2026-11-20', '07:30', '16:30', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0762313084', '2026-11-21', '07:43', '16:43', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0762313084', '2026-11-23', '07:31', '16:31', 8, 0, null, '2026-11-23 17:30:00+07'),
  ('0762313084', '2026-11-24', '07:26', '14:56', 6.5, 0, null, '2026-11-24 17:30:00+07'),
  ('0762313084', '2026-11-25', '07:23', '16:23', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0762313084', '2026-11-26', '07:31', '16:31', 8, 0, null, '2026-11-26 17:30:00+07'),
  ('0762313084', '2026-11-27', '07:27', '16:27', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0762313084', '2026-11-28', '07:26', '16:26', 8, 0, null, '2026-11-28 17:30:00+07'),
  ('0762313084', '2026-11-30', '07:39', '16:39', 8, 0, null, '2026-11-30 17:30:00+07'),
  ('0762313084', '2026-12-01', '07:40', '16:40', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0762313084', '2026-12-02', '07:42', '16:42', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0762313084', '2026-12-03', '07:45', '16:45', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0762313084', '2026-12-04', '07:29', '16:29', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0762313084', '2026-12-05', '07:22', '16:22', 8, 0, null, '2026-12-05 17:30:00+07'),
  ('0762313084', '2026-12-07', null, null, 0, 0, 'leave', '2026-12-07 17:30:00+07'),
  ('0762313084', '2026-12-08', '07:36', '16:36', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0762313084', '2026-12-09', '07:37', '16:37', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0762313084', '2026-12-10', '07:43', '16:13', 7.5, 0, null, '2026-12-10 17:30:00+07'),
  ('0762313084', '2026-12-11', '07:24', '16:24', 8, 0, null, '2026-12-11 17:30:00+07'),
  ('0936960400', '2026-11-02', '07:34', '16:34', 8, 0, null, '2026-11-02 17:30:00+07'),
  ('0936960400', '2026-11-03', '07:27', '16:57', 8, 0.5, null, '2026-11-03 17:30:00+07'),
  ('0936960400', '2026-11-04', '07:32', '18:32', 8, 2, null, '2026-11-04 17:30:00+07'),
  ('0936960400', '2026-11-05', '07:22', '15:22', 7, 0, null, '2026-11-05 17:30:00+07'),
  ('0936960400', '2026-11-06', '07:36', '16:36', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0936960400', '2026-11-07', '07:41', '16:41', 8, 0, null, '2026-11-07 17:30:00+07'),
  ('0936960400', '2026-11-09', '07:25', '14:55', 6.5, 0, null, '2026-11-09 17:30:00+07'),
  ('0936960400', '2026-11-10', '07:33', '16:33', 8, 0, null, '2026-11-10 17:30:00+07'),
  ('0936960400', '2026-11-11', '07:29', '16:29', 8, 0, null, '2026-11-11 17:30:00+07'),
  ('0936960400', '2026-11-12', '07:43', '16:43', 8, 0, null, '2026-11-12 17:30:00+07'),
  ('0936960400', '2026-11-13', '07:25', '14:55', 6.5, 0, null, '2026-11-13 17:30:00+07'),
  ('0936960400', '2026-11-14', '07:37', '16:37', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0936960400', '2026-11-16', '07:48', '16:48', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0936960400', '2026-11-17', '07:35', '16:35', 8, 0, null, '2026-11-17 17:30:00+07'),
  ('0936960400', '2026-11-18', '07:39', '16:39', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0936960400', '2026-11-19', '07:29', '16:29', 8, 0, null, '2026-11-19 17:30:00+07'),
  ('0936960400', '2026-11-20', '07:29', '16:29', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0936960400', '2026-11-21', '07:42', '16:42', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0936960400', '2026-11-23', '07:42', '16:42', 8, 0, null, '2026-11-23 17:30:00+07'),
  ('0936960400', '2026-11-24', '07:47', '18:17', 8, 1.5, null, '2026-11-24 17:30:00+07'),
  ('0936960400', '2026-11-25', '07:41', '16:11', 7.5, 0, null, '2026-11-25 17:30:00+07'),
  ('0936960400', '2026-11-26', null, null, 0, 0, 'unpaid', '2026-11-26 17:30:00+07'),
  ('0936960400', '2026-11-27', '07:33', '16:33', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0936960400', '2026-11-28', '07:24', '18:24', 8, 2, null, '2026-11-28 17:30:00+07'),
  ('0936960400', '2026-11-30', '07:23', '17:23', 8, 1, null, '2026-11-30 17:30:00+07'),
  ('0936960400', '2026-12-01', '07:37', '16:37', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0936960400', '2026-12-02', '07:48', '16:48', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0936960400', '2026-12-03', '07:39', '18:09', 8, 1.5, null, '2026-12-03 17:30:00+07'),
  ('0936960400', '2026-12-04', '07:31', '16:31', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0936960400', '2026-12-05', '07:37', '16:37', 8, 0, null, '2026-12-05 17:30:00+07'),
  ('0936960400', '2026-12-07', '07:36', '16:36', 8, 0, null, '2026-12-07 17:30:00+07'),
  ('0936960400', '2026-12-08', null, null, 0, 0, 'unpaid', '2026-12-08 17:30:00+07'),
  ('0936960400', '2026-12-09', '07:34', '16:34', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0936960400', '2026-12-10', '07:26', '16:26', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0936960400', '2026-12-11', '07:26', '16:26', 8, 0, null, '2026-12-11 17:30:00+07'),
  ('0382870221', '2026-11-02', '07:40', '17:40', 8, 1, null, '2026-11-02 17:30:00+07'),
  ('0382870221', '2026-11-03', '07:45', '16:45', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0382870221', '2026-11-04', '07:43', '19:13', 8, 2.5, null, '2026-11-04 17:30:00+07'),
  ('0382870221', '2026-11-05', '07:30', '16:30', 8, 0, null, '2026-11-05 17:30:00+07'),
  ('0382870221', '2026-11-06', '07:36', '16:36', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0382870221', '2026-11-07', '07:28', '16:28', 8, 0, null, '2026-11-07 17:30:00+07'),
  ('0382870221', '2026-11-09', '07:28', '16:28', 8, 0, null, '2026-11-09 17:30:00+07'),
  ('0382870221', '2026-11-10', '07:32', '15:02', 6.5, 0, null, '2026-11-10 17:30:00+07'),
  ('0382870221', '2026-11-11', '07:28', '15:58', 7.5, 0, null, '2026-11-11 17:30:00+07'),
  ('0382870221', '2026-11-12', '07:22', '15:52', 7.5, 0, null, '2026-11-12 17:30:00+07'),
  ('0382870221', '2026-11-13', '07:32', '16:32', 8, 0, null, '2026-11-13 17:30:00+07'),
  ('0382870221', '2026-11-14', '07:26', '16:26', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0382870221', '2026-11-16', '07:46', '16:46', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0382870221', '2026-11-17', '07:48', '16:48', 8, 0, null, '2026-11-17 17:30:00+07'),
  ('0382870221', '2026-11-18', '07:25', '16:25', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0382870221', '2026-11-19', '07:48', '16:48', 8, 0, null, '2026-11-19 17:30:00+07'),
  ('0382870221', '2026-11-20', '07:28', '16:28', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0382870221', '2026-11-21', '07:38', '16:38', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0382870221', '2026-11-23', '07:36', '16:36', 8, 0, null, '2026-11-23 17:30:00+07'),
  ('0382870221', '2026-11-24', '07:37', '16:37', 8, 0, null, '2026-11-24 17:30:00+07'),
  ('0382870221', '2026-11-25', '07:26', '15:26', 7, 0, null, '2026-11-25 17:30:00+07'),
  ('0382870221', '2026-11-26', '07:44', '15:14', 6.5, 0, null, '2026-11-26 17:30:00+07'),
  ('0382870221', '2026-11-27', '07:44', '16:44', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0382870221', '2026-11-28', '07:45', '16:45', 8, 0, null, '2026-11-28 17:30:00+07'),
  ('0382870221', '2026-11-30', '07:43', '16:43', 8, 0, null, '2026-11-30 17:30:00+07'),
  ('0382870221', '2026-12-01', '07:29', '17:29', 8, 1, null, '2026-12-01 17:30:00+07'),
  ('0382870221', '2026-12-02', '07:37', '15:37', 7, 0, null, '2026-12-02 17:30:00+07'),
  ('0382870221', '2026-12-03', '07:25', '16:25', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0382870221', '2026-12-04', '07:33', '16:33', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0382870221', '2026-12-05', '07:34', '16:34', 8, 0, null, '2026-12-05 17:30:00+07'),
  ('0382870221', '2026-12-07', '07:34', '16:34', 8, 0, null, '2026-12-07 17:30:00+07'),
  ('0382870221', '2026-12-08', '07:33', '17:33', 8, 1, null, '2026-12-08 17:30:00+07'),
  ('0382870221', '2026-12-09', '07:22', '16:22', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0382870221', '2026-12-10', '07:25', '17:55', 8, 1.5, null, '2026-12-10 17:30:00+07'),
  ('0382870221', '2026-12-11', '07:33', '16:33', 8, 0, null, '2026-12-11 17:30:00+07'),
  ('0769219836', '2026-11-02', '07:37', '16:37', 8, 0, null, '2026-11-02 17:30:00+07'),
  ('0769219836', '2026-11-03', '07:34', '19:04', 8, 2.5, null, '2026-11-03 17:30:00+07'),
  ('0769219836', '2026-11-04', '07:24', '16:24', 8, 0, null, '2026-11-04 17:30:00+07'),
  ('0769219836', '2026-11-05', '07:24', '16:24', 8, 0, null, '2026-11-05 17:30:00+07'),
  ('0769219836', '2026-11-06', '07:47', '16:47', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0769219836', '2026-11-07', '07:44', '16:44', 8, 0, null, '2026-11-07 17:30:00+07'),
  ('0769219836', '2026-11-09', '07:32', '16:32', 8, 0, null, '2026-11-09 17:30:00+07'),
  ('0769219836', '2026-11-10', '07:35', '16:35', 8, 0, null, '2026-11-10 17:30:00+07'),
  ('0769219836', '2026-11-11', '07:29', '16:29', 8, 0, null, '2026-11-11 17:30:00+07'),
  ('0769219836', '2026-11-12', '07:23', '16:23', 8, 0, null, '2026-11-12 17:30:00+07'),
  ('0769219836', '2026-11-13', '07:42', '16:42', 8, 0, null, '2026-11-13 17:30:00+07'),
  ('0769219836', '2026-11-14', '07:34', '16:34', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0769219836', '2026-11-16', '07:22', '16:22', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0769219836', '2026-11-17', '07:43', '16:43', 8, 0, null, '2026-11-17 17:30:00+07'),
  ('0769219836', '2026-11-18', '07:39', '16:39', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0769219836', '2026-11-19', '07:28', '16:28', 8, 0, null, '2026-11-19 17:30:00+07'),
  ('0769219836', '2026-11-20', '07:41', '16:41', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0769219836', '2026-11-21', '07:41', '16:41', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0769219836', '2026-11-23', '07:44', '16:44', 8, 0, null, '2026-11-23 17:30:00+07'),
  ('0769219836', '2026-11-24', '07:44', '19:14', 8, 2.5, null, '2026-11-24 17:30:00+07'),
  ('0769219836', '2026-11-25', '07:32', '16:32', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0769219836', '2026-11-26', '07:42', '16:42', 8, 0, null, '2026-11-26 17:30:00+07'),
  ('0769219836', '2026-11-27', '07:25', '17:25', 8, 1, null, '2026-11-27 17:30:00+07'),
  ('0769219836', '2026-11-28', '07:23', '16:23', 8, 0, null, '2026-11-28 17:30:00+07'),
  ('0769219836', '2026-11-30', '07:22', '16:22', 8, 0, null, '2026-11-30 17:30:00+07'),
  ('0769219836', '2026-12-01', '07:36', '16:36', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0769219836', '2026-12-02', '07:29', '16:29', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0769219836', '2026-12-03', '07:39', '16:39', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0769219836', '2026-12-04', '07:32', '16:32', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0769219836', '2026-12-05', '07:46', '16:46', 8, 0, null, '2026-12-05 17:30:00+07'),
  ('0769219836', '2026-12-07', '07:35', '16:35', 8, 0, null, '2026-12-07 17:30:00+07'),
  ('0769219836', '2026-12-08', '07:48', '16:48', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0769219836', '2026-12-09', '07:36', '16:36', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0769219836', '2026-12-10', '07:25', '16:25', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0769219836', '2026-12-11', '07:46', '18:16', 8, 1.5, null, '2026-12-11 17:30:00+07'),
  ('0839401699', '2026-11-02', '07:31', '16:31', 8, 0, null, '2026-11-02 17:30:00+07'),
  ('0839401699', '2026-11-03', '07:39', '16:39', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0839401699', '2026-11-04', '07:32', '16:32', 8, 0, null, '2026-11-04 17:30:00+07'),
  ('0839401699', '2026-11-05', null, null, 0, 0, 'unpaid', '2026-11-05 17:30:00+07'),
  ('0839401699', '2026-11-06', '07:37', '18:07', 8, 1.5, null, '2026-11-06 17:30:00+07'),
  ('0839401699', '2026-11-07', '07:22', '14:52', 6.5, 0, null, '2026-11-07 17:30:00+07'),
  ('0839401699', '2026-11-09', '07:47', '16:47', 8, 0, null, '2026-11-09 17:30:00+07'),
  ('0839401699', '2026-11-10', '07:27', '16:27', 8, 0, null, '2026-11-10 17:30:00+07'),
  ('0839401699', '2026-11-11', '07:24', '15:24', 7, 0, null, '2026-11-11 17:30:00+07'),
  ('0839401699', '2026-11-12', '07:40', '16:40', 8, 0, null, '2026-11-12 17:30:00+07'),
  ('0839401699', '2026-11-13', '07:26', '16:26', 8, 0, null, '2026-11-13 17:30:00+07'),
  ('0839401699', '2026-11-14', '07:24', '14:54', 6.5, 0, null, '2026-11-14 17:30:00+07'),
  ('0839401699', '2026-11-16', '07:25', '16:25', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0839401699', '2026-11-17', '07:48', '17:18', 8, 0.5, null, '2026-11-17 17:30:00+07'),
  ('0839401699', '2026-11-18', '07:43', '16:43', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0839401699', '2026-11-19', '07:32', '16:32', 8, 0, null, '2026-11-19 17:30:00+07'),
  ('0839401699', '2026-11-20', '07:29', '16:29', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0839401699', '2026-11-21', '07:43', '16:43', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0839401699', '2026-11-23', '07:45', '16:45', 8, 0, null, '2026-11-23 17:30:00+07'),
  ('0839401699', '2026-11-24', '07:40', '17:40', 8, 1, null, '2026-11-24 17:30:00+07'),
  ('0839401699', '2026-11-25', '07:38', '16:38', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0839401699', '2026-11-26', '07:23', '16:23', 8, 0, null, '2026-11-26 17:30:00+07'),
  ('0839401699', '2026-11-27', '07:35', '17:35', 8, 1, null, '2026-11-27 17:30:00+07'),
  ('0839401699', '2026-11-28', '07:41', '16:41', 8, 0, null, '2026-11-28 17:30:00+07'),
  ('0839401699', '2026-11-30', '07:30', '17:30', 8, 1, null, '2026-11-30 17:30:00+07'),
  ('0839401699', '2026-12-01', '07:24', '16:24', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0839401699', '2026-12-02', '07:42', '16:42', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0839401699', '2026-12-03', '07:29', '16:29', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0839401699', '2026-12-04', '07:25', '16:25', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0839401699', '2026-12-05', '07:24', '16:24', 8, 0, null, '2026-12-05 17:30:00+07'),
  ('0839401699', '2026-12-07', '07:41', '17:11', 8, 0.5, null, '2026-12-07 17:30:00+07'),
  ('0839401699', '2026-12-08', '07:48', '16:48', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0839401699', '2026-12-09', null, null, 0, 0, 'leave', '2026-12-09 17:30:00+07'),
  ('0839401699', '2026-12-10', '07:42', '16:42', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0839401699', '2026-12-11', '07:28', '17:28', 8, 1, null, '2026-12-11 17:30:00+07'),
  ('0388415514', '2026-11-02', '07:28', '14:58', 6.5, 0, null, '2026-11-02 17:30:00+07'),
  ('0388415514', '2026-11-03', '07:43', '16:43', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0388415514', '2026-11-04', '07:35', '17:35', 8, 1, null, '2026-11-04 17:30:00+07'),
  ('0388415514', '2026-11-05', '07:34', '16:34', 8, 0, null, '2026-11-05 17:30:00+07'),
  ('0388415514', '2026-11-06', '07:35', '16:35', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0388415514', '2026-11-07', '07:46', '16:46', 8, 0, null, '2026-11-07 17:30:00+07'),
  ('0388415514', '2026-11-09', '07:26', '15:56', 7.5, 0, null, '2026-11-09 17:30:00+07'),
  ('0388415514', '2026-11-10', '07:34', '15:34', 7, 0, null, '2026-11-10 17:30:00+07'),
  ('0388415514', '2026-11-11', '07:46', '16:46', 8, 0, null, '2026-11-11 17:30:00+07'),
  ('0388415514', '2026-11-12', '07:43', '16:13', 7.5, 0, null, '2026-11-12 17:30:00+07'),
  ('0388415514', '2026-11-13', '07:44', '16:44', 8, 0, null, '2026-11-13 17:30:00+07'),
  ('0388415514', '2026-11-14', '07:43', '16:43', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0388415514', '2026-11-16', '07:24', '16:24', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0388415514', '2026-11-17', '07:39', '19:09', 8, 2.5, null, '2026-11-17 17:30:00+07'),
  ('0388415514', '2026-11-18', '07:36', '17:36', 8, 1, null, '2026-11-18 17:30:00+07'),
  ('0388415514', '2026-11-19', '07:46', '15:16', 6.5, 0, null, '2026-11-19 17:30:00+07'),
  ('0388415514', '2026-11-20', '07:29', '16:29', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0388415514', '2026-11-21', '07:22', '16:22', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0388415514', '2026-11-23', '07:30', '16:00', 7.5, 0, null, '2026-11-23 17:30:00+07'),
  ('0388415514', '2026-11-24', '07:24', '16:24', 8, 0, null, '2026-11-24 17:30:00+07'),
  ('0388415514', '2026-11-25', '07:39', '16:39', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0388415514', '2026-11-26', '07:24', '18:24', 8, 2, null, '2026-11-26 17:30:00+07'),
  ('0388415514', '2026-11-27', '07:41', '16:41', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0388415514', '2026-11-28', '07:30', '16:30', 8, 0, null, '2026-11-28 17:30:00+07'),
  ('0388415514', '2026-11-30', '07:31', '16:31', 8, 0, null, '2026-11-30 17:30:00+07'),
  ('0388415514', '2026-12-01', '07:27', '16:27', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0388415514', '2026-12-02', '07:33', '15:33', 7, 0, null, '2026-12-02 17:30:00+07'),
  ('0388415514', '2026-12-03', '07:27', '16:57', 8, 0.5, null, '2026-12-03 17:30:00+07'),
  ('0388415514', '2026-12-04', '07:44', '16:44', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0388415514', '2026-12-05', '07:46', '16:46', 8, 0, null, '2026-12-05 17:30:00+07'),
  ('0388415514', '2026-12-07', '07:41', '16:41', 8, 0, null, '2026-12-07 17:30:00+07'),
  ('0388415514', '2026-12-08', '07:30', '16:30', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0388415514', '2026-12-09', '07:32', '16:32', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0388415514', '2026-12-10', '07:23', '15:53', 7.5, 0, null, '2026-12-10 17:30:00+07'),
  ('0388415514', '2026-12-11', '07:24', '16:24', 8, 0, null, '2026-12-11 17:30:00+07'),
  ('0797675278', '2026-11-02', '07:44', '16:44', 8, 0, null, '2026-11-02 17:30:00+07'),
  ('0797675278', '2026-11-03', '07:31', '16:31', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0797675278', '2026-11-04', '07:25', '18:55', 8, 2.5, null, '2026-11-04 17:30:00+07'),
  ('0797675278', '2026-11-05', '07:24', '15:54', 7.5, 0, null, '2026-11-05 17:30:00+07'),
  ('0797675278', '2026-11-06', '07:37', '16:37', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0797675278', '2026-11-07', '07:42', '16:42', 8, 0, null, '2026-11-07 17:30:00+07'),
  ('0797675278', '2026-11-09', '07:40', '15:10', 6.5, 0, null, '2026-11-09 17:30:00+07'),
  ('0797675278', '2026-11-10', '07:47', '16:47', 8, 0, null, '2026-11-10 17:30:00+07'),
  ('0797675278', '2026-11-11', '07:44', '16:14', 7.5, 0, null, '2026-11-11 17:30:00+07'),
  ('0797675278', '2026-11-12', '07:27', '16:27', 8, 0, null, '2026-11-12 17:30:00+07'),
  ('0797675278', '2026-11-13', '07:43', '16:43', 8, 0, null, '2026-11-13 17:30:00+07'),
  ('0797675278', '2026-11-14', '07:32', '16:32', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0797675278', '2026-11-16', '07:48', '16:18', 7.5, 0, null, '2026-11-16 17:30:00+07'),
  ('0797675278', '2026-11-17', '07:23', '17:53', 8, 1.5, null, '2026-11-17 17:30:00+07'),
  ('0797675278', '2026-11-18', '07:29', '16:29', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0797675278', '2026-11-19', '07:23', '16:23', 8, 0, null, '2026-11-19 17:30:00+07'),
  ('0797675278', '2026-11-20', '07:41', '16:41', 8, 0, null, '2026-11-20 17:30:00+07'),
  ('0797675278', '2026-11-21', '07:30', '16:30', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0797675278', '2026-11-23', '07:23', '16:23', 8, 0, null, '2026-11-23 17:30:00+07'),
  ('0797675278', '2026-11-24', '07:43', '16:43', 8, 0, null, '2026-11-24 17:30:00+07'),
  ('0797675278', '2026-11-25', '07:30', '16:30', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0797675278', '2026-11-26', '07:24', '16:24', 8, 0, null, '2026-11-26 17:30:00+07'),
  ('0797675278', '2026-11-27', '07:40', '16:40', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0797675278', '2026-11-28', null, null, 0, 0, 'unpaid', '2026-11-28 17:30:00+07'),
  ('0797675278', '2026-11-30', '07:29', '16:29', 8, 0, null, '2026-11-30 17:30:00+07'),
  ('0797675278', '2026-12-01', '07:35', '16:35', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0797675278', '2026-12-02', '07:23', '16:23', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0797675278', '2026-12-03', '07:48', '16:48', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0797675278', '2026-12-04', '07:28', '16:28', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0797675278', '2026-12-05', '07:30', '15:30', 7, 0, null, '2026-12-05 17:30:00+07'),
  ('0797675278', '2026-12-07', '07:29', '16:29', 8, 0, null, '2026-12-07 17:30:00+07'),
  ('0797675278', '2026-12-08', '07:27', '16:27', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0797675278', '2026-12-09', '07:30', '16:30', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0797675278', '2026-12-10', '07:48', '16:48', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0797675278', '2026-12-11', '07:32', '16:32', 8, 0, null, '2026-12-11 17:30:00+07'),
  ('0366229062', '2026-11-02', '07:40', '16:40', 8, 0, null, '2026-11-02 17:30:00+07'),
  ('0366229062', '2026-11-03', '07:29', '16:29', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0366229062', '2026-11-04', '07:45', '16:45', 8, 0, null, '2026-11-04 17:30:00+07'),
  ('0366229062', '2026-11-05', '07:47', '15:17', 6.5, 0, null, '2026-11-05 17:30:00+07'),
  ('0366229062', '2026-11-06', '07:38', '16:38', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0366229062', '2026-11-07', '07:47', '16:17', 7.5, 0, null, '2026-11-07 17:30:00+07'),
  ('0366229062', '2026-11-09', '07:45', '16:45', 8, 0, null, '2026-11-09 17:30:00+07'),
  ('0366229062', '2026-11-10', '07:25', '16:25', 8, 0, null, '2026-11-10 17:30:00+07'),
  ('0366229062', '2026-11-11', '07:38', '16:38', 8, 0, null, '2026-11-11 17:30:00+07'),
  ('0366229062', '2026-11-12', '07:24', '16:24', 8, 0, null, '2026-11-12 17:30:00+07'),
  ('0366229062', '2026-11-13', '07:39', '17:09', 8, 0.5, null, '2026-11-13 17:30:00+07'),
  ('0366229062', '2026-11-14', '07:24', '16:24', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0366229062', '2026-11-16', '07:22', '16:22', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0366229062', '2026-11-17', '07:42', '16:42', 8, 0, null, '2026-11-17 17:30:00+07'),
  ('0366229062', '2026-11-18', '07:27', '16:27', 8, 0, null, '2026-11-18 17:30:00+07'),
  ('0366229062', '2026-11-19', '07:48', '17:48', 8, 1, null, '2026-11-19 17:30:00+07'),
  ('0366229062', '2026-11-20', '07:31', '15:31', 7, 0, null, '2026-11-20 17:30:00+07'),
  ('0366229062', '2026-11-21', '07:37', '18:07', 8, 1.5, null, '2026-11-21 17:30:00+07'),
  ('0366229062', '2026-11-23', null, null, 0, 0, 'unpaid', '2026-11-23 17:30:00+07'),
  ('0366229062', '2026-11-24', '07:22', '16:22', 8, 0, null, '2026-11-24 17:30:00+07'),
  ('0366229062', '2026-11-25', null, null, 0, 0, 'unpaid', '2026-11-25 17:30:00+07'),
  ('0366229062', '2026-11-26', '07:45', '16:15', 7.5, 0, null, '2026-11-26 17:30:00+07'),
  ('0366229062', '2026-11-27', '07:22', '16:22', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0366229062', '2026-11-28', '07:32', '17:32', 8, 1, null, '2026-11-28 17:30:00+07'),
  ('0366229062', '2026-11-30', '07:33', '15:33', 7, 0, null, '2026-11-30 17:30:00+07'),
  ('0366229062', '2026-12-01', '07:28', '16:28', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0366229062', '2026-12-02', '07:35', '18:35', 8, 2, null, '2026-12-02 17:30:00+07'),
  ('0366229062', '2026-12-03', '07:41', '16:41', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0366229062', '2026-12-04', '07:46', '16:46', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0366229062', '2026-12-05', null, null, 0, 0, 'leave', '2026-12-05 17:30:00+07'),
  ('0366229062', '2026-12-07', '07:32', '18:02', 8, 1.5, null, '2026-12-07 17:30:00+07'),
  ('0366229062', '2026-12-08', '07:38', '16:08', 7.5, 0, null, '2026-12-08 17:30:00+07'),
  ('0366229062', '2026-12-09', '07:43', '16:43', 8, 0, null, '2026-12-09 17:30:00+07'),
  ('0366229062', '2026-12-10', '07:40', '16:40', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0366229062', '2026-12-11', '07:47', '16:47', 8, 0, null, '2026-12-11 17:30:00+07'),
  ('0397530579', '2026-11-02', '07:23', '15:23', 7, 0, null, '2026-11-02 17:30:00+07'),
  ('0397530579', '2026-11-03', '07:28', '16:28', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0397530579', '2026-11-04', '07:46', '15:46', 7, 0, null, '2026-11-04 17:30:00+07'),
  ('0397530579', '2026-11-05', '07:28', '16:28', 8, 0, null, '2026-11-05 17:30:00+07'),
  ('0397530579', '2026-11-06', '07:24', '15:24', 7, 0, null, '2026-11-06 17:30:00+07'),
  ('0397530579', '2026-11-07', '07:39', '19:09', 8, 2.5, null, '2026-11-07 17:30:00+07'),
  ('0397530579', '2026-11-09', '07:26', '16:26', 8, 0, null, '2026-11-09 17:30:00+07'),
  ('0397530579', '2026-11-10', '07:27', '16:27', 8, 0, null, '2026-11-10 17:30:00+07'),
  ('0397530579', '2026-11-11', '07:27', '16:27', 8, 0, null, '2026-11-11 17:30:00+07'),
  ('0397530579', '2026-11-12', '07:32', '16:32', 8, 0, null, '2026-11-12 17:30:00+07')
) v(p, d, i, o, h, t, a, c) join employees e on e.phone = v.p;
insert into attendance (employee_id, work_date, time_in, time_out, hours, overtime_hours, absence, created_at) select e.id, v.d::date, v.i::time, v.o::time, v.h, v.t, v.a::absence_kind, v.c::timestamptz from (values
  ('0397530579', '2026-11-13', '07:34', '16:34', 8, 0, null, '2026-11-13 17:30:00+07'),
  ('0397530579', '2026-11-14', '07:48', '16:48', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0397530579', '2026-11-16', '07:43', '16:43', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0397530579', '2026-11-17', '07:24', '16:54', 8, 0.5, null, '2026-11-17 17:30:00+07'),
  ('0397530579', '2026-11-18', '07:22', '14:52', 6.5, 0, null, '2026-11-18 17:30:00+07'),
  ('0397530579', '2026-11-19', '07:42', '19:12', 8, 2.5, null, '2026-11-19 17:30:00+07'),
  ('0397530579', '2026-11-20', '07:43', '18:13', 8, 1.5, null, '2026-11-20 17:30:00+07'),
  ('0397530579', '2026-11-21', '07:28', '16:28', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0397530579', '2026-11-23', '07:34', '17:34', 8, 1, null, '2026-11-23 17:30:00+07'),
  ('0397530579', '2026-11-24', '07:41', '16:41', 8, 0, null, '2026-11-24 17:30:00+07'),
  ('0397530579', '2026-11-25', '07:34', '16:34', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0397530579', '2026-11-26', '07:44', '16:44', 8, 0, null, '2026-11-26 17:30:00+07'),
  ('0397530579', '2026-11-27', '07:47', '16:47', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0397530579', '2026-11-28', '07:33', '15:33', 7, 0, null, '2026-11-28 17:30:00+07'),
  ('0397530579', '2026-11-30', '07:40', '19:10', 8, 2.5, null, '2026-11-30 17:30:00+07'),
  ('0397530579', '2026-12-01', '07:24', '15:54', 7.5, 0, null, '2026-12-01 17:30:00+07'),
  ('0397530579', '2026-12-02', '07:34', '15:34', 7, 0, null, '2026-12-02 17:30:00+07'),
  ('0397530579', '2026-12-03', '07:31', '16:31', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0397530579', '2026-12-04', '07:35', '16:35', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0397530579', '2026-12-05', '07:40', '17:40', 8, 1, null, '2026-12-05 17:30:00+07'),
  ('0397530579', '2026-12-07', '07:26', '16:26', 8, 0, null, '2026-12-07 17:30:00+07'),
  ('0397530579', '2026-12-08', '07:28', '16:28', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0397530579', '2026-12-09', '07:30', '19:00', 8, 2.5, null, '2026-12-09 17:30:00+07'),
  ('0397530579', '2026-12-10', '07:23', '16:23', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0397530579', '2026-12-11', '07:26', '15:56', 7.5, 0, null, '2026-12-11 17:30:00+07'),
  ('0944169241', '2026-11-02', '07:36', '18:06', 8, 1.5, null, '2026-11-02 17:30:00+07'),
  ('0944169241', '2026-11-03', '07:48', '16:48', 8, 0, null, '2026-11-03 17:30:00+07'),
  ('0944169241', '2026-11-04', '07:48', '16:48', 8, 0, null, '2026-11-04 17:30:00+07'),
  ('0944169241', '2026-11-05', '07:44', '15:14', 6.5, 0, null, '2026-11-05 17:30:00+07'),
  ('0944169241', '2026-11-06', '07:46', '16:46', 8, 0, null, '2026-11-06 17:30:00+07'),
  ('0944169241', '2026-11-07', '07:37', '17:37', 8, 1, null, '2026-11-07 17:30:00+07'),
  ('0944169241', '2026-11-09', '07:32', '16:02', 7.5, 0, null, '2026-11-09 17:30:00+07'),
  ('0944169241', '2026-11-10', '07:37', '16:07', 7.5, 0, null, '2026-11-10 17:30:00+07'),
  ('0944169241', '2026-11-11', '07:41', '16:41', 8, 0, null, '2026-11-11 17:30:00+07'),
  ('0944169241', '2026-11-12', '07:39', '16:39', 8, 0, null, '2026-11-12 17:30:00+07'),
  ('0944169241', '2026-11-13', '07:33', '16:33', 8, 0, null, '2026-11-13 17:30:00+07'),
  ('0944169241', '2026-11-14', '07:34', '16:34', 8, 0, null, '2026-11-14 17:30:00+07'),
  ('0944169241', '2026-11-16', '07:30', '16:30', 8, 0, null, '2026-11-16 17:30:00+07'),
  ('0944169241', '2026-11-17', '07:39', '16:39', 8, 0, null, '2026-11-17 17:30:00+07'),
  ('0944169241', '2026-11-18', '07:40', '15:10', 6.5, 0, null, '2026-11-18 17:30:00+07'),
  ('0944169241', '2026-11-19', '07:46', '16:46', 8, 0, null, '2026-11-19 17:30:00+07'),
  ('0944169241', '2026-11-20', '07:27', '15:57', 7.5, 0, null, '2026-11-20 17:30:00+07'),
  ('0944169241', '2026-11-21', '07:38', '16:38', 8, 0, null, '2026-11-21 17:30:00+07'),
  ('0944169241', '2026-11-23', '07:29', '16:59', 8, 0.5, null, '2026-11-23 17:30:00+07'),
  ('0944169241', '2026-11-24', '07:39', '16:39', 8, 0, null, '2026-11-24 17:30:00+07'),
  ('0944169241', '2026-11-25', '07:24', '16:24', 8, 0, null, '2026-11-25 17:30:00+07'),
  ('0944169241', '2026-11-26', '07:36', '16:36', 8, 0, null, '2026-11-26 17:30:00+07'),
  ('0944169241', '2026-11-27', '07:28', '16:28', 8, 0, null, '2026-11-27 17:30:00+07'),
  ('0944169241', '2026-11-28', '07:24', '16:24', 8, 0, null, '2026-11-28 17:30:00+07'),
  ('0944169241', '2026-11-30', '07:47', '16:47', 8, 0, null, '2026-11-30 17:30:00+07'),
  ('0944169241', '2026-12-01', '07:38', '16:38', 8, 0, null, '2026-12-01 17:30:00+07'),
  ('0944169241', '2026-12-02', '07:33', '16:33', 8, 0, null, '2026-12-02 17:30:00+07'),
  ('0944169241', '2026-12-03', '07:33', '16:33', 8, 0, null, '2026-12-03 17:30:00+07'),
  ('0944169241', '2026-12-04', '07:28', '16:28', 8, 0, null, '2026-12-04 17:30:00+07'),
  ('0944169241', '2026-12-05', '07:43', '18:13', 8, 1.5, null, '2026-12-05 17:30:00+07'),
  ('0944169241', '2026-12-07', '07:40', '16:10', 7.5, 0, null, '2026-12-07 17:30:00+07'),
  ('0944169241', '2026-12-08', '07:34', '16:34', 8, 0, null, '2026-12-08 17:30:00+07'),
  ('0944169241', '2026-12-09', '07:30', '17:00', 8, 0.5, null, '2026-12-09 17:30:00+07'),
  ('0944169241', '2026-12-10', '07:27', '16:27', 8, 0, null, '2026-12-10 17:30:00+07'),
  ('0944169241', '2026-12-11', '07:29', '16:29', 8, 0, null, '2026-12-11 17:30:00+07')
) v(p, d, i, o, h, t, a, c) join employees e on e.phone = v.p;
select set_config('app.user_id', 'f7c1209d-4078-5527-9496-19745dbe070c', true);

-- Phiếu bó và lượt quét
insert into bundles (order_id, bundle_no, code, size, quantity) select o.id, v.n, 'x', v.s, v.q from (values
  ('LSX-2610-007', 1, 'L', 21),
  ('LSX-2610-007', 2, 'M', 27),
  ('LSX-2610-007', 3, 'L', 28),
  ('LSX-2610-007', 4, 'L', 22),
  ('LSX-2610-007', 5, 'M', 21),
  ('LSX-2610-007', 6, 'XL', 25),
  ('LSX-2610-007', 7, 'L', 29),
  ('LSX-2610-007', 8, 'L', 20),
  ('LSX-2610-007', 9, 'S', 22),
  ('LSX-2610-007', 10, 'XL', 28),
  ('LSX-2610-007', 11, 'L', 29),
  ('LSX-2610-007', 12, 'XL', 20),
  ('LSX-2610-007', 13, 'L', 28),
  ('LSX-2610-007', 14, 'S', 2),
  ('LSX-2610-008', 1, 'S', 27),
  ('LSX-2610-008', 2, 'M', 21),
  ('LSX-2610-008', 3, 'S', 25),
  ('LSX-2610-008', 4, 'L', 27),
  ('LSX-2610-008', 5, 'M', 22),
  ('LSX-2610-008', 6, 'XL', 23),
  ('LSX-2610-008', 7, 'L', 23),
  ('LSX-2610-008', 8, 'S', 25),
  ('LSX-2610-008', 9, 'S', 30),
  ('LSX-2610-008', 10, 'L', 21),
  ('LSX-2610-008', 11, 'L', 30),
  ('LSX-2610-008', 12, 'L', 20),
  ('LSX-2610-008', 13, 'S', 22),
  ('LSX-2610-008', 14, 'S', 11),
  ('LSX-2611-003', 1, 'S', 24),
  ('LSX-2611-003', 2, 'M', 29),
  ('LSX-2611-003', 3, 'L', 21),
  ('LSX-2611-003', 4, 'L', 21),
  ('LSX-2611-003', 5, 'M', 26),
  ('LSX-2611-003', 6, 'M', 23),
  ('LSX-2611-003', 7, 'M', 28),
  ('LSX-2611-003', 8, 'L', 29),
  ('LSX-2611-003', 9, 'M', 21),
  ('LSX-2611-003', 10, 'XL', 22),
  ('LSX-2611-003', 11, 'M', 22),
  ('LSX-2611-003', 12, 'L', 25),
  ('LSX-2611-003', 13, 'S', 25),
  ('LSX-2611-003', 14, 'S', 21),
  ('LSX-2611-003', 15, 'S', 12),
  ('LSX-2610-001', 1, 'M', 24),
  ('LSX-2610-001', 2, 'XL', 29),
  ('LSX-2610-001', 3, 'XL', 11)) v(c, n, s, q) join production_orders o on o.code = v.c;
insert into bundle_scans (bundle_id, zone_id, employee_id, defect_quantity, scan_date, scanned_at) select b.id, z.id, e.id, v.f, v.d::date, (v.d || ' 15:00:00+07')::timestamptz from (values
  ('LSX-2610-007', 1, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 1, 'sew', '0974473975', 0, '2026-11-03'),
  ('LSX-2610-007', 1, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 1, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 2, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 2, 'sew', '0378592716', 0, '2026-11-03'),
  ('LSX-2610-007', 2, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 2, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 3, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 3, 'sew', '0385300254', 0, '2026-11-03'),
  ('LSX-2610-007', 3, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 3, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 4, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 4, 'sew', '0378592716', 0, '2026-11-03'),
  ('LSX-2610-007', 4, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 4, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 5, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 5, 'sew', '0947711429', 0, '2026-11-03'),
  ('LSX-2610-007', 5, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 5, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 6, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 6, 'sew', '0395225634', 1, '2026-11-03'),
  ('LSX-2610-007', 6, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 6, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 7, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 7, 'sew', '0974473975', 0, '2026-11-03'),
  ('LSX-2610-007', 7, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 7, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 8, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 8, 'sew', '0395225634', 0, '2026-11-03'),
  ('LSX-2610-007', 8, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 8, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 9, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 9, 'sew', '0818461787', 0, '2026-11-03'),
  ('LSX-2610-007', 9, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 9, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 10, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 10, 'sew', '0324034745', 0, '2026-11-03'),
  ('LSX-2610-007', 10, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 10, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 11, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 11, 'sew', '0947711429', 0, '2026-11-03'),
  ('LSX-2610-007', 11, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 11, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 12, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 12, 'sew', '0972266151', 0, '2026-11-03'),
  ('LSX-2610-007', 12, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 12, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 13, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 13, 'sew', '0385300254', 0, '2026-11-03'),
  ('LSX-2610-007', 13, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 13, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-007', 14, 'cut', null, 0, '2026-11-02'),
  ('LSX-2610-007', 14, 'sew', '0974473975', 0, '2026-11-03'),
  ('LSX-2610-007', 14, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-007', 14, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 1, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 1, 'sew', '0885404174', 0, '2026-11-03'),
  ('LSX-2610-008', 1, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 1, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 2, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 2, 'sew', '0972266151', 1, '2026-11-03'),
  ('LSX-2610-008', 2, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 2, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 3, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 3, 'sew', '0324034745', 0, '2026-11-02'),
  ('LSX-2610-008', 3, 'iron', null, 0, '2026-11-03'),
  ('LSX-2610-008', 3, 'pack', null, 0, '2026-11-04'),
  ('LSX-2610-008', 4, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 4, 'sew', '0371181271', 0, '2026-11-03'),
  ('LSX-2610-008', 4, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 4, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 5, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 5, 'sew', '0378592716', 0, '2026-11-03'),
  ('LSX-2610-008', 5, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 5, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 6, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 6, 'sew', '0818461787', 0, '2026-11-03'),
  ('LSX-2610-008', 6, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 6, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 7, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 7, 'sew', '0371181271', 1, '2026-11-03'),
  ('LSX-2610-008', 7, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 7, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 8, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 8, 'sew', '0932597534', 0, '2026-11-03'),
  ('LSX-2610-008', 8, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 8, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 9, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 9, 'sew', '0378592716', 1, '2026-11-03'),
  ('LSX-2610-008', 9, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 9, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 10, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 10, 'sew', '0320992660', 0, '2026-11-03'),
  ('LSX-2610-008', 10, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 10, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 11, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 11, 'sew', '0371181271', 1, '2026-11-02'),
  ('LSX-2610-008', 11, 'iron', null, 0, '2026-11-03'),
  ('LSX-2610-008', 11, 'pack', null, 0, '2026-11-04'),
  ('LSX-2610-008', 12, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 12, 'sew', '0972266151', 0, '2026-11-03'),
  ('LSX-2610-008', 12, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 12, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-008', 13, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 13, 'sew', '0378592716', 0, '2026-11-02'),
  ('LSX-2610-008', 13, 'iron', null, 0, '2026-11-03'),
  ('LSX-2610-008', 13, 'pack', null, 0, '2026-11-04'),
  ('LSX-2610-008', 14, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-008', 14, 'sew', '0376244306', 1, '2026-11-03'),
  ('LSX-2610-008', 14, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-008', 14, 'pack', null, 0, '2026-11-05'),
  ('LSX-2611-003', 1, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 1, 'sew', '0371181271', 1, '2026-11-05'),
  ('LSX-2611-003', 1, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 1, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 2, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 2, 'sew', '0395225634', 1, '2026-11-05'),
  ('LSX-2611-003', 2, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 2, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 3, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 3, 'sew', '0785181924', 1, '2026-11-05'),
  ('LSX-2611-003', 3, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 3, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 4, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 4, 'sew', '0395225634', 0, '2026-11-05'),
  ('LSX-2611-003', 4, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 4, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 5, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 5, 'sew', '0356402984', 0, '2026-11-05'),
  ('LSX-2611-003', 5, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 5, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 6, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 6, 'sew', '0932597534', 0, '2026-11-05'),
  ('LSX-2611-003', 6, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 6, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 7, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 7, 'sew', '0378592716', 0, '2026-11-05'),
  ('LSX-2611-003', 7, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 7, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 8, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 8, 'sew', '0320992660', 0, '2026-11-05'),
  ('LSX-2611-003', 8, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 8, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 9, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 9, 'sew', '0320992660', 1, '2026-11-05'),
  ('LSX-2611-003', 9, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 9, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 10, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 10, 'sew', '0378592716', 0, '2026-11-05'),
  ('LSX-2611-003', 10, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 10, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 11, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 11, 'sew', '0785181924', 0, '2026-11-05'),
  ('LSX-2611-003', 11, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 11, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 12, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 12, 'sew', '0932597534', 0, '2026-11-05'),
  ('LSX-2611-003', 12, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 12, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 13, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 13, 'sew', '0320992660', 0, '2026-11-05'),
  ('LSX-2611-003', 13, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 13, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 14, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 14, 'sew', '0707562159', 0, '2026-11-05'),
  ('LSX-2611-003', 14, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 14, 'pack', null, 0, '2026-11-07'),
  ('LSX-2611-003', 15, 'cut', null, 0, '2026-11-04'),
  ('LSX-2611-003', 15, 'sew', '0785181924', 1, '2026-11-05'),
  ('LSX-2611-003', 15, 'iron', null, 0, '2026-11-06'),
  ('LSX-2611-003', 15, 'pack', null, 0, '2026-11-07'),
  ('LSX-2610-001', 1, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-001', 1, 'sew', '0914772607', 1, '2026-11-03'),
  ('LSX-2610-001', 1, 'iron', null, 0, '2026-11-04'),
  ('LSX-2610-001', 1, 'pack', null, 0, '2026-11-05'),
  ('LSX-2610-001', 2, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-001', 2, 'sew', '0914772607', 1, '2026-11-02'),
  ('LSX-2610-001', 2, 'iron', null, 0, '2026-11-03'),
  ('LSX-2610-001', 2, 'pack', null, 0, '2026-11-04'),
  ('LSX-2610-001', 3, 'cut', null, 0, '2026-10-31'),
  ('LSX-2610-001', 3, 'sew', '0914772607', 1, '2026-11-02'),
  ('LSX-2610-001', 3, 'iron', null, 0, '2026-11-03'),
  ('LSX-2610-001', 3, 'pack', null, 0, '2026-11-04')
) v(c, n, z, p, f, d) join production_orders o on o.code = v.c join bundles b on b.order_id = o.id and b.bundle_no = v.n join zones z on z.code = v.z left join employees e on e.phone = v.p;
select set_config('app.user_id', '8f23da57-b4ce-54df-bf4f-e611c1242bef', true);

-- Kỳ lương: tháng 11 tính xong rồi chốt, tháng 12 còn mở
insert into payroll_periods (month) values ('2026-11-01'), ('2026-12-01');
insert into payroll_items (period_id, employee_id, piece_amount, hourly_amount)
select p.id, x.emp, round(sum(x.piece)), round(sum(x.hourly))
from payroll_periods p
join (
  select employee_id emp, date_trunc('month', log_date)::date m, quantity * unit_rate piece, 0 hourly from production_logs where employee_id is not null
  union all
  select employee_id, date_trunc('month', work_date)::date, 0, (hours + overtime_hours * overtime_factor) * hourly_rate from attendance
) x on x.m = p.month
group by p.id, x.emp;
update payroll_items i set bonus = v.b, penalty = v.p, advance = v.a, note = v.n from (values
  ('0338189679', '2026-11-01', 0, 100000, 0, 'Phạt làm hỏng hàng'),
  ('0919347629', '2026-11-01', 400000, 0, 0, 'Thưởng chuyên cần'),
  ('0919347629', '2026-12-01', 0, 0, 1500000, 'Ứng lương'),
  ('0885404174', '2026-12-01', 0, 80000, 0, 'Phạt làm hỏng hàng'),
  ('0916985427', '2026-11-01', 0, 0, 500000, 'Ứng lương'),
  ('0932597534', '2026-11-01', 0, 0, 2000000, 'Ứng lương'),
  ('0947711429', '2026-11-01', 600000, 0, 0, 'Thưởng chuyên cần'),
  ('0905132337', '2026-11-01', 0, 80000, 0, 'Phạt làm hỏng hàng'),
  ('0978165008', '2026-12-01', 0, 0, 1500000, 'Ứng lương'),
  ('0889389909', '2026-11-01', 0, 0, 500000, 'Ứng lương'),
  ('0818461787', '2026-11-01', 0, 100000, 0, 'Phạt làm hỏng hàng'),
  ('0771336451', '2026-11-01', 0, 100000, 1000000, 'Phạt làm hỏng hàng'),
  ('0859087360', '2026-12-01', 0, 0, 1500000, 'Ứng lương'),
  ('0376244306', '2026-11-01', 0, 0, 1500000, 'Ứng lương'),
  ('0385300254', '2026-11-01', 400000, 0, 500000, 'Thưởng chuyên cần'),
  ('0853557158', '2026-12-01', 0, 0, 500000, 'Ứng lương'),
  ('0395225634', '2026-12-01', 0, 0, 2000000, 'Ứng lương'),
  ('0855731584', '2026-11-01', 0, 0, 800000, 'Ứng lương'),
  ('0329906585', '2026-11-01', 400000, 0, 0, 'Thưởng chuyên cần'),
  ('0378592716', '2026-12-01', 0, 50000, 0, 'Phạt làm hỏng hàng'),
  ('0781359828', '2026-11-01', 300000, 0, 0, 'Thưởng chuyên cần'),
  ('0762313084', '2026-11-01', 0, 0, 800000, 'Ứng lương'),
  ('0382870221', '2026-12-01', 0, 50000, 0, 'Phạt làm hỏng hàng'),
  ('0839401699', '2026-12-01', 0, 0, 2000000, 'Ứng lương'),
  ('0388415514', '2026-12-01', 0, 0, 2000000, 'Ứng lương'),
  ('0797675278', '2026-11-01', 0, 50000, 0, 'Phạt làm hỏng hàng'),
  ('0797675278', '2026-12-01', 0, 80000, 0, 'Phạt làm hỏng hàng'),
  ('0366229062', '2026-12-01', 0, 80000, 0, 'Phạt làm hỏng hàng'),
  ('0397530579', '2026-11-01', 0, 0, 800000, 'Ứng lương')
) v(ph, m, b, p, a, n) join employees e on e.phone = v.ph join payroll_periods pp on pp.month = v.m::date where i.employee_id = e.id and i.period_id = pp.id;
select set_config('app.user_id', 'fab0418f-8958-50e7-999e-cee8582f2db6', true);
update payroll_periods set status = 'closed' where month = '2026-11-01';
-- Bỏ nhật ký thao tác sinh ra do nạp dữ liệu mẫu (tất cả mang cùng một thời điểm)
delete from audit_logs;
commit;
