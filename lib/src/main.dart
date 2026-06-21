import 'package:str_addon/src/scrap.dart';

void main() async {
  final r = await ScrapRedeTorrent().get();
  print(r);
}