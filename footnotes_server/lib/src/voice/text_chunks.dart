/// Splits [text] into pieces of at most [maxLength] characters for
/// text-to-speech, breaking after sentence ends (., !, ?, the Devanagari
/// danda । and line breaks) where possible, then at spaces, and only as a
/// last resort in the middle of a word.
List<String> splitForSpeech(String text, {int maxLength = 1800}) {
  final clean = text.replaceAll(RegExp(r'[ \t]+'), ' ').trim();
  if (clean.isEmpty) return const [];
  if (clean.length <= maxLength) return [clean];

  final sentences = RegExp(
    r'[^.!?।\n]+[.!?।\n]*',
  ).allMatches(clean).map((m) => m.group(0)!.trim()).where((s) => s.isNotEmpty);

  final chunks = <String>[];
  var current = StringBuffer();
  void flush() {
    if (current.isNotEmpty) chunks.add(current.toString().trim());
    current = StringBuffer();
  }

  for (final sentence in sentences) {
    for (final piece in _hardSplit(sentence, maxLength)) {
      if (current.length + piece.length + 1 > maxLength) flush();
      if (current.isNotEmpty) current.write(' ');
      current.write(piece);
    }
  }
  flush();
  return chunks;
}

/// Splits one over-long sentence at spaces, or anywhere if it has none.
Iterable<String> _hardSplit(String sentence, int maxLength) sync* {
  var rest = sentence;
  while (rest.length > maxLength) {
    var cut = rest.lastIndexOf(' ', maxLength);
    if (cut <= 0) cut = maxLength;
    yield rest.substring(0, cut).trim();
    rest = rest.substring(cut).trim();
  }
  if (rest.isNotEmpty) yield rest;
}

/// A stable FNV-1a hash of [text] as hex, to notice when narrated text
/// changes. (String.hashCode is not stable across runs.)
String stableHash(String text) {
  var hash = 0xcbf29ce484222325;
  for (final unit in text.codeUnits) {
    hash ^= unit;
    hash = (hash * 0x100000001b3) & 0x7fffffffffffffff;
  }
  return hash.toRadixString(16);
}
