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

/// A new oral-history story from a signed-in user (F4). Paths come from
/// UploadTicket.
abstract class StoryDraft
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StoryDraft._({
    required this.title,
    required this.body,
    required this.language,
    required this.placeName,
    required this.latitude,
    required this.longitude,
    required this.era,
    required this.sourceType,
    required this.sourceDetail,
    required this.permissionFrom,
    required this.permissionAudioPath,
    this.originalAudioPath,
    this.thenPhotoPath,
    this.nowPhotoPath,
  });

  factory StoryDraft({
    required String title,
    required String body,
    required String language,
    required String placeName,
    required double latitude,
    required double longitude,
    required _i7z9arx1.Era era,
    required _idsz6dd1.SourceType sourceType,
    required String sourceDetail,
    required String permissionFrom,
    required String permissionAudioPath,
    String? originalAudioPath,
    String? thenPhotoPath,
    String? nowPhotoPath,
  }) = _StoryDraftImpl;

  factory StoryDraft.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoryDraft(
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      language: jsonSerialization['language'] as String,
      placeName: jsonSerialization['placeName'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      era: _i7z9arx1.Era.fromJson((jsonSerialization['era'] as String)),
      sourceType: _idsz6dd1.SourceType.fromJson(
        (jsonSerialization['sourceType'] as String),
      ),
      sourceDetail: jsonSerialization['sourceDetail'] as String,
      permissionFrom: jsonSerialization['permissionFrom'] as String,
      permissionAudioPath: jsonSerialization['permissionAudioPath'] as String,
      originalAudioPath: jsonSerialization['originalAudioPath'] as String?,
      thenPhotoPath: jsonSerialization['thenPhotoPath'] as String?,
      nowPhotoPath: jsonSerialization['nowPhotoPath'] as String?,
    );
  }

  String title;

  String body;

  String language;

  String placeName;

  double latitude;

  double longitude;

  _i7z9arx1.Era era;

  _idsz6dd1.SourceType sourceType;

  String sourceDetail;

  String permissionFrom;

  /// Required: the recorded permission clip.
  String permissionAudioPath;

  String? originalAudioPath;

  String? thenPhotoPath;

  String? nowPhotoPath;

  /// Returns a shallow copy of this [StoryDraft]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StoryDraft copyWith({
    String? title,
    String? body,
    String? language,
    String? placeName,
    double? latitude,
    double? longitude,
    _i7z9arx1.Era? era,
    _idsz6dd1.SourceType? sourceType,
    String? sourceDetail,
    String? permissionFrom,
    String? permissionAudioPath,
    String? originalAudioPath,
    String? thenPhotoPath,
    String? nowPhotoPath,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoryDraft',
      'title': title,
      'body': body,
      'language': language,
      'placeName': placeName,
      'latitude': latitude,
      'longitude': longitude,
      'era': era.toJson(),
      'sourceType': sourceType.toJson(),
      'sourceDetail': sourceDetail,
      'permissionFrom': permissionFrom,
      'permissionAudioPath': permissionAudioPath,
      if (originalAudioPath != null) 'originalAudioPath': originalAudioPath,
      if (thenPhotoPath != null) 'thenPhotoPath': thenPhotoPath,
      if (nowPhotoPath != null) 'nowPhotoPath': nowPhotoPath,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoryDraft',
      'title': title,
      'body': body,
      'language': language,
      'placeName': placeName,
      'latitude': latitude,
      'longitude': longitude,
      'era': era.toJson(),
      'sourceType': sourceType.toJson(),
      'sourceDetail': sourceDetail,
      'permissionFrom': permissionFrom,
      'permissionAudioPath': permissionAudioPath,
      if (originalAudioPath != null) 'originalAudioPath': originalAudioPath,
      if (thenPhotoPath != null) 'thenPhotoPath': thenPhotoPath,
      if (nowPhotoPath != null) 'nowPhotoPath': nowPhotoPath,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoryDraftImpl extends StoryDraft {
  _StoryDraftImpl({
    required String title,
    required String body,
    required String language,
    required String placeName,
    required double latitude,
    required double longitude,
    required _i7z9arx1.Era era,
    required _idsz6dd1.SourceType sourceType,
    required String sourceDetail,
    required String permissionFrom,
    required String permissionAudioPath,
    String? originalAudioPath,
    String? thenPhotoPath,
    String? nowPhotoPath,
  }) : super._(
         title: title,
         body: body,
         language: language,
         placeName: placeName,
         latitude: latitude,
         longitude: longitude,
         era: era,
         sourceType: sourceType,
         sourceDetail: sourceDetail,
         permissionFrom: permissionFrom,
         permissionAudioPath: permissionAudioPath,
         originalAudioPath: originalAudioPath,
         thenPhotoPath: thenPhotoPath,
         nowPhotoPath: nowPhotoPath,
       );

  /// Returns a shallow copy of this [StoryDraft]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StoryDraft copyWith({
    String? title,
    String? body,
    String? language,
    String? placeName,
    double? latitude,
    double? longitude,
    _i7z9arx1.Era? era,
    _idsz6dd1.SourceType? sourceType,
    String? sourceDetail,
    String? permissionFrom,
    String? permissionAudioPath,
    Object? originalAudioPath = _Undefined,
    Object? thenPhotoPath = _Undefined,
    Object? nowPhotoPath = _Undefined,
  }) {
    return StoryDraft(
      title: title ?? this.title,
      body: body ?? this.body,
      language: language ?? this.language,
      placeName: placeName ?? this.placeName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      era: era ?? this.era,
      sourceType: sourceType ?? this.sourceType,
      sourceDetail: sourceDetail ?? this.sourceDetail,
      permissionFrom: permissionFrom ?? this.permissionFrom,
      permissionAudioPath: permissionAudioPath ?? this.permissionAudioPath,
      originalAudioPath: originalAudioPath is String?
          ? originalAudioPath
          : this.originalAudioPath,
      thenPhotoPath: thenPhotoPath is String?
          ? thenPhotoPath
          : this.thenPhotoPath,
      nowPhotoPath: nowPhotoPath is String? ? nowPhotoPath : this.nowPhotoPath,
    );
  }
}
