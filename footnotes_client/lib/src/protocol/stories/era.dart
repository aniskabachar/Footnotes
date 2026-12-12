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

/// The historical period a story belongs to. Drives the era filter (F5).
enum Era implements _isc.SerializableModel {
  /// Before 1800.
  before1800,

  /// 1800 to 1947.
  colonial,

  /// 1947 to 1990.
  postIndependence,

  /// 1990 to today.
  modern;

  static Era fromJson(String name) {
    switch (name) {
      case 'before1800':
        return Era.before1800;
      case 'colonial':
        return Era.colonial;
      case 'postIndependence':
        return Era.postIndependence;
      case 'modern':
        return Era.modern;
      default:
        throw ArgumentError('Value "$name" cannot be converted to "Era"');
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
