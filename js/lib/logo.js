// Logo QLXM: kim và chỉ. Kim theo màu chữ, sợi chỉ theo màu nhấn của giao diện.
export const logoSvg = (size = 28) =>
  `<svg class="logo" viewBox="0 0 64 64" width="${size}" height="${size}" fill="none" aria-hidden="true">` +
  '<path d="M12 52 L48 12" stroke="currentColor" stroke-width="4" stroke-linecap="round"/>' +
  '<ellipse cx="46" cy="14" rx="2.2" ry="5" transform="rotate(42 46 14)" fill="var(--panel, #fff)" stroke="currentColor" stroke-width="2"/>' +
  '<path d="M44 17 C60 22 60 46 38 46 C22 46 20 32 30 30" stroke="var(--accent)" stroke-width="4" stroke-linecap="round"/></svg>';
