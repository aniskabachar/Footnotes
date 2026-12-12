import 'package:serverpod/serverpod.dart';

import '../common/guards.dart';
import '../generated/protocol.dart';
import 'geo.dart';

/// How close a caller must be to read a story (walk-up unlock, F1).
const double unlockRadiusMeters = 50;

/// Loads an approved story the caller may read, or throws.
///
/// Readable means the caller stands within [unlockRadiusMeters], or the
/// story is a stop of the active group tour [tourCode] (F8), where the guide
/// leads the group.
Future<Story> readableStory(
  Session session,
  int storyId,
  double latitude,
  double longitude,
  String? tourCode,
) async {
  requireLocation(latitude, longitude);
  final story = await Story.db.findById(session, storyId);
  if (story == null || story.status != StoryStatus.approved) throw notFound();

  if (tourCode != null && tourCode.isNotEmpty) {
    final tour = await TourSession.db.findFirstRow(
      session,
      where: (t) =>
          t.code.equals(tourCode.toUpperCase()) & t.active.equals(true),
    );
    if (tour != null && tour.storyIds.contains(storyId)) return story;
  }

  final distance = distanceMeters(
    latitude,
    longitude,
    story.latitude,
    story.longitude,
  );
  if (distance > unlockRadiusMeters) {
    throw FootnotesException(
      code: 'locked',
      message:
          'Walk to within ${unlockRadiusMeters.round()} m to unlock this '
          'story. You are ${distance.round()} m away.',
    );
  }
  return story;
}
