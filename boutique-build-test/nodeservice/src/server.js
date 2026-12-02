const http = require('http');
const leftPad = require('left-pad');
const port = process.env.PORT || 7000;
http.createServer((req, res) => {
  res.setHeader('Content-Type', 'application/json');
  res.end(JSON.stringify({ service: 'nodeservice', id: leftPad('42', 6, '0') }));
}).listen(port, () => console.log('nodeservice listening on ' + port));
