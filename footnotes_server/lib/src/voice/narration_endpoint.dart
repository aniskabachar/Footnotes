import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../stories/story_access.dart';
import 'narrations.dart';

/// Story narration in the listener's language (F3), spoken by Gnani and
/// cached in public file storage (see `narrations.dart`).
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
    if (narrationText(story, language) == null) {
      throw FootnotesException(
        code: 'noTranslation',
        message: 'This story has no $language version yet.',
      );
    }
    return narrationUrl(session, story, language);
  }
}
