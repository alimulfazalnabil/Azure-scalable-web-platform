const http = require("node:http");

function sendJson(response, statusCode, payload) {
  response.writeHead(statusCode, { "Content-Type": "application/json; charset=utf-8" });
  response.end(JSON.stringify(payload));
}

function requestHandler(request, response) {
  if (request.url === "/health") {
    return sendJson(response, 200, {
      status: "ok",
      uptimeSeconds: Math.floor(process.uptime())
    });
  }

  if (request.url === "/") {
    response.writeHead(200, { "Content-Type": "application/json; charset=utf-8" });
    response.end(
      JSON.stringify({
        application: "azure-scalable-web-platform",
        environment: process.env.NODE_ENV || "development",
        message: "Azure scalable web platform is running"
      })
    );
    return;
  }

  sendJson(response, 404, { error: "Not Found" });
}

function createServer() {
  return http.createServer(requestHandler);
}

function startServer(port = process.env.PORT || 8080) {
  const server = createServer();
  server.listen(port);
  return server;
}

if (require.main === module) {
  startServer();
}

module.exports = {
  createServer,
  requestHandler,
  startServer
};
