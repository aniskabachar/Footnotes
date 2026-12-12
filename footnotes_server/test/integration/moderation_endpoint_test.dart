import 'package:footnotes_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given a pending and an approved story', (
    sessionBuilder,
    endpoints,
  ) {
    late Story pending;
    late Story approved;
    late TestSessionBuilder moderator;

    setUp(() async {
      final session = sessionBuilder.build();
      pending = await Story.db.insertRow(
        session,
        testStory('Pending', status: StoryStatus.pending),
      );
      approved = await Story.db.insertRow(session, testStory('Approved'));
      moderator = signedIn(sessionBuilder, moderatorId, moderator: true);
    });

    test('when signed out then the review queue asks to sign in', () async {
      await expectLater(
        endpoints.moderation.pending(sessionBuilder),
        throwsFootnotes('signInRequired'),
      );
    });

    test(
      'when signed in without moderator rights then it is forbidden',
      () async {
        await expectLater(
          endpoints.moderation.pending(signedIn(sessionBuilder, aliceId)),
          throwsFootnotes('forbidden'),
        );
        await expectLater(
          endpoints.moderation.approve(
            signedIn(sessionBuilder, aliceId),
            pending.id!,
          ),
          throwsFootnotes('forbidden'),
        );
      },
    );

    test('when checking rights then only the moderator is one', () async {
      expect(await endpoints.moderation.isModerator(sessionBuilder), isFalse);
      expect(
        await endpoints.moderation.isModerator(
          signedIn(sessionBuilder, aliceId),
        ),
        isFalse,
      );
      expect(await endpoints.moderation.isModerator(moderator), isTrue);
    });

    test('when listing the queue then only pending stories appear', () async {
      final queue = await endpoints.moderation.pending(moderator);

      expect(queue.map((s) => s.id), [pending.id]);
    });

    test(
      'when approving then the story appears on the map and leaves the queue',
      () async {
        await endpoints.moderation.approve(moderator, pending.id!);

        final nearby = await endpoints.story.nearby(
          sessionBuilder,
          testLat,
          testLng,
          500,
          null,
        );
        expect(nearby.map((s) => s.id), containsAll([pending.id, approved.id]));
        expect(await endpoints.moderation.pending(moderator), isEmpty);
      },
    );

    test('when rejecting then the story stays off the map', () async {
      await endpoints.moderation.reject(moderator, pending.id!);

      final stored = await Story.db.findById(
        sessionBuilder.build(),
        pending.id!,
      );
      expect(stored!.status, StoryStatus.rejected);
      final nearby = await endpoints.story.nearby(
        sessionBuilder,
        testLat,
        testLng,
        500,
        null,
      );
      expect(nearby.map((s) => s.id), [approved.id]);
    });

    test('when approving an unknown story then it is not found', () async {
      await expectLater(
        endpoints.moderation.approve(moderator, 999999),
        throwsFootnotes('notFound'),
      );
    });

    test('when adding and removing a translation then it is stored', () async {
      final added = await endpoints.moderation.setTranslation(
        moderator,
        approved.id!,
        'hi-IN',
        '  अनुवाद  ',
      );
      expect(added.translations, {'hi-IN': 'अनुवाद'});

      final removed = await endpoints.moderation.setTranslation(
        moderator,
        approved.id!,
        'hi-IN',
        '',
      );
      expect(removed.translations, isNull);
    });

    test(
      'when translating into the story language or an unsupported one then '
      'it is refused',
      () async {
        await expectLater(
          endpoints.moderation.setTranslation(
            moderator,
            approved.id!,
            'en-IN',
            'Same language',
          ),
          throwsFootnotes('invalidInput'),
        );
        await expectLater(
          endpoints.moderation.setTranslation(
            moderator,
            approved.id!,
            'fr-FR',
            'Bonjour',
          ),
          throwsFootnotes('invalidInput'),
        );
      },
    );

    test(
      'when preparing narrations without a voice key then it says so',
      () async {
        await expectLater(
          endpoints.moderation.prepareAllNarrations(moderator),
          throwsFootnotes('voiceUnavailable'),
        );
      },
    );
  });
}
