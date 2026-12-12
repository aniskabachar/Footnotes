import 'package:test/test.dart';

import 'helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given question pins', (sessionBuilder, endpoints) {
    test('when signed out then asking needs sign-in', () async {
      await expectLater(
        endpoints.question.ask(sessionBuilder, testLat, testLng, 'What?'),
        throwsFootnotes('signInRequired'),
      );
    });

    test('when asking an empty question then it is refused', () async {
      await expectLater(
        endpoints.question.ask(
          signedIn(sessionBuilder, aliceId),
          testLat,
          testLng,
          '   ',
        ),
        throwsFootnotes('invalidInput'),
      );
    });

    test(
      'when a question is asked and answered then it shows nearby with its '
      'answer, and far questions are left out',
      () async {
        final alice = signedIn(sessionBuilder, aliceId);
        final thread = await endpoints.question.ask(
          alice,
          testLat,
          testLng,
          'What was this building before?',
        );
        await endpoints.question.ask(
          alice,
          testLat + 0.1,
          testLng,
          'Far away question',
        );
        expect(thread.answers, isEmpty);

        await endpoints.question.answer(
          signedIn(sessionBuilder, bobId),
          thread.question.id!,
          'A cinema, until 1980.',
        );

        final nearby = await endpoints.question.nearby(
          sessionBuilder,
          testLat,
          testLng,
          1000,
        );
        expect(nearby, hasLength(1));
        expect(nearby.single.question.text, 'What was this building before?');
        expect(nearby.single.answers.map((a) => a.text), [
          'A cinema, until 1980.',
        ]);
        expect(nearby.single.distanceMeters, lessThan(1));
      },
    );

    test('when answering an unknown question then it is not found', () async {
      await expectLater(
        endpoints.question.answer(
          signedIn(sessionBuilder, bobId),
          999999,
          'Answer',
        ),
        throwsFootnotes('notFound'),
      );
    });
  });
}
