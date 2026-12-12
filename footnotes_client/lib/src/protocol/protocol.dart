/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:footnotes_client/src/protocol/community/question_thread.dart'
    as _ibcsxehe;
import 'package:footnotes_client/src/protocol/stories/story.dart' as _i08uoyfg;
import 'package:footnotes_client/src/protocol/stories/story_summary.dart'
    as _itnd6qxh;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'community/answer.dart' as _i8f87p4k;
import 'community/confirmation.dart' as _ioo3oi5w;
import 'community/question.dart' as _iqlxevjc;
import 'community/question_thread.dart' as _iw4dwxoq;
import 'stories/era.dart' as _icd8hatx;
import 'stories/footnotes_exception.dart' as _iufuziqn;
import 'stories/source_type.dart' as _izdnx0f8;
import 'stories/story.dart' as _i8bw49ge;
import 'stories/story_detail.dart' as _iojxthpz;
import 'stories/story_draft.dart' as _i2nzebko;
import 'stories/story_status.dart' as _id3z6r0j;
import 'stories/story_summary.dart' as _ivo5t5fs;
import 'stories/upload_ticket.dart' as _i8n9tux4;
import 'tours/tour_event.dart' as _igz447di;
export 'community/answer.dart';
export 'community/confirmation.dart';
export 'community/question.dart';
export 'community/question_thread.dart';
export 'stories/era.dart';
export 'stories/footnotes_exception.dart';
export 'stories/source_type.dart';
export 'stories/story.dart';
export 'stories/story_detail.dart';
export 'stories/story_draft.dart';
export 'stories/story_status.dart';
export 'stories/story_summary.dart';
export 'stories/upload_ticket.dart';
export 'tours/tour_event.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i8f87p4k.Answer>,
          _isc.getType<_ioo3oi5w.Confirmation>,
          _isc.getType<_iqlxevjc.Question>,
          _isc.getType<_iw4dwxoq.QuestionThread>,
          _isc.getType<_icd8hatx.Era>,
          _isc.getType<_iufuziqn.FootnotesException>,
          _isc.getType<_izdnx0f8.SourceType>,
          _isc.getType<_i8bw49ge.Story>,
          _isc.getType<_iojxthpz.StoryDetail>,
          _isc.getType<_i2nzebko.StoryDraft>,
          _isc.getType<_id3z6r0j.StoryStatus>,
          _isc.getType<_ivo5t5fs.StorySummary>,
          _isc.getType<_i8n9tux4.UploadTicket>,
          _isc.getType<_igz447di.TourEvent>,
          _isc.getType<_i8f87p4k.Answer?>,
          _isc.getType<_ioo3oi5w.Confirmation?>,
          _isc.getType<_iqlxevjc.Question?>,
          _isc.getType<_iw4dwxoq.QuestionThread?>,
          _isc.getType<_icd8hatx.Era?>,
          _isc.getType<_iufuziqn.FootnotesException?>,
          _isc.getType<_izdnx0f8.SourceType?>,
          _isc.getType<_i8bw49ge.Story?>,
          _isc.getType<_iojxthpz.StoryDetail?>,
          _isc.getType<_i2nzebko.StoryDraft?>,
          _isc.getType<_id3z6r0j.StoryStatus?>,
          _isc.getType<_ivo5t5fs.StorySummary?>,
          _isc.getType<_i8n9tux4.UploadTicket?>,
          _isc.getType<_igz447di.TourEvent?>,
          _isc.getType<List<_i8f87p4k.Answer>>,
          _isc.getType<Map<String, String>>,
          _isc.getType<Map<String, String>?>,
          _isc.getType<List<_ibcsxehe.QuestionThread>>,
          _isc.getType<List<_i08uoyfg.Story>>,
          _isc.getType<List<_itnd6qxh.StorySummary>>,
          _isc.getType<List<int>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Answer',
          'Confirmation',
          'Question',
          'QuestionThread',
          'Era',
          'FootnotesException',
          'SourceType',
          'Story',
          'StoryDetail',
          'StoryDraft',
          'StoryStatus',
          'StorySummary',
          'UploadTicket',
          'TourEvent',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i8f87p4k.Answer) {
      return _i8f87p4k.Answer.fromJson(data) as T;
    }
    if (t == _ioo3oi5w.Confirmation) {
      return _ioo3oi5w.Confirmation.fromJson(data) as T;
    }
    if (t == _iqlxevjc.Question) {
      return _iqlxevjc.Question.fromJson(data) as T;
    }
    if (t == _iw4dwxoq.QuestionThread) {
      return _iw4dwxoq.QuestionThread.fromJson(data) as T;
    }
    if (t == _icd8hatx.Era) {
      return _icd8hatx.Era.fromJson(data) as T;
    }
    if (t == _iufuziqn.FootnotesException) {
      return _iufuziqn.FootnotesException.fromJson(data) as T;
    }
    if (t == _izdnx0f8.SourceType) {
      return _izdnx0f8.SourceType.fromJson(data) as T;
    }
    if (t == _i8bw49ge.Story) {
      return _i8bw49ge.Story.fromJson(data) as T;
    }
    if (t == _iojxthpz.StoryDetail) {
      return _iojxthpz.StoryDetail.fromJson(data) as T;
    }
    if (t == _i2nzebko.StoryDraft) {
      return _i2nzebko.StoryDraft.fromJson(data) as T;
    }
    if (t == _id3z6r0j.StoryStatus) {
      return _id3z6r0j.StoryStatus.fromJson(data) as T;
    }
    if (t == _ivo5t5fs.StorySummary) {
      return _ivo5t5fs.StorySummary.fromJson(data) as T;
    }
    if (t == _i8n9tux4.UploadTicket) {
      return _i8n9tux4.UploadTicket.fromJson(data) as T;
    }
    if (t == _igz447di.TourEvent) {
      return _igz447di.TourEvent.fromJson(data) as T;
    }
    if (t == _isc.getType<_i8f87p4k.Answer?>()) {
      return (data != null ? _i8f87p4k.Answer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ioo3oi5w.Confirmation?>()) {
      return (data != null ? _ioo3oi5w.Confirmation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqlxevjc.Question?>()) {
      return (data != null ? _iqlxevjc.Question.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw4dwxoq.QuestionThread?>()) {
      return (data != null ? _iw4dwxoq.QuestionThread.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icd8hatx.Era?>()) {
      return (data != null ? _icd8hatx.Era.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iufuziqn.FootnotesException?>()) {
      return (data != null ? _iufuziqn.FootnotesException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izdnx0f8.SourceType?>()) {
      return (data != null ? _izdnx0f8.SourceType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8bw49ge.Story?>()) {
      return (data != null ? _i8bw49ge.Story.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iojxthpz.StoryDetail?>()) {
      return (data != null ? _iojxthpz.StoryDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2nzebko.StoryDraft?>()) {
      return (data != null ? _i2nzebko.StoryDraft.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_id3z6r0j.StoryStatus?>()) {
      return (data != null ? _id3z6r0j.StoryStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivo5t5fs.StorySummary?>()) {
      return (data != null ? _ivo5t5fs.StorySummary.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8n9tux4.UploadTicket?>()) {
      return (data != null ? _i8n9tux4.UploadTicket.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igz447di.TourEvent?>()) {
      return (data != null ? _igz447di.TourEvent.fromJson(data) : null) as T;
    }
    if (t == List<_i8f87p4k.Answer>) {
      return (data as List)
              .map((e) => deserialize<_i8f87p4k.Answer>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == _isc.getType<Map<String, String>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<String>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_ibcsxehe.QuestionThread>) {
      return (data as List)
              .map((e) => deserialize<_ibcsxehe.QuestionThread>(e))
              .toList()
          as T;
    }
    if (t == List<_i08uoyfg.Story>) {
      return (data as List).map((e) => deserialize<_i08uoyfg.Story>(e)).toList()
          as T;
    }
    if (t == List<_itnd6qxh.StorySummary>) {
      return (data as List)
              .map((e) => deserialize<_itnd6qxh.StorySummary>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i8f87p4k.Answer => 'Answer',
      _ioo3oi5w.Confirmation => 'Confirmation',
      _iqlxevjc.Question => 'Question',
      _iw4dwxoq.QuestionThread => 'QuestionThread',
      _icd8hatx.Era => 'Era',
      _iufuziqn.FootnotesException => 'FootnotesException',
      _izdnx0f8.SourceType => 'SourceType',
      _i8bw49ge.Story => 'Story',
      _iojxthpz.StoryDetail => 'StoryDetail',
      _i2nzebko.StoryDraft => 'StoryDraft',
      _id3z6r0j.StoryStatus => 'StoryStatus',
      _ivo5t5fs.StorySummary => 'StorySummary',
      _i8n9tux4.UploadTicket => 'UploadTicket',
      _igz447di.TourEvent => 'TourEvent',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('footnotes.', '');
    }

    switch (data) {
      case _i8f87p4k.Answer():
        return 'Answer';
      case _ioo3oi5w.Confirmation():
        return 'Confirmation';
      case _iqlxevjc.Question():
        return 'Question';
      case _iw4dwxoq.QuestionThread():
        return 'QuestionThread';
      case _icd8hatx.Era():
        return 'Era';
      case _iufuziqn.FootnotesException():
        return 'FootnotesException';
      case _izdnx0f8.SourceType():
        return 'SourceType';
      case _i8bw49ge.Story():
        return 'Story';
      case _iojxthpz.StoryDetail():
        return 'StoryDetail';
      case _i2nzebko.StoryDraft():
        return 'StoryDraft';
      case _id3z6r0j.StoryStatus():
        return 'StoryStatus';
      case _ivo5t5fs.StorySummary():
        return 'StorySummary';
      case _i8n9tux4.UploadTicket():
        return 'UploadTicket';
      case _igz447di.TourEvent():
        return 'TourEvent';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Answer') {
      return deserialize<_i8f87p4k.Answer>(data['data']);
    }
    if (dataClassName == 'Confirmation') {
      return deserialize<_ioo3oi5w.Confirmation>(data['data']);
    }
    if (dataClassName == 'Question') {
      return deserialize<_iqlxevjc.Question>(data['data']);
    }
    if (dataClassName == 'QuestionThread') {
      return deserialize<_iw4dwxoq.QuestionThread>(data['data']);
    }
    if (dataClassName == 'Era') {
      return deserialize<_icd8hatx.Era>(data['data']);
    }
    if (dataClassName == 'FootnotesException') {
      return deserialize<_iufuziqn.FootnotesException>(data['data']);
    }
    if (dataClassName == 'SourceType') {
      return deserialize<_izdnx0f8.SourceType>(data['data']);
    }
    if (dataClassName == 'Story') {
      return deserialize<_i8bw49ge.Story>(data['data']);
    }
    if (dataClassName == 'StoryDetail') {
      return deserialize<_iojxthpz.StoryDetail>(data['data']);
    }
    if (dataClassName == 'StoryDraft') {
      return deserialize<_i2nzebko.StoryDraft>(data['data']);
    }
    if (dataClassName == 'StoryStatus') {
      return deserialize<_id3z6r0j.StoryStatus>(data['data']);
    }
    if (dataClassName == 'StorySummary') {
      return deserialize<_ivo5t5fs.StorySummary>(data['data']);
    }
    if (dataClassName == 'UploadTicket') {
      return deserialize<_i8n9tux4.UploadTicket>(data['data']);
    }
    if (dataClassName == 'TourEvent') {
      return deserialize<_igz447di.TourEvent>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('footnotes', this);
    _iacc.Protocol().registerHostProtocol('footnotes', this);
  }

  @override
  String getModuleName() => 'footnotes';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
