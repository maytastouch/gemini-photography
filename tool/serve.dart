import 'dart:io';

/// Lightweight zero-dependency local dev server for the compiled Jaspr web bundle.
///
/// Usage:
///   dart compile js lib/main.client.dart -o web/main.client.dart.js
///   dart run tool/serve.dart [port]
Future<void> main(List<String> args) async {
  final port = args.isNotEmpty ? int.tryParse(args.first) ?? 8080 : 8080;
  final webDir = Directory('web');
  if (!webDir.existsSync()) {
    stderr.writeln('Error: run this command from the project root directory.');
    exit(1);
  }

  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  stdout.writeln('Gemini Photography running at http://localhost:$port');

  await for (final request in server) {
    var reqPath = request.uri.path;
    if (reqPath == '/' || reqPath.isEmpty) {
      reqPath = '/index.html';
    }

    final file = File('${webDir.path}$reqPath');
    final target = file.existsSync() ? file : File('${webDir.path}/index.html');

    request.response.headers.contentType = _contentTypeFor(target.path);
    await target.openRead().pipe(request.response);
  }
}

ContentType _contentTypeFor(String path) {
  if (path.endsWith('.html')) return ContentType.html;
  if (path.endsWith('.js')) return ContentType('application', 'javascript', charset: 'utf-8');
  if (path.endsWith('.css')) return ContentType('text', 'css', charset: 'utf-8');
  if (path.endsWith('.svg')) return ContentType('image', 'svg+xml', charset: 'utf-8');
  if (path.endsWith('.png')) return ContentType('image', 'png');
  if (path.endsWith('.jpg') || path.endsWith('.jpeg')) return ContentType('image', 'jpeg');
  if (path.endsWith('.webp')) return ContentType('image', 'webp');
  if (path.endsWith('.json')) return ContentType.json;
  return ContentType.binary;
}
