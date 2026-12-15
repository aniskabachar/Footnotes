import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'geo.dart';

/// Loads stories from the seed files in `web/seed/` into the database.
///
/// - `web/seed/stories_seed.json`: the real, sourced stories. Loaded in every
///   run mode. Entries that still contain `REPLACE` are skipped.
/// - `web/seed/sample_stories.json`: clearly labelled sample stories, loaded
///   only in development, so the map has pins before real content exists.
///
/// Seeded stories are matched by their `key` and updated on every start, so
/// editing the JSON file and restarting the server updates them. Seeded
/// stories are approved directly. Photos given as a plain file name are
/// served from `web/static/media/`.
class SeedLoader {
  SeedLoader(this.session, {required this.runMode});

  final Session session;
  final String runMode;

  static final _seedFile = File(
    Uri(path: 'web/seed/stories_seed.json').toFilePath(),
  );
  static final _sampleFile = File(
    Uri(path: 'web/seed/sample_stories.json').toFilePath(),
  );

  Future<List<Story>> run() async {
    final loaded = [...await _loadFile(_seedFile)];
    if (runMode == ServerpodRunMode.development) {
      loaded.addAll(await _loadFile(_sampleFile));
    } else {
      // Samples must never reach staging or production.
      await Story.db.deleteWhere(
        session,
        where: (t) => t.seedKey.like('sample-%'),
      );
    }
    session.log('Seed loader: ${loaded.length} stories loaded or updated.');
    return loaded;
  }

  Future<List<Story>> _loadFile(File file) async {
    if (!file.existsSync()) {
      session.log('Seed loader: ${file.path} not found, skipping.');
      return const [];
    }
    final Map<String, dynamic> json;
    try {
      json = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
    } on FormatException catch (e) {
      session.log(
        'Seed loader: ${file.path} is not valid JSON: ${e.message}',
        level: LogLevel.error,
      );
      return const [];
    }

    final saved = <Story>[];
    for (final entry in (json['stories'] as List? ?? const [])) {
      if (entry is! Map<String, dynamic>) continue;
      final story = _parse(entry, file.path);
      if (story == null) continue;
      saved.add(await _upsert(story));
    }
    return saved;
  }

  /// Turns one JSON entry into a [Story], or null (with a log line) when the
  /// entry is a placeholder or invalid.
  Story? _parse(Map<String, dynamic> e, String path) {
    if (jsonEncode(e).contains('REPLACE')) return null;

    final key = e['key'] as String?;
    if (key == null || key.isEmpty) {
      _warn(path, e, 'missing "key"');
      return null;
    }
    final lat = (e['latitude'] as num?)?.toDouble();
    final lng = (e['longitude'] as num?)?.toDouble();
    if (lat == null ||
        lng == null ||
        !isValidLocation(lat, lng) ||
        (lat == 0 && lng == 0)) {
      _warn(path, e, 'missing or invalid latitude/longitude');
      return null;
    }
    final era = Era.values.asNameMap()[e['era']];
    final sourceType = SourceType.values.asNameMap()[e['sourceType']];
    if (era == null || sourceType == null) {
      _warn(path, e, 'unknown "era" or "sourceType"');
      return null;
    }
    String? text(String field) {
      final value = e[field];
      return value is String && value.trim().isNotEmpty ? value.trim() : null;
    }

    final title = text('title');
    final body = text('body');
    final sourceDetail = text('sourceDetail');
    final permissionFrom = text('permissionFrom');
    if (title == null ||
        body == null ||
        sourceDetail == null ||
        permissionFrom == null) {
      _warn(
        path,
        e,
        'title, body, sourceDetail and permissionFrom are required',
      );
      return null;
    }

    // Optional human translations: {"hi-IN": "…", "te-IN": "…"}.
    Map<String, String>? translations;
    final rawTranslations = e['translations'];
    if (rawTranslations is Map) {
      translations = {
        for (final entry in rawTranslations.entries)
          if (entry.key is String &&
              entry.value is String &&
              (entry.value as String).trim().isNotEmpty)
            entry.key as String: (entry.value as String).trim(),
      };
      if (translations.isEmpty) translations = null;
    }

    return Story(
      seedKey: key,
      translations: translations,
      title: title,
      body: body,
      language: text('language') ?? 'en-IN',
      placeName: text('placeName') ?? title,
      latitude: lat,
      longitude: lng,
      era: era,
      sourceType: sourceType,
      sourceDetail: sourceDetail,
      permissionFrom: permissionFrom,
      thenPhotoUrl: _mediaUrl(text('thenPhoto')),
      nowPhotoUrl: _mediaUrl(text('nowPhoto')),
      originalAudioUrl: _mediaUrl(text('originalAudio')),
      permissionAudioUrl: _mediaUrl(text('permissionAudio')),
      status: StoryStatus.approved,
    );
  }

  Future<Story> _upsert(Story story) async {
    final existing = await Story.db.findFirstRow(
      session,
      where: (t) => t.seedKey.equals(story.seedKey),
    );
    if (existing == null) {
      return Story.db.insertRow(session, story);
    } else {
      return Story.db.updateRow(
        session,
        story.copyWith(id: existing.id, createdAt: existing.createdAt),
      );
    }
  }

  /// A full URL is kept as is. A plain file name points to
  /// `web/static/media/`, which the web server serves under `/web/media/`.
  String? _mediaUrl(String? value) {
    if (value == null) return null;
    if (value.startsWith('http://') || value.startsWith('https://')) {
      return value;
    }
    final file = File(Uri(path: 'web/static/media/$value').toFilePath());
    if (!file.existsSync()) {
      session.log(
        'Seed loader: media file web/static/media/$value not found.',
        level: LogLevel.warning,
      );
      return null;
    }
    final web = Serverpod.instance.config.webServer;
    if (web == null) return null;
    final port =
        (web.publicScheme == 'https' && web.publicPort == 443) ||
            (web.publicScheme == 'http' && web.publicPort == 80)
        ? ''
        : ':${web.publicPort}';
    return '${web.publicScheme}://${web.publicHost}$port/web/media/'
        '${Uri.encodeComponent(value)}';
  }

  void _warn(String path, Map<String, dynamic> entry, String problem) {
    session.log(
      'Seed loader: skipped "${entry['title'] ?? entry['key']}" in $path: '
      '$problem.',
      level: LogLevel.warning,
    );
  }
}
