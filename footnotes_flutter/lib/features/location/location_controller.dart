import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../core/config.dart';
import '../../core/labels.dart';

/// Where the user's position comes from.
enum LocationMode {
  /// Not chosen yet: the intro asks.
  undecided,

  /// Real GPS (browser geolocation on web).
  gps,

  /// Demo mode: the user "teleports" by long-pressing the map or tapping
  /// Teleport on a story. Needed because the demo hall is not the place.
  demo,
}

class LocationState {
  const LocationState({
    this.mode = LocationMode.undecided,
    this.position,
    this.queryPoint,
    this.message,
    this.busy = false,
  });

  final LocationMode mode;

  /// The user's current position.
  final LatLng? position;

  /// The position stories were last fetched for. Only moves after
  /// [kRefetchDistanceMeters], so GPS jitter does not refetch.
  final LatLng? queryPoint;

  /// A problem to show the user, e.g. permission denied.
  final String? message;

  /// True while asking for permission or the first GPS fix.
  final bool busy;
}

final locationProvider = NotifierProvider<LocationController, LocationState>(
  LocationController.new,
);

class LocationController extends Notifier<LocationState> {
  StreamSubscription<Position>? _subscription;

  @override
  LocationState build() {
    ref.onDispose(() => _subscription?.cancel());
    return const LocationState();
  }

  /// Asks for permission and follows the real location.
  Future<void> useGps() async {
    state = LocationState(
      mode: state.mode,
      position: state.position,
      queryPoint: state.queryPoint,
      busy: true,
    );
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        _fail(
          'Location is turned off on this device. Turn it on, or explore '
          'in demo mode.',
        );
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _fail(
          'Footnotes was not allowed to use your location. Allow it in your '
          'browser or phone settings, or explore in demo mode.',
        );
        return;
      }
      final first = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      await _subscription?.cancel();
      state = LocationState(
        mode: LocationMode.gps,
        position: state.position,
        queryPoint: state.queryPoint,
      );
      _moveTo(LatLng(first.latitude, first.longitude));
      _subscription =
          Geolocator.getPositionStream(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 5,
            ),
          ).listen(
            (p) {
              if (state.mode == LocationMode.gps) {
                _moveTo(LatLng(p.latitude, p.longitude));
              }
            },
            onError: (Object e) => _fail('Lost your location: $e'),
          );
    } catch (e) {
      _fail('Could not get your location: $e');
    }
  }

  /// Switches to demo mode, starting at [at], the current position, or
  /// [kDefaultCenter].
  void useDemo([LatLng? at]) {
    _subscription?.cancel();
    _subscription = null;
    final start = at ?? state.position ?? kDefaultCenter;
    state = LocationState(
      mode: LocationMode.demo,
      position: state.position,
      queryPoint: state.queryPoint,
    );
    _moveTo(start);
  }

  /// Moves the demo position. Switches to demo mode if needed.
  void teleport(LatLng to) {
    if (state.mode != LocationMode.demo) {
      useDemo(to);
    } else {
      _moveTo(to);
    }
  }

  void _moveTo(LatLng p) {
    final query = state.queryPoint;
    final refetch =
        query == null || metersBetween(query, p) > kRefetchDistanceMeters;
    state = LocationState(
      mode: state.mode,
      position: p,
      queryPoint: refetch ? p : query,
    );
  }

  void _fail(String message) {
    state = LocationState(
      mode: state.mode,
      position: state.position,
      queryPoint: state.queryPoint,
      message: message,
    );
  }
}
