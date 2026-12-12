import 'package:serverpod/serverpod.dart';

import '../common/guards.dart';
import '../generated/protocol.dart';
import '../stories/geo.dart';

/// Question pins (F7): "What was this building?" pinned to a spot, answered
/// by people who know.
class QuestionEndpoint extends Endpoint {
  static const double maxRadiusMeters = 25000;

  /// Questions within [radiusMeters], nearest first, with their answers.
  Future<List<QuestionThread>> nearby(
    Session session,
    double latitude,
    double longitude,
    double radiusMeters,
  ) async {
    requireLocation(latitude, longitude);
    final radius = radiusMeters.isFinite
        ? radiusMeters.clamp(50.0, maxRadiusMeters)
        : maxRadiusMeters;
    final box = boundingBox(latitude, longitude, radius);
    final questions = await Question.db.find(
      session,
      where: (t) =>
          t.latitude.between(box.minLat, box.maxLat) &
          t.longitude.between(box.minLng, box.maxLng),
      limit: 300,
    );
    final inRange =
        [
            for (final q in questions)
              (
                q,
                distanceMeters(latitude, longitude, q.latitude, q.longitude),
              ),
          ].where((e) => e.$2 <= radius).toList()
          ..sort((a, b) => a.$2.compareTo(b.$2));
    final picked = inRange.take(100).toList();
    if (picked.isEmpty) return const [];

    final answers = await Answer.db.find(
      session,
      where: (t) => t.questionId.inSet({for (final (q, _) in picked) q.id!}),
      orderBy: (t) => t.createdAt,
    );
    return [
      for (final (q, distance) in picked)
        QuestionThread(
          question: q.copyWith(authorId: null),
          answers: [
            for (final a in answers)
              if (a.questionId == q.id) a.copyWith(authorId: null),
          ],
          distanceMeters: distance,
        ),
    ];
  }

  /// Pins a new question at the caller's position.
  Future<QuestionThread> ask(
    Session session,
    double latitude,
    double longitude,
    String text,
  ) async {
    final userId = requireUserId(session);
    requireLocation(latitude, longitude);
    final question = await Question.db.insertRow(
      session,
      Question(
        latitude: latitude,
        longitude: longitude,
        text: requireText(text, 'your question', max: 280),
        authorId: userId,
      ),
    );
    return QuestionThread(
      question: question.copyWith(authorId: null),
      answers: const [],
      distanceMeters: 0,
    );
  }

  /// Adds an answer to a question.
  Future<Answer> answer(Session session, int questionId, String text) async {
    final userId = requireUserId(session);
    final question = await Question.db.findById(session, questionId);
    if (question == null) throw notFound('question');
    final answer = await Answer.db.insertRow(
      session,
      Answer(
        questionId: questionId,
        text: requireText(text, 'your answer', max: 1000),
        authorId: userId,
      ),
    );
    return answer.copyWith(authorId: null);
  }
}
