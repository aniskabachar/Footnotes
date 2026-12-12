import 'dart:typed_data';

import 'package:footnotes_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

/// A point in New Delhi. About 0.0001 degrees of latitude is 11 m.
const testLat = 28.6129;
const testLng = 77.2295;

const aliceId = '0b6a3f3e-5d1c-4d8e-9a51-2f6b3c4d5e01';
const bobId = '0b6a3f3e-5d1c-4d8e-9a51-2f6b3c4d5e02';
const moderatorId = '0b6a3f3e-5d1c-4d8e-9a51-2f6b3c4d5e03';

Story testStory(
  String title, {
  double lat = testLat,
  double lng = testLng,
  StoryStatus status = StoryStatus.approved,
  Map<String, String>? translations,
}) => Story(
  title: title,
  body: 'Body of $title',
  language: 'en-IN',
  placeName: 'Place of $title',
  latitude: lat,
  longitude: lng,
  era: Era.colonial,
  sourceType: SourceType.archive,
  sourceDetail: 'Test source',
  permissionFrom: 'Test',
  status: status,
  translations: translations,
);

/// [builder] signed in as [userId]; with [moderator], it has the admin scope.
TestSessionBuilder signedIn(
  TestSessionBuilder builder,
  String userId, {
  bool moderator = false,
}) => builder.copyWith(
  authentication: AuthenticationOverride.authenticationInfo(
    userId,
    moderator ? {Scope.admin} : {},
  ),
);

/// Stores a small file in public storage, as if the user had uploaded it.
Future<void> storeTestFile(TestSessionBuilder builder, String path) =>
    builder.build().storage.storeFile(
      storageId: 'public',
      path: path,
      byteData: ByteData.sublistView(Uint8List.fromList([1, 2, 3, 4])),
    );

/// Matches a FootnotesException with [code].
Matcher throwsFootnotes(String code) => throwsA(
  isA<FootnotesException>().having((e) => e.code, 'code', code),
);
