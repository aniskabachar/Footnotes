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
import 'dart:async' as _ida;

import 'package:footnotes_server/src/generated/protocol.dart' as _inhz4pl2;
import 'package:serverpod/serverpod.dart' as _is;

import '../stories/era.dart' as _i7z9arx1;
import '../stories/source_type.dart' as _idsz6dd1;
import '../stories/story_status.dart' as _i4vqvomt;

/// A story pinned to a real place.
abstract class Story implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    this.authorId,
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
    _is.UuidValue? authorId,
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
          : _inhz4pl2.Protocol().deserialize<Map<String, String>>(
              jsonSerialization['translations'],
            ),
      authorId: jsonSerialization['authorId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['authorId']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = StoryTable();

  static const db = StoryRepository._();

  @override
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

  /// Auth user id of the contributor. Null for seeded stories. Never sent to
  /// the app.
  _is.UuidValue? authorId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
        const _is.$UndefinedMap<String, String>(),
    _is.UuidValue? authorId = const _is.$UndefinedUuidValue(),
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
      if (authorId != null) 'authorId': authorId?.toJson(),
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

  static StoryInclude include() {
    return StoryInclude._();
  }

  static StoryIncludeList includeList({
    _is.WhereExpressionBuilder<StoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    StoryInclude? include,
  }) {
    return StoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
    _is.UuidValue? authorId,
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
         authorId: authorId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
        const _is.$UndefinedMap<String, String>(),
    _is.UuidValue? authorId = const _is.$UndefinedUuidValue(),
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
      translations: translations is _is.UndefinedSentinel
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
      authorId: authorId is _is.UndefinedSentinel ? this.authorId : authorId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StoryUpdateTable extends _is.UpdateTable<StoryTable> {
  StoryUpdateTable(super.table);

  _is.ColumnValue<String, String> seedKey(String? value) => _is.ColumnValue(
    table.seedKey,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> placeName(String value) => _is.ColumnValue(
    table.placeName,
    value,
  );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<_i7z9arx1.Era, _i7z9arx1.Era> era(_i7z9arx1.Era value) =>
      _is.ColumnValue(
        table.era,
        value,
      );

  _is.ColumnValue<_idsz6dd1.SourceType, _idsz6dd1.SourceType> sourceType(
    _idsz6dd1.SourceType value,
  ) => _is.ColumnValue(
    table.sourceType,
    value,
  );

  _is.ColumnValue<String, String> sourceDetail(String value) => _is.ColumnValue(
    table.sourceDetail,
    value,
  );

  _is.ColumnValue<String, String> permissionFrom(String value) =>
      _is.ColumnValue(
        table.permissionFrom,
        value,
      );

  _is.ColumnValue<String, String> thenPhotoUrl(String? value) =>
      _is.ColumnValue(
        table.thenPhotoUrl,
        value,
      );

  _is.ColumnValue<String, String> nowPhotoUrl(String? value) => _is.ColumnValue(
    table.nowPhotoUrl,
    value,
  );

  _is.ColumnValue<String, String> originalAudioUrl(String? value) =>
      _is.ColumnValue(
        table.originalAudioUrl,
        value,
      );

  _is.ColumnValue<String, String> permissionAudioUrl(String? value) =>
      _is.ColumnValue(
        table.permissionAudioUrl,
        value,
      );

  _is.ColumnValue<_i4vqvomt.StoryStatus, _i4vqvomt.StoryStatus> status(
    _i4vqvomt.StoryStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<Map<String, String>, Map<String, String>> translations(
    Map<String, String>? value,
  ) => _is.ColumnValue(
    table.translations,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authorId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.authorId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class StoryTable extends _is.Table<int?> {
  StoryTable({super.tableRelation}) : super(tableName: 'story') {
    updateTable = StoryUpdateTable(this);
    seedKey = _is.ColumnString(
      'seedKey',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    placeName = _is.ColumnString(
      'placeName',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    era = _is.ColumnEnum(
      'era',
      this,
      _is.EnumSerialization.byName,
    );
    sourceType = _is.ColumnEnum(
      'sourceType',
      this,
      _is.EnumSerialization.byName,
    );
    sourceDetail = _is.ColumnString(
      'sourceDetail',
      this,
    );
    permissionFrom = _is.ColumnString(
      'permissionFrom',
      this,
    );
    thenPhotoUrl = _is.ColumnString(
      'thenPhotoUrl',
      this,
    );
    nowPhotoUrl = _is.ColumnString(
      'nowPhotoUrl',
      this,
    );
    originalAudioUrl = _is.ColumnString(
      'originalAudioUrl',
      this,
    );
    permissionAudioUrl = _is.ColumnString(
      'permissionAudioUrl',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    translations = _is.ColumnSerializable<Map<String, String>>(
      'translations',
      this,
    );
    authorId = _is.ColumnUuid(
      'authorId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final StoryUpdateTable updateTable;

  /// Stable key for stories loaded from the seed file. Null for user-submitted stories.
  late final _is.ColumnString seedKey;

  late final _is.ColumnString title;

  /// Story text, or the edited transcript of an oral history.
  late final _is.ColumnString body;

  /// BCP-47 language code of [body], e.g. en-IN or hi-IN.
  late final _is.ColumnString language;

  late final _is.ColumnString placeName;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnEnum<_i7z9arx1.Era> era;

  late final _is.ColumnEnum<_idsz6dd1.SourceType> sourceType;

  /// Book + page, archive file number, URL, or the speaker's name.
  late final _is.ColumnString sourceDetail;

  /// Who allowed the story to be shared.
  late final _is.ColumnString permissionFrom;

  late final _is.ColumnString thenPhotoUrl;

  late final _is.ColumnString nowPhotoUrl;

  /// The speaker's own voice (F4).
  late final _is.ColumnString originalAudioUrl;

  /// Recorded permission clip (F4).
  late final _is.ColumnString permissionAudioUrl;

  late final _is.ColumnEnum<_i4vqvomt.StoryStatus> status;

  /// Human translations of [body], keyed by BCP-47 language code. Narration
  /// (F3) is offered in [language] plus each of these.
  late final _is.ColumnSerializable<Map<String, String>> translations;

  /// Auth user id of the contributor. Null for seeded stories. Never sent to
  /// the app.
  late final _is.ColumnUuid authorId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    seedKey,
    title,
    body,
    language,
    placeName,
    latitude,
    longitude,
    era,
    sourceType,
    sourceDetail,
    permissionFrom,
    thenPhotoUrl,
    nowPhotoUrl,
    originalAudioUrl,
    permissionAudioUrl,
    status,
    translations,
    authorId,
    createdAt,
  ];
}

class StoryInclude extends _is.IncludeObject {
  StoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Story.t;
}

class StoryIncludeList extends _is.IncludeList {
  StoryIncludeList._({
    _is.WhereExpressionBuilder<StoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Story.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Story.t;
}

class StoryRepository {
  const StoryRepository._();

  /// Returns a list of [Story]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Story>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Story>(
      where: where?.call(Story.t),
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Story]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Story.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Story>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Story>(
      where: where?.call(Story.t),
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Story] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Story?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTable>? where,
    int? offset,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Story>(
      where: where?.call(Story.t),
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Story] by its [id] or null if no such row exists.
  Future<Story?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Story>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Story]s in the list and returns the inserted rows.
  ///
  /// The returned [Story]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Story>> insert(
    _is.DatabaseSession session,
    List<Story> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Story>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Story] and returns the inserted row.
  ///
  /// The returned [Story] will have its `id` field set.
  Future<Story> insertRow(
    _is.DatabaseSession session,
    Story row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Story>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Story]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Story]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Story>> upsert(
    _is.DatabaseSession session,
    List<Story> rows, {
    required _is.ColumnSelections<StoryTable> conflictColumns,
    _is.ColumnSelections<StoryTable>? updateColumns,
    _is.WhereExpressionBuilder<StoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Story>(
      rows,
      conflictColumns: conflictColumns(Story.t),
      updateColumns: updateColumns?.call(Story.t),
      updateWhere: updateWhere?.call(Story.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Story] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Story] will have its `id` field set.
  Future<Story?> upsertRow(
    _is.DatabaseSession session,
    Story row, {
    required _is.ColumnSelections<StoryTable> conflictColumns,
    _is.ColumnSelections<StoryTable>? updateColumns,
    _is.WhereExpressionBuilder<StoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Story>(
      row,
      conflictColumns: conflictColumns(Story.t),
      updateColumns: updateColumns?.call(Story.t),
      updateWhere: updateWhere?.call(Story.t),
      transaction: transaction,
    );
  }

  /// Updates all [Story]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Story>> update(
    _is.DatabaseSession session,
    List<Story> rows, {
    _is.ColumnSelections<StoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Story>(
      rows,
      columns: columns?.call(Story.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Story]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Story> updateRow(
    _is.DatabaseSession session,
    Story row, {
    _is.ColumnSelections<StoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Story>(
      row,
      columns: columns?.call(Story.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Story] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Story?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StoryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Story>(
      id,
      columnValues: columnValues(Story.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Story]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Story>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StoryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Story>(
      columnValues: columnValues(Story.t.updateTable),
      where: where(Story.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Story]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Story>> delete(
    _is.DatabaseSession session,
    List<Story> rows, {
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Story>(
      rows,
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Story].
  Future<Story> deleteRow(
    _is.DatabaseSession session,
    Story row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Story>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Story>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StoryTable> where,
    _is.OrderByBuilder<StoryTable>? orderBy,
    _is.OrderByListBuilder<StoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Story>(
      where: where(Story.t),
      orderBy: orderBy?.call(Story.t),
      orderByList: orderByList?.call(Story.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Story>(
      where: where?.call(Story.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Story] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Story>(
      where: where(Story.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
