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

/// An error the app can show to the user.
abstract class FootnotesException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  FootnotesException._({
    required this.code,
    required this.message,
  });

  factory FootnotesException({
    required String code,
    required String message,
  }) = _FootnotesExceptionImpl;

  factory FootnotesException.fromJson(Map<String, dynamic> jsonSerialization) {
    return FootnotesException(
      code: jsonSerialization['code'] as String,
      message: jsonSerialization['message'] as String,
    );
  }

  /// Machine-readable reason, e.g. notFound, locked, invalidLocation.
  String code;

  String message;

  /// Returns a shallow copy of this [FootnotesException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FootnotesException copyWith({
    String? code,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FootnotesException',
      'code': code,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FootnotesException',
      'code': code,
      'message': message,
    };
  }

  @override
  String toString() {
    return 'FootnotesException(code: $code, message: $message)';
  }
}

class _FootnotesExceptionImpl extends FootnotesException {
  _FootnotesExceptionImpl({
    required String code,
    required String message,
  }) : super._(
         code: code,
         message: message,
       );

  /// Returns a shallow copy of this [FootnotesException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FootnotesException copyWith({
    String? code,
    String? message,
  }) {
    return FootnotesException(
      code: code ?? this.code,
      message: message ?? this.message,
    );
  }
}
