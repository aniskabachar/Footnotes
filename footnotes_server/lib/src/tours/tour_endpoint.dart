import 'dart:async';
import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../common/guards.dart';
import '../generated/protocol.dart';

/// Group tour mode (F8). A signed-in guide creates a tour from a list of
/// stories and shares a 6-letter code. Anyone can join with the code. When
/// the guide moves to the next stop, every phone in the tour follows, live,
/// through a Serverpod stream.
class TourEndpoint extends Endpoint {
  static const maxStops = 20;

  /// Letters and digits that cannot be confused when read aloud or typed.
  static const _codeAlphabet = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
  static final _random = Random.secure();

  /// Starts a tour through [storyIds] (approved stories, in order).
  Future<TourEvent> create(Session session, List<int> storyIds) async {
    final userId = requireUserId(session);
    final ids = storyIds.toSet().toList();
    if (ids.isEmpty || ids.length > maxStops) {
      throw FootnotesException(
        code: 'invalidInput',
        message: 'A tour needs between 1 and $maxStops stories.',
      );
    }
    final approved = await Story.db.count(
      session,
      where: (t) =>
          t.id.inSet(ids.toSet()) & t.status.equals(StoryStatus.approved),
    );
    if (approved != ids.length) throw notFound();

    for (var attempt = 0; attempt < 5; attempt++) {
      final code = List.generate(
        6,
        (_) => _codeAlphabet[_random.nextInt(_codeAlphabet.length)],
      ).join();
      final taken = await TourSession.db.count(
        session,
        where: (t) => t.code.equals(code),
      );
      if (taken > 0) continue;
      final tour = await TourSession.db.insertRow(
        session,
        TourSession(code: code, guideId: userId, storyIds: ids),
      );
      return _event(session, tour);
    }
    throw FootnotesException(
      code: 'busy',
      message: 'Could not create a tour code. Please try again.',
    );
  }

  /// The tour's current state, to join it.
  Future<TourEvent> join(Session session, String code) async =>
      _event(session, await _activeTour(session, code));

  /// Moves everyone to the next stop. Guide only.
  Future<TourEvent> next(Session session, String code) =>
      _move(session, code, 1);

  /// Moves everyone back one stop. Guide only.
  Future<TourEvent> previous(Session session, String code) =>
      _move(session, code, -1);

  /// Ends the tour for everyone. Guide only.
  Future<TourEvent> end(Session session, String code) async {
    final tour = await _guideTour(session, code);
    final ended = await TourSession.db.updateRow(
      session,
      tour.copyWith(active: false),
    );
    final event = await _event(session, ended);
    unawaited(session.messages.postMessage(_channel(tour.code), event));
    return event;
  }

  /// Live tour state: the current state first, then every change made by
  /// the guide. The stream ends when the tour ends.
  Stream<TourEvent> watch(Session session, String code) async* {
    final tour = await _activeTour(session, code);
    final userId = session.authenticated?.authUserId;
    final isGuide = userId != null && userId == tour.guideId;
    final updates = session.messages.createStream<TourEvent>(
      _channel(tour.code),
    );
    yield (await _event(session, tour)).copyWith(isGuide: isGuide);
    await for (final event in updates) {
      yield event.copyWith(isGuide: isGuide);
      if (!event.active) break;
    }
  }

  Future<TourEvent> _move(Session session, String code, int step) async {
    final tour = await _guideTour(session, code);
    final index = (tour.currentIndex + step).clamp(0, tour.storyIds.length - 1);
    final moved = await TourSession.db.updateRow(
      session,
      tour.copyWith(currentIndex: index),
    );
    final event = await _event(session, moved);
    unawaited(session.messages.postMessage(_channel(tour.code), event));
    return event;
  }

  Future<TourSession> _activeTour(Session session, String code) async {
    final tour = await TourSession.db.findFirstRow(
      session,
      where: (t) => t.code.equals(code.trim().toUpperCase()),
    );
    if (tour == null || !tour.active) {
      throw FootnotesException(
        code: 'notFound',
        message: 'No active tour with that code.',
      );
    }
    return tour;
  }

  Future<TourSession> _guideTour(Session session, String code) async {
    final userId = requireUserId(session);
    final tour = await _activeTour(session, code);
    if (tour.guideId != userId) {
      throw FootnotesException(
        code: 'forbidden',
        message: 'Only the guide can move the tour.',
      );
    }
    return tour;
  }

  /// The event as seen by the caller of this request.
  Future<TourEvent> _event(Session session, TourSession tour) async {
    final storyId = tour.storyIds[tour.currentIndex];
    final story = await Story.db.findById(session, storyId);
    final userId = session.authenticated?.authUserId;
    return TourEvent(
      code: tour.code,
      stopIndex: tour.currentIndex,
      stopCount: tour.storyIds.length,
      storyId: storyId,
      title: story?.title ?? 'Story no longer available',
      placeName: story?.placeName ?? '',
      active: tour.active,
      isGuide: userId != null && userId == tour.guideId,
    );
  }

  static String _channel(String code) => 'tour-$code';
}
