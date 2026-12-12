import 'dart:math' as math;

/// Mean Earth radius in meters.
const double _earthRadiusMeters = 6371000;

/// Meters per degree of latitude on the same sphere [distanceMeters] uses.
const double _metersPerDegreeLat = 2 * math.pi * _earthRadiusMeters / 360;

/// The box is only a pre-filter for the exact distance check, so it is made
/// a little larger than the radius to never miss a point near its edge.
const double _boxMargin = 1.05;

/// Great-circle distance between two points, in meters (haversine formula).
double distanceMeters(double lat1, double lng1, double lat2, double lng2) {
  final dLat = _toRadians(lat2 - lat1);
  final dLng = _toRadians(lng2 - lng1);
  final a =
      math.pow(math.sin(dLat / 2), 2) +
      math.cos(_toRadians(lat1)) *
          math.cos(_toRadians(lat2)) *
          math.pow(math.sin(dLng / 2), 2);
  return 2 * _earthRadiusMeters * math.asin(math.sqrt(a));
}

/// A latitude/longitude box that contains every point within [radiusMeters]
/// of the center. Used to narrow the database query before the exact
/// distance check.
({double minLat, double maxLat, double minLng, double maxLng}) boundingBox(
  double latitude,
  double longitude,
  double radiusMeters,
) {
  final dLat = radiusMeters * _boxMargin / _metersPerDegreeLat;
  final cosLat = math.cos(_toRadians(latitude)).abs();
  // Near the poles a degree of longitude shrinks to nothing: cover them all.
  final dLng = cosLat < 1e-6
      ? 180.0
      : radiusMeters * _boxMargin / (_metersPerDegreeLat * cosLat);
  return (
    minLat: latitude - dLat,
    maxLat: latitude + dLat,
    minLng: longitude - dLng,
    maxLng: longitude + dLng,
  );
}

/// Whether the pair is a valid coordinate.
bool isValidLocation(double latitude, double longitude) =>
    latitude.isFinite &&
    longitude.isFinite &&
    latitude >= -90 &&
    latitude <= 90 &&
    longitude >= -180 &&
    longitude <= 180;

double _toRadians(double degrees) => degrees * math.pi / 180;
