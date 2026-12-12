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
import 'package:footnotes_server/src/generated/community/question_thread.dart'
    as _i5ths7my;
import 'package:footnotes_server/src/generated/stories/story.dart' as _izxcpmvp;
import 'package:footnotes_server/src/generated/stories/story_summary.dart'
    as _imqxbyd3;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;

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
import 'tours/tour_session.dart' as _i4zlsxqk;
import 'voice/narration.dart' as _idjvaiou;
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
export 'tours/tour_session.dart';
export 'voice/narration.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i8f87p4k.Answer>,
          _is.getType<_ioo3oi5w.Confirmation>,
          _is.getType<_iqlxevjc.Question>,
          _is.getType<_iw4dwxoq.QuestionThread>,
          _is.getType<_icd8hatx.Era>,
          _is.getType<_iufuziqn.FootnotesException>,
          _is.getType<_izdnx0f8.SourceType>,
          _is.getType<_i8bw49ge.Story>,
          _is.getType<_iojxthpz.StoryDetail>,
          _is.getType<_i2nzebko.StoryDraft>,
          _is.getType<_id3z6r0j.StoryStatus>,
          _is.getType<_ivo5t5fs.StorySummary>,
          _is.getType<_i8n9tux4.UploadTicket>,
          _is.getType<_igz447di.TourEvent>,
          _is.getType<_i4zlsxqk.TourSession>,
          _is.getType<_idjvaiou.Narration>,
          _is.getType<_i8f87p4k.Answer?>,
          _is.getType<_ioo3oi5w.Confirmation?>,
          _is.getType<_iqlxevjc.Question?>,
          _is.getType<_iw4dwxoq.QuestionThread?>,
          _is.getType<_icd8hatx.Era?>,
          _is.getType<_iufuziqn.FootnotesException?>,
          _is.getType<_izdnx0f8.SourceType?>,
          _is.getType<_i8bw49ge.Story?>,
          _is.getType<_iojxthpz.StoryDetail?>,
          _is.getType<_i2nzebko.StoryDraft?>,
          _is.getType<_id3z6r0j.StoryStatus?>,
          _is.getType<_ivo5t5fs.StorySummary?>,
          _is.getType<_i8n9tux4.UploadTicket?>,
          _is.getType<_igz447di.TourEvent?>,
          _is.getType<_i4zlsxqk.TourSession?>,
          _is.getType<_idjvaiou.Narration?>,
          _is.getType<List<_i8f87p4k.Answer>>,
          _is.getType<Map<String, String>>,
          _is.getType<Map<String, String>?>,
          _is.getType<List<int>>,
          _is.getType<List<_i5ths7my.QuestionThread>>,
          _is.getType<List<_izxcpmvp.Story>>,
          _is.getType<List<_imqxbyd3.StorySummary>>,
          _is.getType<List<int>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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
          'TourSession',
          'Narration',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'answer',
      dartName: 'Answer',
      schema: 'public',
      module: 'footnotes',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'questionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'authorId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'answer_question_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'questionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'confirmation',
      dartName: 'Confirmation',
      schema: 'public',
      module: 'footnotes',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'confirmation_story_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'narration',
      dartName: 'Narration',
      schema: 'public',
      module: 'footnotes',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'textHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'audioPath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'narration_story_language_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'language',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'question',
      dartName: 'Question',
      schema: 'public',
      module: 'footnotes',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'authorId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'question_location_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'latitude',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'longitude',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'story',
      dartName: 'Story',
      schema: 'public',
      module: 'footnotes',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'seedKey',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'placeName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'era',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:Era',
        ),
        _isp.ColumnDefinition(
          name: 'sourceType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SourceType',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDetail',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'permissionFrom',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'thenPhotoUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'nowPhotoUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'originalAudioUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'permissionAudioUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StoryStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'translations',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'Map<String,String>?',
        ),
        _isp.ColumnDefinition(
          name: 'authorId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'story_author_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authorId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'story_seed_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'seedKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'story_location_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'latitude',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'longitude',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'story_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'tour_session',
      dartName: 'TourSession',
      schema: 'public',
      module: 'footnotes',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'guideId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'storyIds',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<int>',
        ),
        _isp.ColumnDefinition(
          name: 'currentIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'active',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'tour_session_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _i4zlsxqk.TourSession) {
      return _i4zlsxqk.TourSession.fromJson(data) as T;
    }
    if (t == _idjvaiou.Narration) {
      return _idjvaiou.Narration.fromJson(data) as T;
    }
    if (t == _is.getType<_i8f87p4k.Answer?>()) {
      return (data != null ? _i8f87p4k.Answer.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ioo3oi5w.Confirmation?>()) {
      return (data != null ? _ioo3oi5w.Confirmation.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqlxevjc.Question?>()) {
      return (data != null ? _iqlxevjc.Question.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iw4dwxoq.QuestionThread?>()) {
      return (data != null ? _iw4dwxoq.QuestionThread.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icd8hatx.Era?>()) {
      return (data != null ? _icd8hatx.Era.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iufuziqn.FootnotesException?>()) {
      return (data != null ? _iufuziqn.FootnotesException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izdnx0f8.SourceType?>()) {
      return (data != null ? _izdnx0f8.SourceType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8bw49ge.Story?>()) {
      return (data != null ? _i8bw49ge.Story.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iojxthpz.StoryDetail?>()) {
      return (data != null ? _iojxthpz.StoryDetail.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2nzebko.StoryDraft?>()) {
      return (data != null ? _i2nzebko.StoryDraft.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_id3z6r0j.StoryStatus?>()) {
      return (data != null ? _id3z6r0j.StoryStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivo5t5fs.StorySummary?>()) {
      return (data != null ? _ivo5t5fs.StorySummary.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8n9tux4.UploadTicket?>()) {
      return (data != null ? _i8n9tux4.UploadTicket.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_igz447di.TourEvent?>()) {
      return (data != null ? _igz447di.TourEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i4zlsxqk.TourSession?>()) {
      return (data != null ? _i4zlsxqk.TourSession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idjvaiou.Narration?>()) {
      return (data != null ? _idjvaiou.Narration.fromJson(data) : null) as T;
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
    if (t == _is.getType<Map<String, String>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<String>(v)),
                )
              : null)
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i5ths7my.QuestionThread>) {
      return (data as List)
              .map((e) => deserialize<_i5ths7my.QuestionThread>(e))
              .toList()
          as T;
    }
    if (t == List<_izxcpmvp.Story>) {
      return (data as List).map((e) => deserialize<_izxcpmvp.Story>(e)).toList()
          as T;
    }
    if (t == List<_imqxbyd3.StorySummary>) {
      return (data as List)
              .map((e) => deserialize<_imqxbyd3.StorySummary>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
      _i4zlsxqk.TourSession => 'TourSession',
      _idjvaiou.Narration => 'Narration',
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
      case _i4zlsxqk.TourSession():
        return 'TourSession';
      case _idjvaiou.Narration():
        return 'Narration';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName == 'TourSession') {
      return deserialize<_i4zlsxqk.TourSession>(data['data']);
    }
    if (dataClassName == 'Narration') {
      return deserialize<_idjvaiou.Narration>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('footnotes', this);
    _iacs.Protocol().registerHostProtocol('footnotes', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i8f87p4k.Answer:
        return _i8f87p4k.Answer.t;
      case _ioo3oi5w.Confirmation:
        return _ioo3oi5w.Confirmation.t;
      case _iqlxevjc.Question:
        return _iqlxevjc.Question.t;
      case _i8bw49ge.Story:
        return _i8bw49ge.Story.t;
      case _i4zlsxqk.TourSession:
        return _i4zlsxqk.TourSession.t;
      case _idjvaiou.Narration:
        return _idjvaiou.Narration.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
