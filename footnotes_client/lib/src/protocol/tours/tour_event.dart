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

/// The state of a tour, sent to every phone in it (F8).
abstract class TourEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TourEvent._({
    required this.code,
    required this.stopIndex,
    required this.stopCount,
    required this.storyId,
    required this.title,
    required this.placeName,
    required this.active,
    required this.isGuide,
  });

  factory TourEvent({
    required String code,
    required int stopIndex,
    required int stopCount,
    required int storyId,
    required String title,
    required String placeName,
    required bool active,
    required bool isGuide,
  }) = _TourEventImpl;

  factory TourEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return TourEvent(
      code: jsonSerialization['code'] as String,
      stopIndex: jsonSerialization['stopIndex'] as int,
      stopCount: jsonSerialization['stopCount'] as int,
      storyId: jsonSerialization['storyId'] as int,
      title: jsonSerialization['title'] as String,
      placeName: jsonSerialization['placeName'] as String,
      active: _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
      isGuide: _isc.BoolJsonExtension.fromJson(jsonSerialization['isGuide']),
    );
  }

  String code;

  /// Zero-based index of the current stop.
  int stopIndex;

  int stopCount;

  int storyId;

  String title;

  String placeName;

  bool active;

  /// True for the phone that created the tour.
  bool isGuide;

  /// Returns a shallow copy of this [TourEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TourEvent copyWith({
    String? code,
    int? stopIndex,
    int? stopCount,
    int? storyId,
    String? title,
    String? placeName,
    bool? active,
    bool? isGuide,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TourEvent',
      'code': code,
      'stopIndex': stopIndex,
      'stopCount': stopCount,
      'storyId': storyId,
      'title': title,
      'placeName': placeName,
      'active': active,
      'isGuide': isGuide,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TourEvent',
      'code': code,
      'stopIndex': stopIndex,
      'stopCount': stopCount,
      'storyId': storyId,
      'title': title,
      'placeName': placeName,
      'active': active,
      'isGuide': isGuide,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TourEventImpl extends TourEvent {
  _TourEventImpl({
    required String code,
    required int stopIndex,
    required int stopCount,
    required int storyId,
    required String title,
    required String placeName,
    required bool active,
    required bool isGuide,
  }) : super._(
         code: code,
         stopIndex: stopIndex,
         stopCount: stopCount,
         storyId: storyId,
         title: title,
         placeName: placeName,
         active: active,
         isGuide: isGuide,
       );

  /// Returns a shallow copy of this [TourEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TourEvent copyWith({
    String? code,
    int? stopIndex,
    int? stopCount,
    int? storyId,
    String? title,
    String? placeName,
    bool? active,
    bool? isGuide,
  }) {
    return TourEvent(
      code: code ?? this.code,
      stopIndex: stopIndex ?? this.stopIndex,
      stopCount: stopCount ?? this.stopCount,
      storyId: storyId ?? this.storyId,
      title: title ?? this.title,
      placeName: placeName ?? this.placeName,
      active: active ?? this.active,
      isGuide: isGuide ?? this.isGuide,
    );
  }
}
