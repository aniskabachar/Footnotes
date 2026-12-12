import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../common/guards.dart';
import '../generated/protocol.dart';
import 'geo.dart';
import 'story_access.dart' as access;

/// Stories pinned to places: the map's pins (F1), the story page (F2) and
/// "confirmed by locals" (F6).
///
/// A story's content is only returned to callers standing within
/// [unlockRadiusMeters] of it ("walk-up unlock"), or following a group tour
/// that includes it. The demo location override in the app works by sending
/// the chosen location, so no special server mode is needed for it.
class StoryEndpoint extends Endpoint {
  /// How close a caller must be to read a story.
  static const double unlockRadiusMeters = access.unlockRadiusMeters;

  /// Upper bound for [nearby]'s search radius, to keep queries cheap.
  static const double maxSearchRadiusMeters = 25000;

  /// Most pins returned by one [nearby] call.
  static const int maxResults = 200;

  /// Approved stories within [radiusMeters] of the caller, nearest first.
  /// Pass [era] to only get stories from that period.
  Future<List<StorySummary>> nearby(
    Session session,
    double latitude,
    double longitude,
    double radiusMeters,
    Era? era,
  ) async {
    requireLocation(latitude, longitude);
    final radius = radiusMeters.isFinite
        ? radiusMeters.clamp(unlockRadiusMeters, maxSearchRadiusMeters)
        : maxSearchRadiusMeters;
    final box = boundingBox(latitude, longitude, radius);

    final rows = await Story.db.find(
      session,
      where: (t) {
        var condition =
            t.status.equals(StoryStatus.approved) &
            t.latitude.between(box.minLat, box.maxLat) &
            t.longitude.between(box.minLng, box.maxLng);
        if (era != null) condition = condition & t.era.equals(era);
        return condition;
      },
    );

    final inRange = <(Story, double)>[];
    for (final story in rows) {
      final distance = distanceMeters(
        latitude,
        longitude,
        story.latitude,
        story.longitude,
      );
      if (distance <= radius) inRange.add((story, distance));
    }
    inRange.sort((a, b) => a.$2.compareTo(b.$2));
    final picked = inRange.take(maxResults).toList();
    final counts = await _confirmationCounts(session, [
      for (final (story, _) in picked) story.id!,
    ]);

    return [
      for (final (story, distance) in picked)
        StorySummary(
          id: story.id!,
          title: story.title,
          placeName: story.placeName,
          latitude: story.latitude,
          longitude: story.longitude,
          era: story.era,
          sourceType: story.sourceType,
          distanceMeters: distance,
          locked: distance > unlockRadiusMeters,
          hasThenAndNow:
              story.thenPhotoUrl != null && story.nowPhotoUrl != null,
          hasOriginalAudio: story.originalAudioUrl != null,
          confirmations: counts[story.id] ?? 0,
        ),
    ];
  }

  /// The full story, if the caller is within [unlockRadiusMeters] of it or
  /// follows the active tour [tourCode] that includes it.
  ///
  /// Throws [FootnotesException] with code `notFound` when the story does
  /// not exist or is not approved, and `locked` when the caller is too far.
  Future<StoryDetail> getStory(
    Session session,
    int id,
    double latitude,
    double longitude,
    String? tourCode,
  ) async {
    final story = await access.readableStory(
      session,
      id,
      latitude,
      longitude,
      tourCode,
    );
    return _detail(session, story);
  }

  /// Marks the story as confirmed by the signed-in user ("I know this is
  /// true"). Confirming twice has no effect.
  Future<StoryDetail> confirm(Session session, int id) async {
    final userId = requireUserId(session);
    final story = await _approved(session, id);
    final existing = await Confirmation.db.findFirstRow(
      session,
      where: (t) => t.storyId.equals(id) & t.userId.equals(userId),
    );
    if (existing == null) {
      await Confirmation.db.insertRow(
        session,
        Confirmation(storyId: id, userId: userId),
      );
    }
    return _detail(session, story);
  }

  /// Takes the signed-in user's confirmation back.
  Future<StoryDetail> unconfirm(Session session, int id) async {
    final userId = requireUserId(session);
    final story = await _approved(session, id);
    await Confirmation.db.deleteWhere(
      session,
      where: (t) => t.storyId.equals(id) & t.userId.equals(userId),
    );
    return _detail(session, story);
  }

  Future<Story> _approved(Session session, int id) async {
    final story = await Story.db.findById(session, id);
    if (story == null || story.status != StoryStatus.approved) throw notFound();
    return story;
  }

  Future<StoryDetail> _detail(Session session, Story story) async {
    final userId = session.authenticated?.authUserId;
    final count = await Confirmation.db.count(
      session,
      where: (t) => t.storyId.equals(story.id!),
    );
    final mine = userId == null
        ? 0
        : await Confirmation.db.count(
            session,
            where: (t) => t.storyId.equals(story.id!) & t.userId.equals(userId),
          );
    return StoryDetail(
      story: story.copyWith(authorId: null),
      confirmations: count,
      confirmedByMe: mine > 0,
    );
  }

  Future<Map<int, int>> _confirmationCounts(
    Session session,
    List<int> storyIds,
  ) async {
    if (storyIds.isEmpty) return const {};
    final rows = await Confirmation.db.find(
      session,
      where: (t) => t.storyId.inSet(storyIds.toSet()),
    );
    final counts = <int, int>{};
    for (final row in rows) {
      counts[row.storyId] = (counts[row.storyId] ?? 0) + 1;
    }
    return counts;
  }
}
