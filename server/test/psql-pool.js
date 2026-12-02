// Pool giả cho kiểm thử: mỗi connect() mở một phiên psql riêng, nên chạy được khi không cài được gói pg.
// Chỉ dùng trong test. Máy chủ thật dùng gói pg (xem src/index.js).
import { spawn } from 'node:child_process';

const literal = v => {
  if (v === null || v === undefined) return 'null';
  if (typeof v === 'number' || typeof v === 'boolean') return String(v);
  if (Array.isArray(v)) return `array[${v.map(literal).join(', ')}]`;
  const text = typeof v === 'object' ? JSON.stringify(v) : String(v);
  return `'${text.replace(/'/g, "''")}'`;
};
const inline = (text, values = []) => text.replace(/\$(\d+)/g, (_, n) => literal(values[Number(n) - 1]));

export function createPsqlPool({ database, host = '/tmp', port = 5546, user = 'pgt' }) {
  return {
    async connect() {
      const proc = spawn('psql', ['-X', '-q', '-A', '-t', '-h', host, '-p', String(port), '-U', user, '-d', database, '-v', 'VERBOSITY=verbose'],
        { env: { ...process.env, PGOPTIONS: '-c client_min_messages=warning' } });
      let out = '', err = '', waiter = null;
      const check = () => {
        if (waiter && out.includes('@@END@@\n') && err.includes('@@END@@\n')) { const w = waiter; waiter = null; w(); }
      };
      proc.stdout.on('data', d => { out += d; check(); });
      proc.stderr.on('data', d => { err += d; check(); });
      return {
        query(text, values) {
          return new Promise((resolve, reject) => {
            out = ''; err = '';
            waiter = () => {
              const failure = /ERROR:\s+([0-9A-Z]{5}):\s+(.*)/.exec(err);
              if (failure) return reject(Object.assign(new Error(failure[2]), { code: failure[1] }));
              const lines = out.split('\n').filter(l => l && l !== '@@END@@');
              resolve({ rows: lines.map(l => { try { return { r: JSON.parse(l) }; } catch { return { r: l }; } }) });
            };
            proc.stdin.write(`${inline(text, values)};\n\\echo @@END@@\n\\warn @@END@@\n`);
          });
        },
        release() { proc.stdin.end(); },
      };
    },
  };
}
