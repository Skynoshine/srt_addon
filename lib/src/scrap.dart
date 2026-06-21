
import 'package:scraper/scraper.dart';
import 'package:str_addon/src/server.dart';

class ScrapRedeTorrent {
  final scrp = Scraper();
  String get url => 'https://redetorrent.com/';

  Future<String?> get() async {
    final doc = await scrp.getDocument(url: url);

    final r = scrp.querySelector(doc: doc, query: '.capa_lista');
    await LocalServer().connect();
    return r;
  }
}
