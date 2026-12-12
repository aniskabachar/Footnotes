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
import '../community/answer.dart' as _i17m3mn8;
import '../community/question.dart' as _ieoqlcmn;

/// A question with its answers, for the map (F7).
abstract class QuestionThread
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuestionThread._({
    required this.question,
    required this.answers,
    required this.distanceMeters,
  });

  factory QuestionThread({
    required _ieoqlcmn.Question question,
    required List<_i17m3mn8.Answer> answers,
    required double distanceMeters,
  }) = _QuestionThreadImpl;

  factory QuestionThread.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestionThread(
      question: _inp8d8ef.Protocol().deserialize<_ieoqlcmn.Question>(
        jsonSerialization['question'],
      ),
      answers: _inp8d8ef.Protocol().deserialize<List<_i17m3mn8.Answer>>(
        jsonSerialization['answers'],
      ),
      distanceMeters: (jsonSerialization['distanceMeters'] as num).toDouble(),
    );
  }

  _ieoqlcmn.Question question;

  List<_i17m3mn8.Answer> answers;

  double distanceMeters;

  /// Returns a shallow copy of this [QuestionThread]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuestionThread copyWith({
    _ieoqlcmn.Question? question,
    List<_i17m3mn8.Answer>? answers,
    double? distanceMeters,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestionThread',
      'question': question.toJson(),
      'answers': answers.toJson(valueToJson: (v) => v.toJson()),
      'distanceMeters': distanceMeters,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestionThread',
      'question': question.toJsonForProtocol(),
      'answers': answers.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'distanceMeters': distanceMeters,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _QuestionThreadImpl extends QuestionThread {
  _QuestionThreadImpl({
    required _ieoqlcmn.Question question,
    required List<_i17m3mn8.Answer> answers,
    required double distanceMeters,
  }) : super._(
         question: question,
         answers: answers,
         distanceMeters: distanceMeters,
       );

  /// Returns a shallow copy of this [QuestionThread]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuestionThread copyWith({
    _ieoqlcmn.Question? question,
    List<_i17m3mn8.Answer>? answers,
    double? distanceMeters,
  }) {
    return QuestionThread(
      question: question ?? this.question.copyWith(),
      answers: answers ?? this.answers.map((e0) => e0.copyWith()).toList(),
      distanceMeters: distanceMeters ?? this.distanceMeters,
    );
  }
}
