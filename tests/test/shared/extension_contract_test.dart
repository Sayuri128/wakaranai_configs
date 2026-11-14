import 'dart:io';

import 'package:capyscript/api_clients/anime_api_client.dart';
import 'package:capyscript/api_clients/api_client.dart';
import 'package:capyscript/api_clients/audio_api_client.dart';
import 'package:capyscript/api_clients/manga_api_client.dart';
import 'package:capyscript/api_clients/novel_api_client.dart';
import 'package:capyscript/modules/waka_models/models/config_info/config_info.dart';
import 'package:test/test.dart';

import '../helpers/extension_host_helpers.dart';
import '../helpers/script_bundle.dart';
import '../helpers/scraper_helpers.dart';

ApiClient _clientFor(ConfigInfo config, String code) {
  switch (config.type) {
    case ConfigInfoType.MANGA:
      return MangaApiClient(code: code, host: hostFor(config));
    case ConfigInfoType.ANIME:
      return AnimeApiClient(code: code, host: hostFor(config));
    case ConfigInfoType.NOVEL:
      return NovelApiClient(code: code, host: hostFor(config));
    case ConfigInfoType.AUDIO:
      return AudioApiClient(code: code, host: hostFor(config));
  }
}

void main() {
  final Directory root = Directory(scriptPath(''));
  final List<String> extensions = [
    for (final String category in ['manga', 'anime', 'novel', 'audio'])
      if (Directory('${root.path}/$category').existsSync())
        for (final FileSystemEntity entry
            in Directory('${root.path}/$category').listSync()..sort((a, b) => a.path.compareTo(b.path)))
          if (File('${entry.path}/config.json').existsSync())
            '$category/${entry.uri.pathSegments.where((segment) => segment.isNotEmpty).last}',
  ];

  test('finds the extensions', () {
    expect(extensions.length, greaterThan(50));
  });

  for (final String extension in extensions) {
    test('$extension loads under the current interpreter', () async {
      final ConfigInfo config = loadConfig(extension);
      final ApiClient client = _clientFor(
          config, bundleScript(scriptPath('$extension/main.capyscript')));
      await client.prepare();
      if (config.apiVersion < 3) {
        expect(client.interpreter.usesExtensionClass, isFalse,
            reason: 'an Extension class needs "apiVersion": 3');
      }
    });
  }
}
