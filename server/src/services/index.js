// Gộp các service thành một đối tượng, dùng chung cho controller và kiểm thử.
import { createAuthService } from './auth.service.js';
import { createUserService } from './user.service.js';
import { createDataService } from './data.service.js';
import { createUploadService } from './upload.service.js';

export function createServices({ db, meta, config, uploadDir, now }) {
  return {
    ...createAuthService({ db, config, now }),
    ...createUserService({ db }),
    ...createDataService({ db, meta }),
    ...createUploadService({ config, uploadDir }),
  };
}
