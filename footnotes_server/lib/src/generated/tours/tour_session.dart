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

/// A guided group tour (F8). The guide moves everyone to the next stop.
abstract class TourSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TourSession._({
    this.id,
    required this.code,
    required this.guideId,
    required this.storyIds,
    int? currentIndex,
    bool? active,
    DateTime? createdAt,
  }) : currentIndex = currentIndex ?? 0,
       active = active ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory TourSession({
    int? id,
    required String code,
    required _is.UuidValue guideId,
    required List<int> storyIds,
    int? currentIndex,
    bool? active,
    DateTime? createdAt,
  }) = _TourSessionImpl;

  factory TourSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return TourSession(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      guideId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['guideId'],
      ),
      storyIds: _inhz4pl2.Protocol().deserialize<List<int>>(
        jsonSerialization['storyIds'],
      ),
      currentIndex: jsonSerialization['currentIndex'] as int?,
      active: jsonSerialization['active'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['active']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = TourSessionTable();

  static const db = TourSessionRepository._();

  @override
  int? id;

  String code;

  _is.UuidValue guideId;

  List<int> storyIds;

  int currentIndex;

  bool active;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TourSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TourSession copyWith({
    int? id,
    String? code,
    _is.UuidValue? guideId,
    List<int>? storyIds,
    int? currentIndex,
    bool? active,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TourSession',
      if (id != null) 'id': id,
      'code': code,
      'guideId': guideId.toJson(),
      'storyIds': storyIds.toJson(),
      'currentIndex': currentIndex,
      'active': active,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static TourSessionInclude include() {
    return TourSessionInclude._();
  }

  static TourSessionIncludeList includeList({
    _is.WhereExpressionBuilder<TourSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TourSessionTable>? orderBy,
    _is.OrderByListBuilder<TourSessionTable>? orderByList,
    TourSessionInclude? include,
  }) {
    return TourSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TourSession.t),
      orderByList: orderByList?.call(TourSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TourSessionImpl extends TourSession {
  _TourSessionImpl({
    int? id,
    required String code,
    required _is.UuidValue guideId,
    required List<int> storyIds,
    int? currentIndex,
    bool? active,
    DateTime? createdAt,
  }) : super._(
         id: id,
         code: code,
         guideId: guideId,
         storyIds: storyIds,
         currentIndex: currentIndex,
         active: active,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TourSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TourSession copyWith({
    Object? id = _Undefined,
    String? code,
    _is.UuidValue? guideId,
    List<int>? storyIds,
    int? currentIndex,
    bool? active,
    DateTime? createdAt,
  }) {
    return TourSession(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      guideId: guideId ?? this.guideId,
      storyIds: storyIds ?? this.storyIds.map((e0) => e0).toList(),
      currentIndex: currentIndex ?? this.currentIndex,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class TourSessionUpdateTable extends _is.UpdateTable<TourSessionTable> {
  TourSessionUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> guideId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.guideId,
        value,
      );

  _is.ColumnValue<List<int>, List<int>> storyIds(List<int> value) =>
      _is.ColumnValue(
        table.storyIds,
        value,
      );

  _is.ColumnValue<int, int> currentIndex(int value) => _is.ColumnValue(
    table.currentIndex,
    value,
  );

  _is.ColumnValue<bool, bool> active(bool value) => _is.ColumnValue(
    table.active,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class TourSessionTable extends _is.Table<int?> {
  TourSessionTable({super.tableRelation}) : super(tableName: 'tour_session') {
    updateTable = TourSessionUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    guideId = _is.ColumnUuid(
      'guideId',
      this,
    );
    storyIds = _is.ColumnSerializable<List<int>>(
      'storyIds',
      this,
    );
    currentIndex = _is.ColumnInt(
      'currentIndex',
      this,
      hasDefault: true,
    );
    active = _is.ColumnBool(
      'active',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final TourSessionUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnUuid guideId;

  late final _is.ColumnSerializable<List<int>> storyIds;

  late final _is.ColumnInt currentIndex;

  late final _is.ColumnBool active;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    guideId,
    storyIds,
    currentIndex,
    active,
    createdAt,
  ];
}

class TourSessionInclude extends _is.IncludeObject {
  TourSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TourSession.t;
}

class TourSessionIncludeList extends _is.IncludeList {
  TourSessionIncludeList._({
    _is.WhereExpressionBuilder<TourSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TourSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TourSession.t;
}

class TourSessionRepository {
  const TourSessionRepository._();

  /// Returns a list of [TourSession]s matching the given query parameters.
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
  Future<List<TourSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TourSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TourSessionTable>? orderBy,
    _is.OrderByListBuilder<TourSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TourSession>(
      where: where?.call(TourSession.t),
      orderBy: orderBy?.call(TourSession.t),
      orderByList: orderByList?.call(TourSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TourSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TourSession.t`.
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
  _ida.Stream<List<TourSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TourSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TourSessionTable>? orderBy,
    _is.OrderByListBuilder<TourSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TourSession>(
      where: where?.call(TourSession.t),
      orderBy: orderBy?.call(TourSession.t),
      orderByList: orderByList?.call(TourSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TourSession] matching the given query parameters.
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
  Future<TourSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TourSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<TourSessionTable>? orderBy,
    _is.OrderByListBuilder<TourSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TourSession>(
      where: where?.call(TourSession.t),
      orderBy: orderBy?.call(TourSession.t),
      orderByList: orderByList?.call(TourSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TourSession] by its [id] or null if no such row exists.
  Future<TourSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TourSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TourSession]s in the list and returns the inserted rows.
  ///
  /// The returned [TourSession]s will have their `id` fields set.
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
  Future<List<TourSession>> insert(
    _is.DatabaseSession session,
    List<TourSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TourSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TourSession] and returns the inserted row.
  ///
  /// The returned [TourSession] will have its `id` field set.
  Future<TourSession> insertRow(
    _is.DatabaseSession session,
    TourSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TourSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TourSession]s in the list and returns the resulting rows.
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
  /// The returned [TourSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TourSession>> upsert(
    _is.DatabaseSession session,
    List<TourSession> rows, {
    required _is.ColumnSelections<TourSessionTable> conflictColumns,
    _is.ColumnSelections<TourSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<TourSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TourSession>(
      rows,
      conflictColumns: conflictColumns(TourSession.t),
      updateColumns: updateColumns?.call(TourSession.t),
      updateWhere: updateWhere?.call(TourSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TourSession] and returns the resulting row.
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
  /// The returned [TourSession] will have its `id` field set.
  Future<TourSession?> upsertRow(
    _is.DatabaseSession session,
    TourSession row, {
    required _is.ColumnSelections<TourSessionTable> conflictColumns,
    _is.ColumnSelections<TourSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<TourSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TourSession>(
      row,
      conflictColumns: conflictColumns(TourSession.t),
      updateColumns: updateColumns?.call(TourSession.t),
      updateWhere: updateWhere?.call(TourSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [TourSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TourSession>> update(
    _is.DatabaseSession session,
    List<TourSession> rows, {
    _is.ColumnSelections<TourSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TourSession>(
      rows,
      columns: columns?.call(TourSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TourSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TourSession> updateRow(
    _is.DatabaseSession session,
    TourSession row, {
    _is.ColumnSelections<TourSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TourSession>(
      row,
      columns: columns?.call(TourSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TourSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TourSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TourSessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TourSession>(
      id,
      columnValues: columnValues(TourSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TourSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TourSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TourSessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TourSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TourSessionTable>? orderBy,
    _is.OrderByListBuilder<TourSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TourSession>(
      columnValues: columnValues(TourSession.t.updateTable),
      where: where(TourSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TourSession.t),
      orderByList: orderByList?.call(TourSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TourSession]s in the list and returns the deleted rows.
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
  Future<List<TourSession>> delete(
    _is.DatabaseSession session,
    List<TourSession> rows, {
    _is.OrderByBuilder<TourSessionTable>? orderBy,
    _is.OrderByListBuilder<TourSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TourSession>(
      rows,
      orderBy: orderBy?.call(TourSession.t),
      orderByList: orderByList?.call(TourSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TourSession].
  Future<TourSession> deleteRow(
    _is.DatabaseSession session,
    TourSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TourSession>(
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
  Future<List<TourSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TourSessionTable> where,
    _is.OrderByBuilder<TourSessionTable>? orderBy,
    _is.OrderByListBuilder<TourSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TourSession>(
      where: where(TourSession.t),
      orderBy: orderBy?.call(TourSession.t),
      orderByList: orderByList?.call(TourSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TourSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TourSession>(
      where: where?.call(TourSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TourSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TourSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TourSession>(
      where: where(TourSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
