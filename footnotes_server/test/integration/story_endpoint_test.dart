import 'package:footnotes_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

// About 0.0001 degrees of latitude is 11 m.
const _lat = 28.6129;
const _lng = 77.2295;

Story _story(
  String title,
  double lat,
  double lng, {
  StoryStatus status = StoryStatus.approved,
  Era era = Era.colonial,
}) => Story(
  title: title,
  body: 'Body of $title',
  language: 'en-IN',
  placeName: 'Place of $title',
  latitude: lat,
  longitude: lng,
  era: era,
  sourceType: SourceType.archive,
  sourceDetail: 'Test source',
  permissionFrom: 'Test',
  status: status,
);

void main() {
  withServerpod('Given stories around a point', (sessionBuilder, endpoints) {
    late Story here; // ~0 m away
    late Story near; // ~220 m away
    late Story far; // ~5.5 km away

    setUp(() async {
      final session = sessionBuilder.build();
      here = await Story.db.insertRow(session, _story('Here', _lat, _lng));
      near = await Story.db.insertRow(
        session,
        _story('Near', _lat + 0.002, _lng, era: Era.modern),
      );
      far = await Story.db.insertRow(session, _story('Far', _lat + 0.05, _lng));
      await Story.db.insertRow(
        session,
        _story('Pending', _lat, _lng, status: StoryStatus.pending),
      );
    });

    test(
      'when listing nearby within 1 km then only approved stories in range '
      'are returned, nearest first, with the lock state',
      () async {
        final result = await endpoints.story.nearby(
          sessionBuilder,
          _lat,
          _lng,
          1000,
          null,
        );

        expect(result.map((s) => s.title), ['Here', 'Near']);
        expect(result[0].locked, isFalse);
        expect(result[1].locked, isTrue);
        expect(result[1].distanceMeters, closeTo(222, 5));
      },
    );

    test('when filtering by era then other eras are left out', () async {
      final result = await endpoints.story.nearby(
        sessionBuilder,
        _lat,
        _lng,
        1000,
        Era.modern,
      );

      expect(result.map((s) => s.id), [near.id]);
    });

    test('when the radius is huge then it is capped', () async {
      final result = await endpoints.story.nearby(
        sessionBuilder,
        _lat,
        _lng,
        1e9,
        null,
      );

      // 5.5 km is inside the 25 km cap.
      expect(result.map((s) => s.id), contains(far.id));
    });

    test('when standing at a story then getStory returns it', () async {
      final detail = await endpoints.story.getStory(
        sessionBuilder,
        here.id!,
        _lat,
        _lng,
        null,
      );

      expect(detail.story.title, 'Here');
      expect(detail.confirmations, 0);
      expect(detail.confirmedByMe, isFalse);
    });

    test(
      'when farther than the unlock radius then getStory throws locked',
      () async {
        await expectLater(
          endpoints.story.getStory(sessionBuilder, near.id!, _lat, _lng, null),
          throwsA(
            isA<FootnotesException>().having((e) => e.code, 'code', 'locked'),
          ),
        );
      },
    );

    test('when a story is pending then getStory throws notFound', () async {
      final pending = await Story.db.findFirstRow(
        sessionBuilder.build(),
        where: (t) => t.status.equals(StoryStatus.pending),
      );

      await expectLater(
        endpoints.story.getStory(
          sessionBuilder,
          pending!.id!,
          _lat,
          _lng,
          null,
        ),
        throwsA(
          isA<FootnotesException>().having((e) => e.code, 'code', 'notFound'),
        ),
      );
    });

    test('when the location is invalid then nearby throws', () async {
      await expectLater(
        endpoints.story.nearby(sessionBuilder, 200, 0, 1000, null),
        throwsA(
          isA<FootnotesException>().having(
            (e) => e.code,
            'code',
            'invalidLocation',
          ),
        ),
      );
    });
  });
}
