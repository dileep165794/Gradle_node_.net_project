const test = require('node:test');
const assert = require('node:assert');
const fs = require('fs');
test('dist exists after build', () => assert.ok(fs.existsSync(__dirname + '/dist/server.js')));
