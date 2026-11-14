import 'package:capyscript/api_clients/manga_api_client.dart';
import 'package:capyscript/modules/waka_models/models/config_info/config_info.dart';
import 'package:capyscript/modules/waka_models/models/manga/manga_gallery_view/filters/data/filters/one_of_multiple/one_of_multiple.dart';
import 'package:capyscript/modules/waka_models/models/manga/manga_gallery_view/filters/one_of_multiple/one_of_multiple.dart';
import 'package:http/http.dart' as http;
import 'package:test/test.dart';

import '../helpers/extension_host_helpers.dart';

void main() {
  late ConfigInfo config;
  late MangaApiClient client;

  setUpAll(() {
    config = loadConfig('manga/hitomi');
    client = MangaApiClient(
      code: readScript('manga/hitomi'),
      host: hostFor(config, storage: MemoryExtensionStorage()),
    );
  });

  test('latest pages are distinct numeric galleries with thumbnails', () async {
    final first = await client.getGallery(page: 1, feed: 'latest');
    final second = await client.getGallery(page: 2, feed: 'latest');
    expect(first.length, greaterThan(15));
    expect(first.every((item) => RegExp(r'^\d+$').hasMatch(item.uid)), isTrue);
    expect(first.first.cover, startsWith('https://tn.gold-usergeneratedcontent.net/webpbigtn/'));
    expect(
        second.map((item) => item.uid).toSet().intersection(first.map((item) => item.uid).toSet()),
        isEmpty);
  });

  test('popular feed with a type filter', () async {
    final items = await client.getGallery(
      page: 1,
      feed: 'week',
      filters: [
        FilterDataOneOfMultiple(
          selected: 'manga',
          filter: config.filters.single as GalleryFilterOneOfMultiple,
        ),
      ],
    );
    expect(items, isNotEmpty);
    final concrete = await client.getConcrete(uid: items.first.uid, data: {});
    expect(concrete.tags.first, 'Manga');
  });

  test('free-text search walks the byte index and pages through results', () async {
    final first = await client.getGallery(page: 1, query: 'naruto');
    expect(first, isNotEmpty);
    final concrete = await client.getConcrete(uid: first.first.uid, data: {});
    final description = '${concrete.title} ${concrete.description} ${concrete.tags.join(' ')}'.toLowerCase();
    expect(description, contains('naruto'));
    final second = await client.getGallery(page: 2, query: 'naruto');
    expect(second.map((item) => item.uid).toSet().intersection(first.map((item) => item.uid).toSet()),
        isEmpty);
  });

  test('namespace search and exclusions', () async {
    final items = await client.getGallery(page: 1, query: 'female:glasses -male:yaoi');
    expect(items, isNotEmpty);
    final concrete = await client.getConcrete(uid: items.first.uid, data: {});
    expect(concrete.tags, contains('female:glasses'));
  });

  test('a gallery has one chapter whose pages load with the referer', () async {
    final items = await client.getGallery(page: 1, feed: 'latest');
    final concrete = await client.getConcrete(uid: items.first.uid, data: {});
    expect(concrete.groups.single.elements.single.uid, items.first.uid);
    final pages = await client.getPages(uid: items.first.uid, data: {});
    expect(pages.value, isNotEmpty);
    expect(pages.value.first, matches(RegExp(r'^https://w\d\.gold-usergeneratedcontent\.net/\d+/\d+/[0-9a-f]{64}\.webp$')));
    final headers = await client.getImageHeaders(uid: items.first.uid, data: {});
    final image = await http.get(Uri.parse(pages.value.first), headers: headers);
    expect(image.statusCode, 200);
    expect(image.headers['content-type'], startsWith('image/'));
  });
}
