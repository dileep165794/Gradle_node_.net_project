// Minimal "build": copies src -> dist and writes a build marker. Fails if no src.
const fs = require('fs');
const path = require('path');
const src = path.join(__dirname, 'src');
const dist = path.join(__dirname, 'dist');
if (!fs.existsSync(src)) { console.error('src/ missing'); process.exit(1); }
fs.rmSync(dist, { recursive: true, force: true });
fs.mkdirSync(dist, { recursive: true });
for (const f of fs.readdirSync(src)) fs.copyFileSync(path.join(src, f), path.join(dist, f));
fs.writeFileSync(path.join(dist, 'BUILD_INFO.txt'), `built ${new Date().toISOString()} node ${process.version}\n`);
console.log('nodeservice build OK -> dist/ (' + fs.readdirSync(dist).join(', ') + ')');
