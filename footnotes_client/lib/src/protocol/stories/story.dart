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
import 'package:footnotes_client/src/protocol/protocol.dart' as _inp8d8ef;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../stories/era.dart' as _i7z9arx1;
import '../stories/source_type.dart' as _idsz6dd1;
import '../stories/story_status.dart' as _i4vqvomt;

/// A story pinned to a real place.
abstract class Story
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Story._({
    this.id,
    this.seedKey,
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
    this.thenPhotoUrl,
    this.nowPhotoUrl,
    this.originalAudioUrl,
    this.permissionAudioUrl,
    _i4vqvomt.StoryStatus? status,
    this.translations,
    DateTime? createdAt,
  }) : status = status ?? _i4vqvomt.StoryStatus.pending,
       createdAt = createdAt ?? DateTime.now();

  factory Story({
    int? id,
    String? seedKey,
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
    String? thenPhotoUrl,
    String? nowPhotoUrl,
    String? originalAudioUrl,
    String? permissionAudioUrl,
    _i4vqvomt.StoryStatus? status,
    Map<String, String>? translations,
    DateTime? createdAt,
  }) = _StoryImpl;

  factory Story.fromJson(Map<String, dynamic> jsonSerialization) {
    return Story(
      id: jsonSerialization['id'] as int?,
      seedKey: jsonSerialization['seedKey'] as String?,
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
      thenPhotoUrl: jsonSerialization['thenPhotoUrl'] as String?,
      nowPhotoUrl: jsonSerialization['nowPhotoUrl'] as String?,
      originalAudioUrl: jsonSerialization['originalAudioUrl'] as String?,
      permissionAudioUrl: jsonSerialization['permissionAudioUrl'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _i4vqvomt.StoryStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      translations: jsonSerialization['translations'] == null
          ? null
          : _inp8d8ef.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['translations'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Stable key for stories loaded from the seed file. Null for user-submitted stories.
  String? seedKey;

  String title;

  /// Story text, or the edited transcript of an oral history.
  String body;

  /// BCP-47 language code of [body], e.g. en-IN or hi-IN.
  String language;

  String placeName;

  double latitude;

  double longitude;

  _i7z9arx1.Era era;

  _idsz6dd1.SourceType sourceType;

  /// Book + page, archive file number, URL, or the speaker's name.
  String sourceDetail;

  /// Who allowed the story to be shared.
  String permissionFrom;

  String? thenPhotoUrl;

  String? nowPhotoUrl;

  /// The speaker's own voice (F4).
  String? originalAudioUrl;

  /// Recorded permission clip (F4).
  String? permissionAudioUrl;

  _i4vqvomt.StoryStatus status;

  /// Human translations of [body], keyed by BCP-47 language code. Narration
  /// (F3) is offered in [language] plus each of these.
  Map<String, String>? translations;

  DateTime createdAt;

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Story copyWith({
    int? id,
    String? seedKey,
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
    String? thenPhotoUrl,
    String? nowPhotoUrl,
    String? originalAudioUrl,
    String? permissionAudioUrl,
    _i4vqvomt.StoryStatus? status,
    Map<String, String>? translations =
        const _isc.$UndefinedMap<String, String>(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      if (seedKey != null) 'seedKey': seedKey,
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
      if (thenPhotoUrl != null) 'thenPhotoUrl': thenPhotoUrl,
      if (nowPhotoUrl != null) 'nowPhotoUrl': nowPhotoUrl,
      if (originalAudioUrl != null) 'originalAudioUrl': originalAudioUrl,
      if (permissionAudioUrl != null) 'permissionAudioUrl': permissionAudioUrl,
      'status': status.toJson(),
      if (translations != null) 'translations': translations?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      if (seedKey != null) 'seedKey': seedKey,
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
      if (thenPhotoUrl != null) 'thenPhotoUrl': thenPhotoUrl,
      if (nowPhotoUrl != null) 'nowPhotoUrl': nowPhotoUrl,
      if (originalAudioUrl != null) 'originalAudioUrl': originalAudioUrl,
      if (permissionAudioUrl != null) 'permissionAudioUrl': permissionAudioUrl,
      'status': status.toJson(),
      if (translations != null) 'translations': translations?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoryImpl extends Story {
  _StoryImpl({
    int? id,
    String? seedKey,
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
    String? thenPhotoUrl,
    String? nowPhotoUrl,
    String? originalAudioUrl,
    String? permissionAudioUrl,
    _i4vqvomt.StoryStatus? status,
    Map<String, String>? translations,
    DateTime? createdAt,
  }) : super._(
         id: id,
         seedKey: seedKey,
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
         thenPhotoUrl: thenPhotoUrl,
         nowPhotoUrl: nowPhotoUrl,
         originalAudioUrl: originalAudioUrl,
         permissionAudioUrl: permissionAudioUrl,
         status: status,
         translations: translations,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Story copyWith({
    Object? id = _Undefined,
    Object? seedKey = _Undefined,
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
    Object? thenPhotoUrl = _Undefined,
    Object? nowPhotoUrl = _Undefined,
    Object? originalAudioUrl = _Undefined,
    Object? permissionAudioUrl = _Undefined,
    _i4vqvomt.StoryStatus? status,
    Map<String, String>? translations =
        const _isc.$UndefinedMap<String, String>(),
    DateTime? createdAt,
  }) {
    return Story(
      id: id is int? ? id : this.id,
      seedKey: seedKey is String? ? seedKey : this.seedKey,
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
      thenPhotoUrl: thenPhotoUrl is String? ? thenPhotoUrl : this.thenPhotoUrl,
      nowPhotoUrl: nowPhotoUrl is String? ? nowPhotoUrl : this.nowPhotoUrl,
      originalAudioUrl: originalAudioUrl is String?
          ? originalAudioUrl
          : this.originalAudioUrl,
      permissionAudioUrl: permissionAudioUrl is String?
          ? permissionAudioUrl
          : this.permissionAudioUrl,
      status: status ?? this.status,
      translations: translations is _isc.UndefinedSentinel
          ? this.translations?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            )
          : translations,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
