import 'package:footnotes_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

StoryDraft _draft({
  required String permissionAudioPath,
  String? originalAudioPath,
}) => StoryDraft(
  title: 'The old well',
  body: 'My grandmother drew water here every morning.',
  language: 'hi-IN',
  placeName: 'Old well',
  latitude: testLat,
  longitude: testLng,
  era: Era.postIndependence,
  sourceType: SourceType.familyMemory,
  sourceDetail: 'Told by Kamla Devi, 82',
  permissionFrom: 'Kamla Devi',
  permissionAudioPath: permissionAudioPath,
  originalAudioPath: originalAudioPath,
);

void main() {
  withServerpod('Given a contributor', (sessionBuilder, endpoints) {
    late TestSessionBuilder alice;

    setUp(() => alice = signedIn(sessionBuilder, aliceId));

    test('when signed out then uploads need sign-in', () async {
      await expectLater(
        endpoints.contribute.uploadTicket(
          sessionBuilder,
          'storyAudio',
          'wav',
          1000,
        ),
        throwsFootnotes('signInRequired'),
      );
    });

    test(
      'when asking for a wrong kind, type or size then it is refused',
      () async {
        await expectLater(
          endpoints.contribute.uploadTicket(alice, 'video', 'mp4', 1000),
          throwsFootnotes('invalidInput'),
        );
        await expectLater(
          endpoints.contribute.uploadTicket(alice, 'storyAudio', 'exe', 1000),
          throwsFootnotes('invalidInput'),
        );
        await expectLater(
          endpoints.contribute.uploadTicket(
            alice,
            'thenPhoto',
            'jpg',
            50 * 1024 * 1024,
          ),
          throwsFootnotes('invalidInput'),
        );
      },
    );

    test('when asking for an upload then it goes to her own folder', () async {
      final ticket = await endpoints.contribute.uploadTicket(
        alice,
        'storyAudio',
        'wav',
        1000,
      );

      expect(ticket.path, startsWith('contributions/$aliceId/'));
      expect(ticket.path, endsWith('-storyAudio.wav'));
      expect(ticket.description, isNotEmpty);
    });

    test(
      'when submitting with an uploaded permission clip then the story is '
      'pending and listed as hers',
      () async {
        final path = 'contributions/$aliceId/abc-permissionAudio.wav';
        await storeTestFile(sessionBuilder, path);

        final story = await endpoints.contribute.submit(
          alice,
          _draft(permissionAudioPath: path),
        );

        expect(story.status, StoryStatus.pending);
        expect(story.permissionAudioUrl, contains('permissionAudio.wav'));
        final mine = await endpoints.contribute.myStories(alice);
        expect(mine.map((s) => s.id), [story.id]);
        expect(
          await endpoints.contribute.myStories(signedIn(sessionBuilder, bobId)),
          isEmpty,
        );
      },
    );

    test('when using someone else\'s file then it is forbidden', () async {
      final path = 'contributions/$bobId/abc-permissionAudio.wav';
      await storeTestFile(sessionBuilder, path);

      await expectLater(
        endpoints.contribute.submit(alice, _draft(permissionAudioPath: path)),
        throwsFootnotes('forbidden'),
      );
    });

    test(
      'when the permission clip was never uploaded then it is refused',
      () async {
        await expectLater(
          endpoints.contribute.submit(
            alice,
            _draft(
              permissionAudioPath: 'contributions/$aliceId/missing.wav',
            ),
          ),
          throwsFootnotes('invalidInput'),
        );
      },
    );

    test('when transcribing without a voice key then it says so', () async {
      final path = 'contributions/$aliceId/abc-storyAudio.wav';
      await storeTestFile(sessionBuilder, path);

      await expectLater(
        endpoints.contribute.transcribe(alice, path, 'hi-IN'),
        throwsFootnotes('voiceUnavailable'),
      );
    });
  });
}
