import 'package:capyscript/api_clients/manga_api_client.dart';
import 'package:capyscript/modules/waka_models/models/config_info/config_info.dart';
import 'package:capyscript/modules/waka_models/models/manga/manga_concrete_view/manga_concrete_view.dart';
import 'package:capyscript/modules/waka_models/models/manga/manga_gallery_view/manga_gallery_view.dart';
import 'package:test/test.dart';

import '../helpers/extension_host_helpers.dart';

void main() {
  late ConfigInfo config;
  late MangaApiClient client;
  late List<MangaGalleryView> galleryPage1;
  late MangaConcreteView concrete;

  setUpAll(() async {
    config = loadConfig('manga/manga_in_ua');
    client = MangaApiClient(
      code: readScript('manga/manga_in_ua'),
      host: hostFor(config),
    );
    galleryPage1 = await client.getGallery(page: 1, query: '', filters: []);
    concrete = await client.getConcrete(uid: galleryPage1.first.uid, data: {});
  });

  group('getGallery', () {
    test('lists the catalogue with titles and covers', () {
      expect(galleryPage1, isNotEmpty);
      for (final item in galleryPage1) {
        expect(item.uid, startsWith('https://manga.in.ua/'));
        expect(item.title, isNotEmpty);
        expect(item.cover, startsWith('https://manga.in.ua/'));
      }
    });

    test('pages through the catalogue', () async {
      final second = await client.getGallery(page: 2, query: '', filters: []);
      expect(second, isNotEmpty);
      expect(second.first.uid, isNot(galleryPage1.first.uid));
    });

    test('searches by name', () async {
      final results =
          await client.getGallery(page: 1, query: 'Ван Піс', filters: []);
      expect(results, isNotEmpty);
      expect(results.any((item) => item.title.contains('Ван Піс')), isTrue);
    });
  });

  group('getConcrete', () {
    test('reads the title page', () {
      expect(concrete.title, isNotEmpty);
      expect(concrete.cover, startsWith('https://manga.in.ua/'));
      expect(concrete.description, isNotEmpty);
    });

    test('lists chapters grouped by team, newest first', () {
      expect(concrete.groups, isNotEmpty);
      final chapters = concrete.groups.first.elements;
      expect(chapters, isNotEmpty);
      expect(chapters.first.uid, startsWith('https://manga.in.ua/chapters/'));
      if (chapters.length > 1 &&
          chapters.first.number != null &&
          chapters.last.number != null) {
        expect(chapters.first.number!, greaterThan(chapters.last.number!));
      }
    });
  });

  group('getPages', () {
    test('returns the page images of a chapter', () async {
      final pages = await client.getPages(
        uid: concrete.groups.first.elements.last.uid,
        data: {},
      );
      expect(pages.value, isNotEmpty);
      for (final page in pages.value) {
        expect(page, startsWith('https://manga.in.ua/'));
      }
    });
  });

  group('getImageHeaders', () {
    test('sends the site as referer', () async {
      final headers = await client.getImageHeaders(
        uid: galleryPage1.first.uid,
        data: {},
      );
      expect(headers['referer'], equals('https://manga.in.ua/'));
    });
  });
}
