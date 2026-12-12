import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:footnotes_client/footnotes_client.dart';

import '../../client.dart';
import '../../core/config.dart';
import '../location/location_controller.dart';

/// Approved stories around the user, nearest first (as of the last fetch).
final nearbyStoriesProvider = FutureProvider<List<StorySummary>>((ref) async {
  final point = ref.watch(locationProvider.select((s) => s.queryPoint));
  if (point == null) return const [];
  return client.story.nearby(
    point.latitude,
    point.longitude,
    kSearchRadiusMeters,
    null,
  );
});
