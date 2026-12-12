import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../stories/geo.dart';
import 'passwords.dart';

/// The signed-in user's id, or a `signInRequired` error.
UuidValue requireUserId(Session session) {
  final id = session.authenticated?.authUserId;
  if (id == null) {
    throw FootnotesException(
      code: 'signInRequired',
      message: 'Please sign in first.',
    );
  }
  return id;
}

/// Whether the caller is a moderator. Moderators are listed by email in the
/// `adminEmails` password (comma separated), so no code change or database
/// edit is needed to add one. Accounts with the admin scope are moderators
/// too.
Future<bool> isModerator(Session session) async {
  final auth = session.authenticated;
  if (auth == null) return false;
  if (auth.scopes.contains(Scope.admin)) return true;
  final moderators = (serverPassword('adminEmails') ?? '')
      .split(',')
      .map((e) => e.trim().toLowerCase())
      .where((e) => e.isNotEmpty)
      .toSet();
  if (moderators.isEmpty) return false;
  final email = (await auth.userProfile(session))?.email?.toLowerCase();
  return email != null && moderators.contains(email);
}

/// Throws `forbidden` unless the caller is a moderator.
Future<void> requireModerator(Session session) async {
  requireUserId(session);
  if (!await isModerator(session)) {
    throw FootnotesException(
      code: 'forbidden',
      message: 'Only moderators can do this.',
    );
  }
}

/// Trimmed [value], or an `invalidInput` error when it is empty or longer
/// than [max] characters.
String requireText(String? value, String field, {int max = 1000}) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) {
    throw FootnotesException(
      code: 'invalidInput',
      message: 'Please fill in $field.',
    );
  }
  if (text.length > max) {
    throw FootnotesException(
      code: 'invalidInput',
      message: '$field is too long (at most $max characters).',
    );
  }
  return text;
}

/// Throws `invalidLocation` for coordinates that are not on Earth.
void requireLocation(double latitude, double longitude) {
  if (!isValidLocation(latitude, longitude)) {
    throw FootnotesException(
      code: 'invalidLocation',
      message: 'That location is not valid.',
    );
  }
}

FootnotesException notFound([String what = 'story']) => FootnotesException(
  code: 'notFound',
  message: 'This $what does not exist or is not public yet.',
);
