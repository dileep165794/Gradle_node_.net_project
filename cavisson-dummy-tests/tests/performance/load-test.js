// k6 script. Run by the Performance Test step with tool = k6.
import http from 'k6/http';
import { check } from 'k6';
export default function () {
  const res = http.get(__ENV.TARGET_URL || 'http://localhost:8080/login');
  check(res, { 'status is 200': (r) => r.status === 200 });
}
