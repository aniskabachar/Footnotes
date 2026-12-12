import 'package:latlong2/latlong.dart';

/// Where the map opens before a location is known, and where demo mode
/// starts. Set this to the place your stories are about.
const kDefaultCenter = LatLng(28.6129, 77.2295);

/// Must match `StoryEndpoint.unlockRadiusMeters` on the server.
const kUnlockRadiusMeters = 50.0;

/// How far around the user stories are listed.
const kSearchRadiusMeters = 3000.0;

/// Stories are fetched again after moving this far.
const kRefetchDistanceMeters = 20.0;
