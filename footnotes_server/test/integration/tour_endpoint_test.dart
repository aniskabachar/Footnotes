import 'package:footnotes_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given two approved stories far from the group', (
    sessionBuilder,
    endpoints,
  ) {
    late Story first;
    late Story second;
    late Story pending;
    late TestSessionBuilder guide;
    late TestSessionBuilder member;

    // The group stands about 5.5 km away from both stops.
    const groupLat = testLat + 0.05;

    setUp(() async {
      final session = sessionBuilder.build();
      first = await Story.db.insertRow(session, testStory('First'));
      second = await Story.db.insertRow(
        session,
        testStory('Second', lat: testLat + 0.001),
      );
      pending = await Story.db.insertRow(
        session,
        testStory('Pending', status: StoryStatus.pending),
      );
      guide = signedIn(sessionBuilder, aliceId);
      member = signedIn(sessionBuilder, bobId);
    });

    test('when signed out then creating a tour needs sign-in', () async {
      await expectLater(
        endpoints.tour.create(sessionBuilder, [first.id!]),
        throwsFootnotes('signInRequired'),
      );
    });

    test('when a stop is not approved then the tour is refused', () async {
      await expectLater(
        endpoints.tour.create(guide, [first.id!, pending.id!]),
        throwsFootnotes('notFound'),
      );
      await expectLater(
        endpoints.tour.create(guide, []),
        throwsFootnotes('invalidInput'),
      );
    });

    test(
      'when the guide creates a tour then it starts at the first stop with a '
      '6-character code, and members join the same stop',
      () async {
        final created = await endpoints.tour.create(guide, [
          first.id!,
          second.id!,
        ]);
        expect(created.code, hasLength(6));
        expect(created.stopIndex, 0);
        expect(created.stopCount, 2);
        expect(created.storyId, first.id);
        expect(created.isGuide, isTrue);

        final joined = await endpoints.tour.join(member, created.code);
        expect(joined.storyId, first.id);
        expect(joined.isGuide, isFalse);
      },
    );

    test(
      'when the guide moves on then everyone is at the next stop, and only '
      'the guide can move',
      () async {
        final code = (await endpoints.tour.create(guide, [
          first.id!,
          second.id!,
        ])).code;

        await expectLater(
          endpoints.tour.next(member, code),
          throwsFootnotes('forbidden'),
        );

        final moved = await endpoints.tour.next(guide, code);
        expect(moved.stopIndex, 1);
        expect(moved.storyId, second.id);
        expect((await endpoints.tour.join(member, code)).storyId, second.id);

        final back = await endpoints.tour.previous(guide, code);
        expect(back.storyId, first.id);
      },
    );

    test(
      'when reading a stop from far away then the tour code unlocks it, and '
      'nothing else does',
      () async {
        final code = (await endpoints.tour.create(guide, [first.id!])).code;

        await expectLater(
          endpoints.story.getStory(member, first.id!, groupLat, testLng, null),
          throwsFootnotes('locked'),
        );
        final detail = await endpoints.story.getStory(
          member,
          first.id!,
          groupLat,
          testLng,
          code,
        );
        expect(detail.story.title, 'First');
        await expectLater(
          endpoints.story.getStory(member, second.id!, groupLat, testLng, code),
          throwsFootnotes('locked'),
        );
      },
    );

    test(
      'when the guide ends the tour then it can no longer be joined',
      () async {
        final code = (await endpoints.tour.create(guide, [first.id!])).code;

        final ended = await endpoints.tour.end(guide, code);
        expect(ended.active, isFalse);
        await expectLater(
          endpoints.tour.join(member, code),
          throwsFootnotes('notFound'),
        );
      },
    );

    test('when watching a tour then the current stop comes first', () async {
      final code = (await endpoints.tour.create(guide, [
        first.id!,
        second.id!,
      ])).code;

      final event = await endpoints.tour.watch(member, code).first;
      expect(event.code, code);
      expect(event.storyId, first.id);
      expect(event.isGuide, isFalse);
    });

    test('when joining an unknown code then it is not found', () async {
      await expectLater(
        endpoints.tour.join(member, 'ZZZZZZ'),
        throwsFootnotes('notFound'),
      );
    });
  });
}
