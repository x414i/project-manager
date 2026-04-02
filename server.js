const jsonServer = require('json-server');
const server = jsonServer.create();
const router = jsonServer.router('db.json');
const middlewares = jsonServer.defaults();

server.use(middlewares);
server.use(router);

server.listen(3000, () => {
  console.log('🚀 JSON Server يعمل بنجاح على: http://localhost:3000');
  console.log('يمكنك الوصول إلى:');
  console.log('   - Users    → http://localhost:3000/users');
  console.log('   - Projects → http://localhost:3000/projects');
  console.log('   - Logs     → http://localhost:3000/logs');
});