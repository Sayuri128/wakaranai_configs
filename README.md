# Wakaranai Configs

The official extensions for [Wakaranai](https://github.com/Sayuri128/wakaranai), an Android app for manga, anime, novels and audiobooks. Each extension is a `config.json` plus a script written in [Capyscript](https://github.com/Sayuri128/capyscript). The app downloads them from this repository and runs them on the device, so adding or fixing a source doesn't need an app update.

Every extension uses extension API 3 (an `Extension` class on a per-type base class, plus preferences, feeds, pagination and typed errors) and needs **Wakaranai 1.1.0 or newer**. Older app builds keep the revisions they already installed but can't install or update these; update the app from [its releases](https://github.com/Sayuri128/wakaranai/releases/latest).

## Extensions

### Manga

| Extension | Language | Notes |
|---|---|---|
| MangaDex | Multi | Popular and latest feeds; chapter languages and page size in the extension settings; status, demographic and content-rating filters |
| MangaLib | Russian | Requires login; shares the session with HentaiLib and RanobeLib |
| ReManga | Russian | Translation branches; type, status, genre and age filters; paid chapters hidden |
| Senkuro | Russian | GraphQL API; popular, updates, new and best feeds; type, status and label filters; chapters grouped by translation branch; explicit titles hidden unless enabled in the extension settings |
| MangaBuff | Russian | Popular, updated, new and top rated feeds; type, status, genre and tag filters; many titles answer 404 to guests |
| Desu | Russian | desu.uno; popular, updates and new feeds; type, status and genre filters |
| Honey Manga | Ukrainian | Type, status and genre filters; paid early-access chapters hidden |
| Zenko | Ukrainian | Type, status and genre filters; chapters grouped by team |
| Manga/in/UA | Ukrainian | |
| AComics | Russian | Webcomics; updates, popular and longest feeds; genre, age, type and publication filters; every 24 issues form one chapter; R and NC-17 comics are left out (the site asks for age confirmation) |
| MangaPill | English | Latest chapters, trending and browse feeds; type, status and genre filters |
| WeebCentral | English | Popular, latest, new and most subscribed feeds; type, status, official, anime and adult filters; full chapter lists |
| MangaKatana | English | Latest, new, most chapters and A-Z feeds; genre include/exclude and status filters |
| Asura Scans (partly paid) | English | Public api.asurascans.com API; latest, popular and A-Z feeds; genre, status and type filters, search; early-access chapters hidden |
| Flame Comics | English | Next.js page data; popular, latest and A-Z feeds; genre, status and type filters and search over the catalog |
| Kingofshojo | English | MangaThemesia engine; latest, popular, new and A-Z feeds; status, type and genre filters |
| Sushiscan | French | MangaThemesia engine; volumes and chapters, same feeds and filters |
| MangaNato | English | Mangakakalot/MangaNato catalogue; latest, popular, new and completed feeds; genre filter; no search (the site blocks it) |
| Cubari | English | No catalog: paste a gist, imgur, reddit, imgchest, catbox, MangaDex, WeebCentral or cubari.moe link into search; chapters grouped by scanlation group |
| MangaRead | English | Madara engine |
| Mangasushi | English | Madara engine |
| LHTranslation | English | Madara engine |
| ManhuaPlus | English | Madara engine |
| Dynasty Scans (NSFW) | English | Yuri series, anthologies, doujins and issues; type, status and tag filters; optional NSFW hiding |
| LilyManga (NSFW) | English | Madara engine |
| Comizy (NSFW) | English | Formerly MangaBuddy; mostly adult catalog; popular, latest, new, top rated and most viewed feeds; type, status, demographic and genre filters |
| Manga District (NSFW) | English | Madara engine; the site's banner page is dropped from chapters |
| HentaiLib (NSFW) | Russian | Requires login |
| SlashLib (NSFW) | Russian | Requires login, shares the MangaLib session; BL manga, manhwa and comics; popular, updates and new feeds; genre, tag, type, format, status and range filters |
| NHentai (NSFW) | Multi | |
| E-Hentai (NSFW) | Multi | Latest and popular feeds, category filter, language setting; galleries split into 20-page chapters (each page is one request to the site); no ExHentai login yet |
| Hitomi (NSFW) | Multi | Latest and popular (today/week/month/year) feeds, type filter, language setting; search by words, `namespace:value` tags (`female:`, `artist:`, `series:`, ...) and `-exclusions` |
| Pururin (NSFW) | English | Newest, popular, top rated and most viewed feeds; search |

### Video

| Extension | Language | Notes |
|---|---|---|
| AniLibria | Russian | AniLibria (AniLiberty) dubs; updates, popular, ongoing and new feeds; genre, type, season, year and status filters; 1080/720/480 HLS with opening and ending skips |
| AniDub | Russian | AniDub dubs from its own player (HLS); section filter (ongoing, series, movies, OVA, ONA, dramas, cartoons, dubbing); search |
| AnimeLib | Russian | Requires login, shares the MangaLib session; popular, new episodes and new feeds; genre, type, status, year and rating filters; Kodik dubs play natively, the most watched or preferred teams first (count and team names in the extension settings) |
| Animedia | Russian | amd.online; AniMedia dubs from its own Playerjs player; new episodes, ongoing, finished and announced sections; search |
| AnimeGO | Russian | animego.me; new, rating and release feeds; genre, type and status filters, search; every Kodik dub per episode plays natively (shared Kodik resolver), other players open in the web player |
| AnimeVost | Russian | Latest and ongoing feeds; genre, type or year filter; HD and SD MP4 |
| YummyAnime | Russian | Public api.yani.tv API; dubs grouped per player; Kodik, CVH and Aksor play natively, Alloha in the web player; an optional application token can be set in the extension settings |
| Anime365 (paid) | Russian | Browsing is free, watching needs an Anime365 subscription (sign in through the in-app browser); subtitles and voiceovers grouped by team; latest, ongoing and top rated feeds |
| AniHub | Ukrainian | Recently updated, new episodes, popular, top rated and newly added feeds |
| Unimay | Ukrainian | Unimay dub team; JSON API with 1080/720/480 HLS per episode; search |
| AnimeON | Ukrainian | animeon.club JSON API; new, popular and rating feeds; genre, type and status filters, search; one group per dub and player, Ashdi plays natively, Moon and Fenix open in the web player |
| BambooUA (partly paid) | Ukrainian | Dorama, lakorn, anime and film dub team; section feeds, genre and status filters, search; subtitles and dub as separate tracks of direct HLS; supporter-only episodes hidden |
| Anitube.in.ua | Ukrainian | Player and dub preferences; opening and ending skips |
| UAFlix | Ukrainian | Movies, series, cartoons and anime; section filter |
| KinoUkr | Ukrainian | Movies, series and cartoons; section filter; Ashdi players resolved natively, series split into seasons with one audio track per dub; no search (the site guards it with a Cloudflare challenge) |
| AnimeUA | Ukrainian | animeua.club; new, ongoing, series, films, ONA and OVA feeds, genre filter, search; Ashdi players resolved natively |
| Цікава Ідея | Ukrainian | Dub team catalogue: movies, series, animation |

### Novels

| Extension | Language | Notes |
|---|---|---|
| RanobeLib | Russian | Light and web novels; chapters grouped by translation branch; shares the MangaLib login |
| Ficbook | Russian | Fanfiction and originals; direction, rating, status, fandom and genre filters; NC-17/NC-21 hidden unless enabled |
| RanobeHub | Russian | Light and web novels; updates, popular, best and new feeds; genre, status and country filters |
| Rulate (partly paid) | Russian | tl.rulate.ru; rating, updates, new and views feeds, category filter, search; paid chapters hidden unless enabled |
| LitNet (partly paid) | Russian | litnet.com; genre tops (fantasy by default), search; chapters from the reader's contents, text through its page endpoint; 18+ books hidden unless enabled; purchase-only chapters report that they need sign-in |
| Royal Road | English | Original web fiction; popular, best rated, trending, latest and new feeds; genre, tag, warning, status and type filters; paid and unpublished chapters hidden; author notes optional |
| Wattpad (partly paid) | Multi | Hot and new feeds, tag filter, search; mature stories hidden unless enabled; Paid Stories parts report that they need the program, and can be hidden |
| NovelBin | English | Translated web novels; trending, latest, new, popular, top rated and most viewed feeds; genre and status filters; novelbin.com with novelbin.me as a fallback mirror |
| Wuxiaworld (partly paid) | English | Translated Chinese, Korean and Japanese novels; popular, trending, new and top rated feeds, origin filter, search; chapters from the site's API, only the free ones (karma and VIP chapters hidden) |

### Audiobooks

| Extension | Language | Notes |
|---|---|---|
| LibriVox | English | Public domain audiobooks; new releases and catalog feeds; each section is a track streamed from archive.org at 64 or 128 kbps |
| Книга в Ухе | Russian | Audiobooks; new, popular and rating feeds, search; tracks stream as MP3 |

### Self-hosted servers

Set the server address and credentials in the extension settings.

| Extension | Type | Notes |
|---|---|---|
| Komga | Manga | API key or email and password |
| Kavita | Manga | API key |
| Suwayomi | Manga | Its library, plus browsing and searching one of its installed sources; optional login |
| OPDS | Manga | Any OPDS 1.x catalog with page streaming (OPDS-PSE) |
| Jellyfin | Video | Movies and shows with seasons, original-file or converted streams, subtitles and audio tracks; username and password or an API key |

## Structure

```
manga/<extension>/   config.json, main.capyscript, logo.png
anime/<extension>/   same layout, for video
novel/<extension>/   same layout, for light novels and web novels
audio/<extension>/   same layout, for audiobooks
shared/              Capyscript code imported by several extensions
index.json           generated list of all configs, read by the app
tool/                index generator, validator and local dev server
tests/               integration tests for each extension
```

- `config.json`: `uid`, `name`, `logoUrl`, `type` (`0` manga, `1` video, `2` novel, `3` audiobook), `nsfw`, `language`, `version`, `apiVersion`, `minAppVersion`, `searchAvailable`, and optionally `pricing`, `sourceType`, `protectorConfig` (sites behind challenges or logins), `preferences`, `requestPolicy`, `feeds`, `pagination` and gallery `filters`.
- `main.capyscript`: declares `class Extension extends MangaSource` (or `AnimeSource`, `NovelSource`, `AudioSource`) and implements, as `override function`, `getGallery`, `getConcrete`, then `getPages` (manga), `getChapterText` (novels) or `getAudioSources` (audiobooks), plus `getVideoSources` (video) and optionally `passProtector` or `getImageHeaders`. Helper functions may stay outside the class. Shared code comes in through relative imports such as `import "../../shared/lib_social_api";`.
- Every extension declares `"apiVersion": 3` and `"minAppVersion": "1.1.0"`.
- `shared/madara.capyscript`: a generic engine for WordPress sites on the Madara theme, as `abstract class MadaraSource extends MangaSource`. A Madara site is a `config.json` plus a `main.capyscript` with `class Extension extends MadaraSource` whose constructor calls `super({"baseUrl": ...})`; a step that differs on one site (for example `titleOf`) is replaced with `override function`. Optional settings: `galleryMode` (`search` or `ajax`), `chaptersMode` (`auto`, `page`, `ajax`, `admin-ajax`), `defaultOrder`, `gallerySelector`, `descriptionSelector`, `pageSelector`, `pageExclude` (URL substrings to drop), `chapterGroupTitle`, `userAgent`.
- `shared/kodik.capyscript`: resolves Kodik player links (`kodikResolveSources(url, referer)`) to HLS/MP4 sources at 1080/720/480/360p. It blanks cookies, `Authorization` and other session headers on its own requests, so a source's `useHeaders` session never reaches Kodik.
- `shared/playerjs.capyscript`: resolves Playerjs players (Ashdi `vod`/`serial` and similar) to HLS/MP4 with subtitles (`pjSources(url, referer)`); `pjSerialGroups(url, referer)` turns a dub/season/episode playlist into season groups whose episodes resolve every dub as a separate audio track.
- `shared/mangathemesia.capyscript`: the MangaThemesia WordPress theme as `abstract class MangaThemesiaSource extends MangaSource`; a site's `class Extension extends MangaThemesiaSource` passes to `super(...)` `baseUrl`, its catalog `directory`, and optionally localized `months`, info-table labels and the chapter group title.

The full authoring guide is in the app repository: [docs/guides/extensions.md](https://github.com/Sayuri128/wakaranai/blob/master/docs/guides/extensions.md).

## Development

```bash
dart tool/build_index.dart                          # regenerate index.json after changing a config
dart tool/build_index.dart --check                  # fail if index.json is out of date
(cd tool/validate && dart pub get)                  # once
dart run tool/validate/bin/validate.dart .          # validate every config and script
dart tool/serve.dart                                # serve extensions on :8080 for the app's LOCAL_REPOSITORY_URL
cd tests && dart test                               # integration tests (hit the real sites)
cd tests && dart run bin/health.dart                # smoke-test every extension end to end (--only <dir>, --browser)
```

Extensions configured through their settings (Komga, Kavita, OPDS, Suwayomi, Jellyfin) need preferences in the health check: pass each one as `--pref <key>=<value>`, for example `dart run bin/health.dart --only komga --pref serverUrl=http://localhost:25600 --pref apiKey=<key>`. The values apply to every extension in the run, so combine them with `--only`.

The validator parses every config with the app's own model classes and checks uids, logos, types, feeds, preferences and the modules and builtins each api version allows. Every extension must declare `"apiVersion": 3`, a `minAppVersion` newer than 1.0.0 and `class Extension`. Api 3 scripts are not parsed by the validator's pinned interpreter (`tool/validate/pubspec.yaml`) but by `tests/test/shared/extension_contract_test.dart`, which loads every extension with the current interpreter and checks its base class, `override` and abstract methods. Run both and `build_index.dart --check` before pushing.

## Your own repository

Wakaranai can load extensions from any GitHub repository and branch with this layout. Fork this repository, add your sources, and add the fork as a source in the app's Explore tab.

## License

[Apache License 2.0](LICENSE)
