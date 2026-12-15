// Phân quyền theo Bảng 15 của báo cáo, tính ở máy chủ. Mỗi quy tắc trả về:
//   null                      -> không được phép
//   {}                        -> được phép trên mọi dòng
//   {sql, params, col, val}   -> chỉ trên các dòng thỏa sql (dấu ? là tham số); col/val: giá trị cột bắt buộc khi ghi
// Database vẫn giữ RLS với cùng quy tắc làm lớp chặn cuối. Sửa Bảng 15 thì sửa ở CẢ HAI nơi (xem models/qlxm_schema.sql mục 6).

export const ROLES = ['owner', 'manager', 'storekeeper', 'accountant', 'leader', 'worker'];

const ALL = () => ({});
const roles = (...names) => Object.fromEntries(names.map(n => [n, ALL]));
const ANY = roles(...ROLES);
const KHO_XEM = roles('owner', 'manager', 'storekeeper', 'accountant');
const XEM_SX = { ...roles('owner', 'manager', 'accountant'), leader: u => zone(u), worker: u => mine(u) };

// Phạm vi theo khu của tổ trưởng; theo hồ sơ nhân viên của công nhân
const zone = u => (u.zoneId == null ? null : { sql: 't.zone_id = ?', params: [u.zoneId], col: 'zone_id', val: u.zoneId });
const mine = u => (u.employeeId == null ? null : { sql: 't.employee_id = ?', params: [u.employeeId] });

export const RULES = {
  zones: { read: ANY },
  employees: {
    read: {
      ...roles('owner', 'manager', 'accountant'),
      leader: u => (u.zoneId == null ? null : { sql: '(t.zone_id = ? or t.id = ?)', params: [u.zoneId, u.employeeId ?? -1] }),
      storekeeper: u => (u.employeeId == null ? null : { sql: 't.id = ?', params: [u.employeeId] }),
      worker: u => (u.employeeId == null ? null : { sql: 't.id = ?', params: [u.employeeId] }),
    },
    insert: roles('owner', 'manager'), update: roles('owner', 'manager'), delete: roles('owner'),
  },
  profiles: {
    read: { owner: ALL, ...Object.fromEntries(ROLES.filter(r => r !== 'owner').map(r => [r, u => ({ sql: 't.id = ?', params: [u.id] })])) },
    update: roles('owner'), delete: roles('owner'),   // tạo tài khoản đi qua POST /api/users
  },
  products: { read: ANY, insert: roles('owner', 'manager'), update: roles('owner', 'manager'), delete: roles('owner', 'manager') },
  piece_rates: { read: roles('owner', 'manager', 'accountant'), insert: roles('owner'), delete: roles('owner') },
  hourly_rates: { read: roles('owner', 'manager', 'accountant'), insert: roles('owner'), delete: roles('owner') },
  production_orders: { read: ANY, insert: roles('owner', 'manager'), update: roles('owner', 'manager'), delete: roles('owner', 'manager') },
  suppliers: { read: KHO_XEM, insert: roles('storekeeper'), update: roles('storekeeper') },
  fabrics: { read: KHO_XEM, insert: roles('storekeeper'), update: roles('storekeeper') },
  stock_receipts: { read: KHO_XEM, insert: roles('storekeeper'), update: roles('storekeeper'), delete: roles('storekeeper') },
  stock_receipt_items: { read: KHO_XEM, insert: roles('storekeeper') },
  stock_issues: { read: KHO_XEM, insert: roles('storekeeper'), update: roles('storekeeper'), delete: roles('storekeeper') },
  stock_issue_items: { read: KHO_XEM, insert: roles('storekeeper') },
  stock_adjustments: { read: KHO_XEM, insert: roles('storekeeper') },
  production_logs: {
    read: XEM_SX,
    insert: { leader: zone }, update: { leader: zone }, delete: { leader: zone },
  },
  attendance: {
    read: XEM_SX,
    insert: { manager: ALL, leader: zone }, update: { manager: ALL, leader: zone }, delete: { manager: ALL, leader: zone },
  },
  payroll_periods: {
    read: { ...roles('owner', 'accountant'), worker: () => ({ sql: "t.status = 'closed'", params: [] }), leader: () => ({ sql: "t.status = 'closed'", params: [] }) },
    insert: roles('accountant'), update: roles('owner'),
  },
  payroll_items: {
    read: {
      ...roles('owner', 'accountant'),
      worker: u => (u.employeeId == null ? null : { sql: 't.employee_id = ? and period_is_closed(t.period_id)', params: [u.employeeId] }),
      leader: u => (u.employeeId == null ? null : { sql: 't.employee_id = ? and period_is_closed(t.period_id)', params: [u.employeeId] }),
    },
    insert: roles('accountant'), update: roles('accountant'),
  },
  fabric_norms: { read: KHO_XEM, insert: roles('owner', 'manager'), update: roles('owner', 'manager'), delete: roles('owner', 'manager') },
  accessories: { read: KHO_XEM, insert: roles('storekeeper'), update: roles('storekeeper') },
  accessory_moves: { read: KHO_XEM, insert: roles('storekeeper') },
  bundles: {
    read: roles('owner', 'manager', 'accountant', 'leader'),
    insert: roles('owner', 'manager'), update: roles('owner', 'manager'), delete: roles('owner', 'manager'),
  },
  bundle_scans: {
    read: { ...roles('owner', 'manager', 'accountant'), leader: zone },
    insert: { leader: zone }, delete: { leader: zone },
  },
  audit_logs: { read: roles('owner') },
  // View (security_invoker): máy chủ chặn theo vai trò, RLS của bảng gốc lọc dòng
  v_employees: { read: ANY },
  v_order_status: { read: ANY },
  v_stock_balance: { read: KHO_XEM },
  v_order_fabric_usage: { read: KHO_XEM },
  v_accessory_balance: { read: KHO_XEM },
};

// op: 'read' | 'insert' | 'update' | 'delete'. Trả về quy tắc phạm vi, hoặc null nếu bị cấm.
export function ruleFor(table, op, user) {
  const fn = RULES[table]?.[op]?.[user.role];
  if (!fn) return null;
  const scope = fn(user);
  // Vai trò được đọc nhưng chưa gắn khu/nhân viên để xác định phạm vi: thấy 0 dòng (giống RLS), không phải lỗi.
  // Ghi thì vẫn bị cấm.
  return scope ?? (op === 'read' ? { sql: 'false', params: [] } : null);
}

// Ghi vào cột có phạm vi (zone_id của tổ trưởng) phải khớp giá trị của người dùng.
export function violatesScope(scope, row, { requirePresent }) {
  if (!scope?.col) return false;
  if (!(scope.col in row)) return requirePresent;
  return String(row[scope.col]) !== String(scope.val);
}
