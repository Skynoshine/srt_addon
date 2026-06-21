import 'dart:convert';
import 'dart:io';

class LocalServer {
  Future<void> connect() async {
    final server = await HttpServer.bind(InternetAddress.anyIPv4, 8080);

    print(
      'Servidor rodando em http://${server.address.address}:${server.port}',
    );

    await for (final request in server) {
      print('${request.method} ${request.uri}');
      print(request.headers);

      final headers = request.response.headers;
      headers.contentType = ContentType.json;
      headers.add('Access-Control-Allow-Origin', '*');
      headers.add('Access-Control-Allow-Methods', 'GET, OPTIONS');
      headers.add(
        'Access-Control-Allow-Headers',
        'Origin, X-Requested-With, Content-Type, Accept',
      );

      if (request.method == 'OPTIONS') {
        request.response.statusCode = HttpStatus.noContent;
        await request.response.close();
        continue;
      }

      switch (request.uri.path) {
        case '/manifest.json':
          request.response.write(
            jsonEncode({
              {
                "id": "com.gabrielmello.teste",
                "version": "1.0.0",
                "name": "Meu Addon",
                "description": "Addon de testes",
                "logo": "https://placehold.co/256x256/png",
                "background": "https://placehold.co/1280x720/png",
                "resources": ["stream"],
                "types": ["movie", "series"],
                "idPrefixes": ["tt"],
                "behaviorHints": {
                  "configurable": false,
                  "configurationRequired": false,
                },
              },
            }),
          );
          break;

        default:
          request.response.statusCode = HttpStatus.notFound;
          request.response.write(jsonEncode({"error": "Not Found"}));
      }

      await request.response.close();
    }
  }
}
