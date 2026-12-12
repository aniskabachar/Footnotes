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
import '../stories/story.dart' as _ivx9ak4z;

/// A full story plus its community signals, for the story page.
abstract class StoryDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StoryDetail._({
    required this.story,
    required this.confirmations,
    required this.confirmedByMe,
  });

  factory StoryDetail({
    required _ivx9ak4z.Story story,
    required int confirmations,
    required bool confirmedByMe,
  }) = _StoryDetailImpl;

  factory StoryDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoryDetail(
      story: _inp8d8ef.Protocol().deserialize<_ivx9ak4z.Story>(
        jsonSerialization['story'],
      ),
      confirmations: jsonSerialization['confirmations'] as int,
      confirmedByMe: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['confirmedByMe'],
      ),
    );
  }

  _ivx9ak4z.Story story;

  /// How many signed-in users confirmed the story (F6).
  int confirmations;

  /// Whether the caller confirmed it. Always false when signed out.
  bool confirmedByMe;

  /// Returns a shallow copy of this [StoryDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StoryDetail copyWith({
    _ivx9ak4z.Story? story,
    int? confirmations,
    bool? confirmedByMe,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoryDetail',
      'story': story.toJson(),
      'confirmations': confirmations,
      'confirmedByMe': confirmedByMe,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoryDetail',
      'story': story.toJsonForProtocol(),
      'confirmations': confirmations,
      'confirmedByMe': confirmedByMe,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StoryDetailImpl extends StoryDetail {
  _StoryDetailImpl({
    required _ivx9ak4z.Story story,
    required int confirmations,
    required bool confirmedByMe,
  }) : super._(
         story: story,
         confirmations: confirmations,
         confirmedByMe: confirmedByMe,
       );

  /// Returns a shallow copy of this [StoryDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StoryDetail copyWith({
    _ivx9ak4z.Story? story,
    int? confirmations,
    bool? confirmedByMe,
  }) {
    return StoryDetail(
      story: story ?? this.story.copyWith(),
      confirmations: confirmations ?? this.confirmations,
      confirmedByMe: confirmedByMe ?? this.confirmedByMe,
    );
  }
}
