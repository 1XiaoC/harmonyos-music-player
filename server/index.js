const fs = require('fs');
const express = require('express')
const { networkInterfaces } = require('os');

function getCurrentTime() {
  const now = new Date();
  const hours = now.getHours();
  const minutes = now.getMinutes();
  const seconds = now.getSeconds();
  return `${hours.toString().padStart(2, '0')}:${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
}

function getLocalIp() {
  const interfaces = networkInterfaces();
  for (const interfaceName in interfaces) {
    const networkInterface = interfaces[interfaceName];
    for (const { address, family, internal } of networkInterface) {
      if (family === 'IPv4' && !internal) {
        return address;
      }
    }
  }
  return null;
}
const ip = getLocalIp();
const port = 3000;

const app = express()
app.use(express.json())
app.use(express.urlencoded({ extended: false }))

app.use('/static', express.static('public'))

app.get('/data/:file', (req, res) => {
  console.log('[' + getCurrentTime() + '] GET /data/' + req.params.file);
  var path = 'data/' + req.params.file + '.json'
  fs.readFile(path, function (error, data) {
    if (error) {
      console.log('fail to read file: ' + path)
    } else {
      res.setHeader("Access-Control-Allow-Origin", "*");
      res.setHeader("Access-Control-Allow-Methods", "PUT,POST,GET,DELETE,OPTIONS");
      res.setHeader("Content-Type", "application/json;charset=utf-8");
      res.end(data.toString().replace(/\/\/127\.0\.0\.1:3000\//g, `//${ip}:${port}/`));
    }
  });
})

app.listen(3000, () => {
  console.log(`server running at http://${ip}:${port}`)
})
