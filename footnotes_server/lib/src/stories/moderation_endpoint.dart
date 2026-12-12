import 'package:serverpod/serverpod.dart';

import '../common/guards.dart' as guards;
import '../generated/protocol.dart';

/// Approving or rejecting submitted stories (F4). Moderators are the emails
/// in the `adminEmails` password.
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
    return [for (final s in rows) s.copyWith(authorId: null)];
  }

  Future<void> approve(Session session, int storyId) =>
      _setStatus(session, storyId, StoryStatus.approved);

  Future<void> reject(Session session, int storyId) =>
      _setStatus(session, storyId, StoryStatus.rejected);

  Future<void> _setStatus(
    Session session,
    int storyId,
    StoryStatus status,
  ) async {
    await guards.requireModerator(session);
    final story = await Story.db.findById(session, storyId);
    if (story == null) throw guards.notFound();
    await Story.db.updateRow(session, story.copyWith(status: status));
  }
}
