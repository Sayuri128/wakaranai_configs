import 'package:capyscript/api_clients/novel_api_client.dart';
import 'package:capyscript/modules/waka_models/models/config_info/config_info.dart';
import 'package:capyscript/modules/waka_models/models/manga/manga_concrete_view/manga_concrete_view.dart';
import 'package:capyscript/modules/waka_models/models/manga/manga_concrete_view/manga_status.dart';
import 'package:capyscript/modules/waka_models/models/manga/manga_gallery_view/filters/data/filters/one_of_multiple/one_of_multiple.dart';
import 'package:capyscript/modules/waka_models/models/manga/manga_gallery_view/filters/one_of_multiple/one_of_multiple.dart';
import 'package:capyscript/api_clients/source_error.dart';
import 'package:test/test.dart';

import '../helpers/extension_host_helpers.dart';
import '../helpers/script_bundle.dart';
import '../helpers/self_hosted_helpers.dart';

const String extensionDirectory = 'novel/wuxiaworld';
const String martialWorld = 'martial-world';

void main() {
  late ConfigInfo config;
  late NovelApiClient client;
  late MangaConcreteView novel;

  setUpAll(() async {
    silenceInterpreterLogs();
    config = loadConfig(extensionDirectory);
    client = novelClientFor(extensionDirectory);
    novel = await client.getConcrete(uid: martialWorld, data: {});
  });

  group('getGallery', () {
    test('every feed lists novels with covers', () async {
      for (final feed in config.feeds.map((feed) => feed.id)) {
        final items = await client.getGallery(page: 1, feed: feed);
        expect(items.length, 20, reason: feed);
        for (final item in items) {
          expect(item.uid, matches(r'^[a-z0-9-]+$'), reason: feed);
          expect(item.title, isNotEmpty);
          expect(item.cover, startsWith('https://'));
        }
      }
    });

    test('pages follow the cursor without repeating novels', () async {
      final first = await client.getGallery(page: 1, feed: 'popular');
      final second = await client.getGallery(page: 2, feed: 'popular');
      expect(second, isNotEmpty);
      expect(second.map((item) => item.uid).toSet().intersection(first.map((item) => item.uid).toSet()),
          isEmpty);
      final fresh = novelClientFor(extensionDirectory);
      final skipped = await fresh.getGallery(page: 2, feed: 'popular');
      expect(skipped.map((item) => item.uid), second.map((item) => item.uid));
      expect(await client.getGallery(page: 40, feed: 'popular'), isEmpty);
    });

    test('search and the origin filter', () async {
      final results = await client.getGallery(page: 1, query: 'martial world');
      expect(results.map((item) => item.uid), contains(martialWorld));
      final origin = config.filters.firstWhere((filter) => filter.param == 'language')
          as GalleryFilterOneOfMultiple;
      final korean = await client.getGallery(page: 1, filters: [
        FilterDataOneOfMultiple(selected: 'Korean', filter: origin),
      ]);
      expect(korean, isNotEmpty);
      expect(korean.map((item) => item.uid), isNot(contains(martialWorld)));
    });
  });

  group('getConcrete', () {
    test('details come from the API', () {
      expect(novel.title, 'Martial World');
      expect(novel.cover, startsWith('https://'));
      expect(novel.description, isNotEmpty);
      expect(novel.authors, isNotEmpty);
      expect(novel.status, MangaStatus.RELEASED);
      expect(novel.tags, isNotEmpty);
    });

    test('only free chapters are listed, in order', () {
      final chapters = novel.groups.expand((group) => group.elements).toList();
      expect(chapters, isNotEmpty);
      expect(chapters.length, lessThan(500));
      expect(chapters.first.uid, '$martialWorld/mw-chapter-0');
      expect(chapters.first.timestamp, matches(r'^\d{13}$'));
      for (final chapter in chapters) {
        expect(chapter.uid, startsWith('$martialWorld/'));
        expect(chapter.title, isNotEmpty);
      }
    });
  });

  test('getChapterText returns the chapter without comment badges', () async {
    final chapters = novel.groups.expand((group) => group.elements).toList();
    final text = await client.getChapterText(uid: chapters[1].uid, data: {});
    expect(text.html, contains('<p'));
    expect(text.html, isNot(contains('MuiBadge')));
    expect(text.html.length, greaterThan(2000));
  });

  test('a missing novel is reported as not found', () async {
    await expectSourceError(
        () => client.getConcrete(uid: 'no-such-novel-xyz', data: {}), SourceErrorKind.notFound);
  });
}
