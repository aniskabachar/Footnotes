import 'package:footnotes_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given a story with a Hindi translation', (
    sessionBuilder,
    endpoints,
  ) {
    late Story story;

    setUp(() async {
      story = await Story.db.insertRow(
        sessionBuilder.build(),
        testStory('Gate', translations: {'hi-IN': 'द्वार की कहानी'}),
      );
    });

    test(
      'when no voice key is set then narration falls back to the device',
      () async {
        expect(
          await endpoints.narration.getNarration(
            sessionBuilder,
            story.id!,
            'en-IN',
            testLat,
            testLng,
            null,
          ),
          isNull,
        );
        expect(
          await endpoints.narration.getNarration(
            sessionBuilder,
            story.id!,
            'hi-IN',
            testLat,
            testLng,
            null,
          ),
          isNull,
        );
      },
    );

    test('when asking for a language without text then it says so', () async {
      await expectLater(
        endpoints.narration.getNarration(
          sessionBuilder,
          story.id!,
          'ta-IN',
          testLat,
          testLng,
          null,
        ),
        throwsFootnotes('noTranslation'),
      );
    });

    test('when listening from far away then the story is locked', () async {
      await expectLater(
        endpoints.narration.getNarration(
          sessionBuilder,
          story.id!,
          'en-IN',
          testLat + 0.05,
          testLng,
          null,
        ),
        throwsFootnotes('locked'),
      );
    });
  });
}
