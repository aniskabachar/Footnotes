import 'dart:async';
import 'dart:io' as io;
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'gnani_client.dart';
import 'text_chunks.dart';

/// The text read aloud for [story] in [language]: the title and body in the
/// story's own language, or the translation. Null when the story has no
/// text in that language.
String? narrationText(Story story, String language) {
  if (language == story.language) return '${story.title}. ${story.body}';
  final translation = story.translations?[language]?.trim();
  return translation == null || translation.isEmpty ? null : translation;
}

/// Every language [story] can be narrated in.
List<String> narrationLanguages(Story story) => [
  story.language,
  ...?story.translations?.keys.where(
    (l) => l != story.language && narrationText(story, l) != null,
  ),
];

/// URL of an MP3 narration of [story] in [language], from the cache or
/// spoken by Gnani now. Each (story, language, text) is synthesized only
/// once; a changed text is spoken again.
///
/// Null when Gnani is not configured, does not speak [language], or failed:
/// the app then uses the device voice. The caller checks that [language] has
/// text (see [narrationText]).
Future<String?> narrationUrl(
  Session session,
  Story story,
  String language,
) async {
  final text = narrationText(story, language);
  if (text == null) return null;
  final storyId = story.id!;
  final hash = stableHash(text);

  final cached = await Narration.db.findFirstRow(
    session,
    where: (t) => t.storyId.equals(storyId) & t.language.equals(language),
  );
  if (cached != null && cached.textHash == hash) {
    return _publicUrl(session, cached.audioPath);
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
    return await _publicUrl(session, path);
  } on GnaniException catch (e) {
    session.log(
      'Narration of story $storyId in $language failed: ${e.message}',
      level: LogLevel.warning,
    );
    return null;
  }
}

/// Narrates [stories] in every language they have, one after another, in a
/// session of its own, so listeners never wait for Gnani. Does nothing when
/// Gnani is not configured. Failures are logged and skipped.
void prepareNarrationsInBackground(List<Story> stories) {
  if (!GnaniClient.instance.isConfigured || stories.isEmpty) return;
  final ids = [for (final s in stories) s.id!];
  unawaited(
    Serverpod.instance
        .withSession((session) async {
          var ready = 0;
          for (final id in ids) {
            // Read the story again: it may have changed since it was queued.
            final story = await Story.db.findById(session, id);
            if (story == null || story.status != StoryStatus.approved) {
              continue;
            }
            for (final language in narrationLanguages(story)) {
              if (await narrationUrl(session, story, language) != null) {
                ready++;
              }
            }
          }
          session.log('Prepared $ready narrations for ${ids.length} stories.');
        })
        .catchError((Object e, StackTrace stackTrace) {
          io.stderr.writeln('Preparing narrations failed: $e\n$stackTrace');
        }),
  );
}

Future<String> _publicUrl(Session session, String path) async =>
    (await session.storage.publicDownloadUrl(
      storageId: 'public',
      path: path,
    )).toString();
