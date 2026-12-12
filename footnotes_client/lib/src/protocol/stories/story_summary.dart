/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../stories/era.dart' as _i7z9arx1;
import '../stories/source_type.dart' as _idsz6dd1;

/// What the map needs for one pin. Locked stories hide their content.
abstract class StorySummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StorySummary._({
    required this.id,
    required this.title,
    required this.placeName,
    required this.latitude,
    required this.longitude,
    required this.era,
    required this.sourceType,
    required this.distanceMeters,
    required this.locked,
    required this.hasThenAndNow,
    required this.hasOriginalAudio,
    required this.confirmations,
  });

  factory StorySummary({
    required int id,
    required String title,
    required String placeName,
    required double latitude,
    required double longitude,
    required _i7z9arx1.Era era,
    required _idsz6dd1.SourceType sourceType,
    required double distanceMeters,
    required bool locked,
    required bool hasThenAndNow,
    required bool hasOriginalAudio,
    required int confirmations,
  }) = _StorySummaryImpl;

  factory StorySummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return StorySummary(
      id: jsonSerialization['id'] as int,
      title: jsonSerialization['title'] as String,
      placeName: jsonSerialization['placeName'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      era: _i7z9arx1.Era.fromJson((jsonSerialization['era'] as String)),
      sourceType: _idsz6dd1.SourceType.fromJson(
        (jsonSerialization['sourceType'] as String),
      ),
      distanceMeters: (jsonSerialization['distanceMeters'] as num).toDouble(),
      locked: _isc.BoolJsonExtension.fromJson(jsonSerialization['locked']),
      hasThenAndNow: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasThenAndNow'],
      ),
      hasOriginalAudio: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasOriginalAudio'],
      ),
      confirmations: jsonSerialization['confirmations'] as int,
    );
  }

  int id;

  String title;

  String placeName;

  double latitude;

  double longitude;

  _i7z9arx1.Era era;

  _idsz6dd1.SourceType sourceType;

  /// Distance from the caller, in meters.
  double distanceMeters;

  /// True while the caller is farther away than the unlock radius.
  bool locked;

  bool hasThenAndNow;

  bool hasOriginalAudio;

  /// How many signed-in users confirmed the story (F6).
  int confirmations;

  /// Returns a shallow copy of this [StorySummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StorySummary copyWith({
    int? id,
    String? title,
    String? placeName,
    double? latitude,
    double? longitude,
    _i7z9arx1.Era? era,
    _idsz6dd1.SourceType? sourceType,
    double? distanceMeters,
    bool? locked,
    bool? hasThenAndNow,
    bool? hasOriginalAudio,
    int? confirmations,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StorySummary',
      'id': id,
      'title': title,
      'placeName': placeName,
      'latitude': latitude,
      'longitude': longitude,
      'era': era.toJson(),
      'sourceType': sourceType.toJson(),
      'distanceMeters': distanceMeters,
      'locked': locked,
      'hasThenAndNow': hasThenAndNow,
      'hasOriginalAudio': hasOriginalAudio,
      'confirmations': confirmations,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StorySummary',
      'id': id,
      'title': title,
      'placeName': placeName,
      'latitude': latitude,
      'longitude': longitude,
      'era': era.toJson(),
      'sourceType': sourceType.toJson(),
      'distanceMeters': distanceMeters,
      'locked': locked,
      'hasThenAndNow': hasThenAndNow,
      'hasOriginalAudio': hasOriginalAudio,
      'confirmations': confirmations,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StorySummaryImpl extends StorySummary {
  _StorySummaryImpl({
    required int id,
    required String title,
    required String placeName,
    required double latitude,
    required double longitude,
    required _i7z9arx1.Era era,
    required _idsz6dd1.SourceType sourceType,
    required double distanceMeters,
    required bool locked,
    required bool hasThenAndNow,
    required bool hasOriginalAudio,
    required int confirmations,
  }) : super._(
         id: id,
         title: title,
         placeName: placeName,
         latitude: latitude,
         longitude: longitude,
         era: era,
         sourceType: sourceType,
         distanceMeters: distanceMeters,
         locked: locked,
         hasThenAndNow: hasThenAndNow,
         hasOriginalAudio: hasOriginalAudio,
         confirmations: confirmations,
       );

  /// Returns a shallow copy of this [StorySummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StorySummary copyWith({
    int? id,
    String? title,
    String? placeName,
    double? latitude,
    double? longitude,
    _i7z9arx1.Era? era,
    _idsz6dd1.SourceType? sourceType,
    double? distanceMeters,
    bool? locked,
    bool? hasThenAndNow,
    bool? hasOriginalAudio,
    int? confirmations,
  }) {
    return StorySummary(
      id: id ?? this.id,
      title: title ?? this.title,
      placeName: placeName ?? this.placeName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      era: era ?? this.era,
      sourceType: sourceType ?? this.sourceType,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      locked: locked ?? this.locked,
      hasThenAndNow: hasThenAndNow ?? this.hasThenAndNow,
      hasOriginalAudio: hasOriginalAudio ?? this.hasOriginalAudio,
      confirmations: confirmations ?? this.confirmations,
    );
  }
}
