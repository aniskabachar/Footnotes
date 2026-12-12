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

import 'package:serverpod/serverpod.dart' as _is;

/// Cached text-to-speech audio for one story in one language (F3).
abstract class Narration
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Narration._({
    this.id,
    required this.storyId,
    required this.language,
    required this.textHash,
    required this.audioPath,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Narration({
    int? id,
    required int storyId,
    required String language,
    required String textHash,
    required String audioPath,
    DateTime? createdAt,
  }) = _NarrationImpl;

  factory Narration.fromJson(Map<String, dynamic> jsonSerialization) {
    return Narration(
      id: jsonSerialization['id'] as int?,
      storyId: jsonSerialization['storyId'] as int,
      language: jsonSerialization['language'] as String,
      textHash: jsonSerialization['textHash'] as String,
      audioPath: jsonSerialization['audioPath'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = NarrationTable();

  static const db = NarrationRepository._();

  @override
  int? id;

  int storyId;

  String language;

  /// Hash of the narrated text, so edited text is narrated again.
  String textHash;

  /// Path in the public file storage.
  String audioPath;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Narration]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Narration copyWith({
    int? id,
    int? storyId,
    String? language,
    String? textHash,
    String? audioPath,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Narration',
      if (id != null) 'id': id,
      'storyId': storyId,
      'language': language,
      'textHash': textHash,
      'audioPath': audioPath,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static NarrationInclude include() {
    return NarrationInclude._();
  }

  static NarrationIncludeList includeList({
    _is.WhereExpressionBuilder<NarrationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NarrationTable>? orderBy,
    _is.OrderByListBuilder<NarrationTable>? orderByList,
    NarrationInclude? include,
  }) {
    return NarrationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Narration.t),
      orderByList: orderByList?.call(Narration.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NarrationImpl extends Narration {
  _NarrationImpl({
    int? id,
    required int storyId,
    required String language,
    required String textHash,
    required String audioPath,
    DateTime? createdAt,
  }) : super._(
         id: id,
         storyId: storyId,
         language: language,
         textHash: textHash,
         audioPath: audioPath,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Narration]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Narration copyWith({
    Object? id = _Undefined,
    int? storyId,
    String? language,
    String? textHash,
    String? audioPath,
    DateTime? createdAt,
  }) {
    return Narration(
      id: id is int? ? id : this.id,
      storyId: storyId ?? this.storyId,
      language: language ?? this.language,
      textHash: textHash ?? this.textHash,
      audioPath: audioPath ?? this.audioPath,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class NarrationUpdateTable extends _is.UpdateTable<NarrationTable> {
  NarrationUpdateTable(super.table);

  _is.ColumnValue<int, int> storyId(int value) => _is.ColumnValue(
    table.storyId,
    value,
  );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> textHash(String value) => _is.ColumnValue(
    table.textHash,
    value,
  );

  _is.ColumnValue<String, String> audioPath(String value) => _is.ColumnValue(
    table.audioPath,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class NarrationTable extends _is.Table<int?> {
  NarrationTable({super.tableRelation}) : super(tableName: 'narration') {
    updateTable = NarrationUpdateTable(this);
    storyId = _is.ColumnInt(
      'storyId',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    textHash = _is.ColumnString(
      'textHash',
      this,
    );
    audioPath = _is.ColumnString(
      'audioPath',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final NarrationUpdateTable updateTable;

  late final _is.ColumnInt storyId;

  late final _is.ColumnString language;

  /// Hash of the narrated text, so edited text is narrated again.
  late final _is.ColumnString textHash;

  /// Path in the public file storage.
  late final _is.ColumnString audioPath;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    storyId,
    language,
    textHash,
    audioPath,
    createdAt,
  ];
}

class NarrationInclude extends _is.IncludeObject {
  NarrationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Narration.t;
}

class NarrationIncludeList extends _is.IncludeList {
  NarrationIncludeList._({
    _is.WhereExpressionBuilder<NarrationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Narration.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Narration.t;
}

class NarrationRepository {
  const NarrationRepository._();

  /// Returns a list of [Narration]s matching the given query parameters.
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
  Future<List<Narration>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NarrationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NarrationTable>? orderBy,
    _is.OrderByListBuilder<NarrationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Narration>(
      where: where?.call(Narration.t),
      orderBy: orderBy?.call(Narration.t),
      orderByList: orderByList?.call(Narration.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Narration]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Narration.t`.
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
  _ida.Stream<List<Narration>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NarrationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NarrationTable>? orderBy,
    _is.OrderByListBuilder<NarrationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Narration>(
      where: where?.call(Narration.t),
      orderBy: orderBy?.call(Narration.t),
      orderByList: orderByList?.call(Narration.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Narration] matching the given query parameters.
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
  Future<Narration?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NarrationTable>? where,
    int? offset,
    _is.OrderByBuilder<NarrationTable>? orderBy,
    _is.OrderByListBuilder<NarrationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Narration>(
      where: where?.call(Narration.t),
      orderBy: orderBy?.call(Narration.t),
      orderByList: orderByList?.call(Narration.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Narration] by its [id] or null if no such row exists.
  Future<Narration?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Narration>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Narration]s in the list and returns the inserted rows.
  ///
  /// The returned [Narration]s will have their `id` fields set.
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
  Future<List<Narration>> insert(
    _is.DatabaseSession session,
    List<Narration> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Narration>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Narration] and returns the inserted row.
  ///
  /// The returned [Narration] will have its `id` field set.
  Future<Narration> insertRow(
    _is.DatabaseSession session,
    Narration row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Narration>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Narration]s in the list and returns the resulting rows.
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
  /// The returned [Narration]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Narration>> upsert(
    _is.DatabaseSession session,
    List<Narration> rows, {
    required _is.ColumnSelections<NarrationTable> conflictColumns,
    _is.ColumnSelections<NarrationTable>? updateColumns,
    _is.WhereExpressionBuilder<NarrationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Narration>(
      rows,
      conflictColumns: conflictColumns(Narration.t),
      updateColumns: updateColumns?.call(Narration.t),
      updateWhere: updateWhere?.call(Narration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Narration] and returns the resulting row.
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
  /// The returned [Narration] will have its `id` field set.
  Future<Narration?> upsertRow(
    _is.DatabaseSession session,
    Narration row, {
    required _is.ColumnSelections<NarrationTable> conflictColumns,
    _is.ColumnSelections<NarrationTable>? updateColumns,
    _is.WhereExpressionBuilder<NarrationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Narration>(
      row,
      conflictColumns: conflictColumns(Narration.t),
      updateColumns: updateColumns?.call(Narration.t),
      updateWhere: updateWhere?.call(Narration.t),
      transaction: transaction,
    );
  }

  /// Updates all [Narration]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Narration>> update(
    _is.DatabaseSession session,
    List<Narration> rows, {
    _is.ColumnSelections<NarrationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Narration>(
      rows,
      columns: columns?.call(Narration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Narration]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Narration> updateRow(
    _is.DatabaseSession session,
    Narration row, {
    _is.ColumnSelections<NarrationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Narration>(
      row,
      columns: columns?.call(Narration.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Narration] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Narration?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NarrationUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Narration>(
      id,
      columnValues: columnValues(Narration.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Narration]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Narration>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NarrationUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NarrationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NarrationTable>? orderBy,
    _is.OrderByListBuilder<NarrationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Narration>(
      columnValues: columnValues(Narration.t.updateTable),
      where: where(Narration.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Narration.t),
      orderByList: orderByList?.call(Narration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Narration]s in the list and returns the deleted rows.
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
  Future<List<Narration>> delete(
    _is.DatabaseSession session,
    List<Narration> rows, {
    _is.OrderByBuilder<NarrationTable>? orderBy,
    _is.OrderByListBuilder<NarrationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Narration>(
      rows,
      orderBy: orderBy?.call(Narration.t),
      orderByList: orderByList?.call(Narration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Narration].
  Future<Narration> deleteRow(
    _is.DatabaseSession session,
    Narration row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Narration>(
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
  Future<List<Narration>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NarrationTable> where,
    _is.OrderByBuilder<NarrationTable>? orderBy,
    _is.OrderByListBuilder<NarrationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Narration>(
      where: where(Narration.t),
      orderBy: orderBy?.call(Narration.t),
      orderByList: orderByList?.call(Narration.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NarrationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Narration>(
      where: where?.call(Narration.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Narration] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NarrationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Narration>(
      where: where(Narration.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
