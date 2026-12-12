import 'package:footnotes_server/src/stories/geo.dart';
import 'package:footnotes_server/src/voice/text_chunks.dart';
import 'package:test/test.dart';

void main() {
  group('splitForSpeech', () {
    test('short text stays one chunk', () {
      expect(splitForSpeech('  Hello   there. ', maxLength: 100), [
        'Hello there.',
      ]);
    });

    test('empty text gives no chunks', () {
      expect(splitForSpeech('   '), isEmpty);
    });

    test('long text splits after sentences and respects the limit', () {
      final text = List.generate(
        40,
        (i) => 'Sentence number $i is here.',
      ).join(' ');
      final chunks = splitForSpeech(text, maxLength: 120);

      expect(chunks.length, greaterThan(1));
      for (final chunk in chunks) {
        expect(chunk.length, lessThanOrEqualTo(120));
        expect(chunk, endsWith('.'));
      }
      expect(chunks.join(' '), text);
    });

    test('Devanagari danda ends a sentence', () {
      final chunks = splitForSpeech(
        'यह पहला वाक्य है। यह दूसरा है।',
        maxLength: 20,
      );
      expect(chunks, ['यह पहला वाक्य है।', 'यह दूसरा है।']);
    });

    test('a sentence longer than the limit is split at spaces', () {
      final words = List.filled(50, 'word').join(' ');
      final chunks = splitForSpeech(words, maxLength: 30);
      for (final chunk in chunks) {
        expect(chunk.length, lessThanOrEqualTo(30));
        expect(chunk.startsWith(' ') || chunk.endsWith(' '), isFalse);
      }
      expect(chunks.join(' '), words);
    });

    test('a word longer than the limit is cut', () {
      final chunks = splitForSpeech('x' * 25, maxLength: 10);
      expect(chunks, ['x' * 10, 'x' * 10, 'x' * 5]);
    });
  });

  group('stableHash', () {
    test('is the same for the same text and differs for other text', () {
      expect(stableHash('Footnotes'), stableHash('Footnotes'));
      expect(stableHash('Footnotes'), isNot(stableHash('Footnote')));
    });
  });

  group('geo', () {
    test('distance of 0.001 degrees latitude is about 111 m', () {
      expect(
        distanceMeters(28.6129, 77.2295, 28.6139, 77.2295),
        closeTo(111, 1),
      );
    });

    test('bounding box contains points at the radius', () {
      const lat = 28.6129;
      const lng = 77.2295;
      final box = boundingBox(lat, lng, 1000);
      // Every edge of the box must be at least the radius away.
      expect(distanceMeters(lat, lng, box.maxLat, lng), greaterThan(1000));
      expect(distanceMeters(lat, lng, box.minLat, lng), greaterThan(1000));
      expect(distanceMeters(lat, lng, lat, box.maxLng), greaterThan(1000));
      expect(distanceMeters(lat, lng, lat, box.minLng), greaterThan(1000));
    });

    test('rejects impossible coordinates', () {
      expect(isValidLocation(91, 0), isFalse);
      expect(isValidLocation(0, 181), isFalse);
      expect(isValidLocation(double.nan, 0), isFalse);
      expect(isValidLocation(28.6, 77.2), isTrue);
    });
  });
}
