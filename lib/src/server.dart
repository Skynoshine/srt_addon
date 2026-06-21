import 'dart:convert';
import 'dart:io';

class LocalServer {
  Future<void> connect() async {
    final server = await HttpServer.bind(InternetAddress.anyIPv4, 8080);

    print('Servidor rodando em http://${server.address.address}:${server.port}');

    await for (final request in server) {
      print(request.method);
      print(request.uri);
      if (request.uri.path == '/manifest.json') {
        request.response.headers.contentType = ContentType.json;

        request.response.write(
          jsonEncode({
            "id": "com.gabrielmello.teste",
            "version": "1.0.0",
            "name": "Meu Addon",
            "description": "Addon de testes",
            "resources": ["stream"],
            "types": ["movie", "series"],
            "idPrefixes": ["tt"],
          }),
        );

        await request.response.close();
        continue;
      }

      request.response.statusCode = HttpStatus.notFound;
      await request.response.close();
    }
  }
}
