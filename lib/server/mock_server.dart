import 'dart:convert';
import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart';
import 'package:shelf_router/shelf_router.dart';

Future<HttpServer> startMockServer() async {
  final router = Router();

  router.post('/login', (Request request) async {
    final payload = jsonDecode(await request.readAsString());

    if (payload['email'] == 'test@test.com' &&
        payload['password'] == '123456') {
      return Response.ok(jsonEncode('mock.jwt.token.here'));
    }

    return Response(401, body: 'Unauthorized');
  });

  router.post('/register', (Request request) async {
    return Response.ok(jsonEncode('mock.jwt.token.register'));
  });

  final handler = const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router);

  final server = await serve(handler, 'localhost', 8080);
  print('Mock server listening on port ${server.port}');
  return server;
}
