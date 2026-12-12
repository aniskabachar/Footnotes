import 'package:footnotes_client/footnotes_client.dart';
import 'package:latlong2/latlong.dart';

const _distance = Distance();

double metersBetween(LatLng a, LatLng b) =>
    _distance.as(LengthUnit.Meter, a, b);

String formatDistance(double meters) => meters < 1000
    ? '${meters.round()} m'
    : '${(meters / 1000).toStringAsFixed(1)} km';

String eraLabel(Era era) => switch (era) {
  Era.before1800 => 'Before 1800',
  Era.colonial => '1800–1947',
  Era.postIndependence => '1947–1990',
  Era.modern => '1990–today',
};

String sourceLabel(SourceType source) => switch (source) {
  SourceType.archive => 'Archive',
  SourceType.eyewitness => 'Eyewitness',
  SourceType.familyMemory => 'Family memory',
  SourceType.book => 'Book',
  SourceType.news => 'News',
  SourceType.website => 'Website',
};

/// Superscript digits for footnote marks, e.g. 12 -> "¹²".
String superscript(int n) {
  const digits = ['⁰', '¹', '²', '³', '⁴', '⁵', '⁶', '⁷', '⁸', '⁹'];
  return n.toString().split('').map((d) => digits[int.parse(d)]).join();
}

/// Languages Gnani can speak and transcribe, with their own names.
const voiceLanguages = <String, String>{
  'en-IN': 'English',
  'hi-IN': 'हिन्दी',
  'bn-IN': 'বাংলা',
  'gu-IN': 'ગુજરાતી',
  'kn-IN': 'ಕನ್ನಡ',
  'ml-IN': 'മലയാളം',
  'mr-IN': 'मराठी',
  'pa-IN': 'ਪੰਜਾਬੀ',
  'ta-IN': 'தமிழ்',
  'te-IN': 'తెలుగు',
};

String languageName(String code) => voiceLanguages[code] ?? code;

String formatClock(Duration d) =>
    '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';
