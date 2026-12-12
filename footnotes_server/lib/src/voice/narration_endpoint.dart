import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../stories/story_access.dart';
import 'gnani_client.dart';
import 'text_chunks.dart';

/// Story narration in the listener's language (F3), spoken by Gnani and
/// cached in public file storage, so each (story, language, text) is only
/// synthesized once and the demo never waits on a live API twice.
class NarrationEndpoint extends Endpoint {
  /// URL of an MP3 narration of the story in [language], or null when Gnani
  /// is not configured or failed. The app then speaks the text on the device
  /// instead.
  ///
  /// [language] must be the story's own language or one of its
  /// translations. The same access rules as reading the story apply.
  Future<String?> getNarration(
    Session session,
    int storyId,
    String language,
    double latitude,
    double longitude,
    String? tourCode,
  ) async {
    final story = await readableStory(
      session,
      storyId,
      latitude,
      longitude,
      tourCode,
    );
    final body = language == story.language
        ? story.body
        : story.translations?[language];
    if (body == null) {
      throw FootnotesException(
        code: 'noTranslation',
        message: 'This story has no $language version yet.',
      );
    }
    final text = language == story.language ? '${story.title}. $body' : body;
    final hash = stableHash(text);

    final cached = await Narration.db.findFirstRow(
      session,
      where: (t) => t.storyId.equals(storyId) & t.language.equals(language),
    );
    if (cached != null && cached.textHash == hash) {
      return _url(session, cached.audioPath);
    }

    final gnani = GnaniClient.instance;
    if (!gnani.isConfigured || !GnaniClient.languages.contains(language)) {
      return null;
    }
    try {
      final audio = await gnani.synthesize(text, language);
      final path = 'narration/$storyId/$language-$hash.mp3';
      await session.storage.storeFile(
        storageId: 'public',
        path: path,
        byteData: ByteData.sublistView(audio),
      );
      if (cached == null) {
        await Narration.db.insertRow(
          session,
          Narration(
            storyId: storyId,
            language: language,
            textHash: hash,
            audioPath: path,
          ),
        );
      } else {
        await Narration.db.updateRow(
          session,
          cached.copyWith(
            textHash: hash,
            audioPath: path,
            createdAt: DateTime.now(),
          ),
        );
      }
      return await _url(session, path);
    } on GnaniException catch (e) {
      session.log(
        'Narration of story $storyId in $language failed: ${e.message}',
        level: LogLevel.warning,
      );
      return null;
    }
  }

  Future<String> _url(Session session, String path) async =>
      (await session.storage.publicDownloadUrl(
        storageId: 'public',
        path: path,
      )).toString();
}
