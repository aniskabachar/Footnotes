import 'package:serverpod/serverpod.dart';

import '../common/guards.dart' as guards;
import '../generated/protocol.dart';
import '../voice/gnani_client.dart';
import '../voice/narrations.dart';

/// Approving or rejecting submitted stories (F4) and adding translations.
/// Moderators are the emails in the `adminEmails` password, or accounts
/// with the admin scope.
class ModerationEndpoint extends Endpoint {
  /// Whether the caller is a moderator, so the app can show the review queue.
  Future<bool> isModerator(Session session) => guards.isModerator(session);

  /// Stories waiting for review, oldest first.
  Future<List<Story>> pending(Session session) async {
    await guards.requireModerator(session);
    final rows = await Story.db.find(
      session,
      where: (t) => t.status.equals(StoryStatus.pending),
      orderBy: (t) => t.createdAt,
      limit: 100,
    );
    return [for (final s in rows) _public(s)];
  }

  /// Puts the story on the map and starts preparing its narrations.
  Future<void> approve(Session session, int storyId) async {
    final story = await _setStatus(session, storyId, StoryStatus.approved);
    prepareNarrationsInBackground([story]);
  }

  Future<void> reject(Session session, int storyId) async {
    await _setStatus(session, storyId, StoryStatus.rejected);
  }

  /// Sets the story's text in [language] (one Gnani speaks, other than the
  /// story's own). Empty [text] removes the translation. Returns the
  /// updated story; its narration in [language] is prepared in the
  /// background.
  Future<Story> setTranslation(
    Session session,
    int storyId,
    String language,
    String text,
  ) async {
    await guards.requireModerator(session);
    final story = await Story.db.findById(session, storyId);
    if (story == null) throw guards.notFound();
    if (!GnaniClient.languages.contains(language) ||
        language == story.language) {
      throw FootnotesException(
        code: 'invalidInput',
        message: 'Choose another supported language for the translation.',
      );
    }
    final translations = {...?story.translations};
    if (text.trim().isEmpty) {
      translations.remove(language);
    } else {
      translations[language] = guards.requireText(
        text,
        'the translation',
        max: 6000,
      );
    }
    final updated = await Story.db.updateRow(
      session,
      story.copyWith(translations: translations.isEmpty ? null : translations),
    );
    prepareNarrationsInBackground([updated]);
    return _public(updated);
  }

  /// Prepares narrations of every approved story in all its languages, in
  /// the background, so listeners never wait. Returns how many stories were
  /// queued.
  Future<int> prepareAllNarrations(Session session) async {
    await guards.requireModerator(session);
    if (!GnaniClient.instance.isConfigured) {
      throw FootnotesException(
        code: 'voiceUnavailable',
        message: 'Online narration is not set up on this server.',
      );
    }
    final stories = await Story.db.find(
      session,
      where: (t) => t.status.equals(StoryStatus.approved),
    );
    prepareNarrationsInBackground(stories);
    return stories.length;
  }

  Future<Story> _setStatus(
    Session session,
    int storyId,
    StoryStatus status,
  ) async {
    await guards.requireModerator(session);
    final story = await Story.db.findById(session, storyId);
    if (story == null) throw guards.notFound();
    return Story.db.updateRow(session, story.copyWith(status: status));
  }

  /// The story without who wrote it.
  Story _public(Story story) => story.copyWith(authorId: null);
}
