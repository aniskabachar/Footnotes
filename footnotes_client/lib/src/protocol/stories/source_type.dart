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

/// Where a story comes from. Shown as the source badge (F2).
enum SourceType implements _isc.SerializableModel {
  archive,
  eyewitness,
  familyMemory,
  book,
  news,
  website;

  static SourceType fromJson(String name) {
    switch (name) {
      case 'archive':
        return SourceType.archive;
      case 'eyewitness':
        return SourceType.eyewitness;
      case 'familyMemory':
        return SourceType.familyMemory;
      case 'book':
        return SourceType.book;
      case 'news':
        return SourceType.news;
      case 'website':
        return SourceType.website;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "SourceType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
