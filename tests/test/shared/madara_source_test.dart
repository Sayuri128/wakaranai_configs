import 'package:capyscript/api_clients/manga_api_client.dart';
import 'package:test/test.dart';

import '../helpers/script_bundle.dart';
import '../helpers/scraper_helpers.dart';

void main() {
  late MangaApiClient client;

  setUpAll(() {
    final String engine = bundleScript(scriptPath('shared/madara_source.capyscript'));
    client = MangaApiClient(code: '''
$engine

class MangaReadEngine extends MadaraEngine {
    override function titleOf(document) {
        return "MangaRead: " + super.titleOf(document);
    }
}

class Extension extends MadaraSource {
    function constructor() {
        super(new MangaReadEngine({"baseUrl": "https://www.mangaread.org"}));
    }
}
''');
  });

  test('an Extension on MadaraSource runs a refined MadaraEngine',
      () async {
    await client.prepare();
    expect(client.interpreter.usesExtensionClass, isTrue);

    final items = await client.getGallery(page: 1);
    expect(items, isNotEmpty);

    final concrete = await client.getConcrete(uid: items.first.uid, data: {});
    expect(concrete.title, startsWith('MangaRead: '));
    expect(concrete.title.length, greaterThan('MangaRead: '.length));

    final chapters = concrete.groups.expand((group) => group.elements).toList();
    expect(chapters, isNotEmpty);
    final pages = await client.getPages(uid: chapters.first.uid, data: {});
    expect(pages.value, isNotEmpty);
  });
}
