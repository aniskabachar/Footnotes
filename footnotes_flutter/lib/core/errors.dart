import 'package:footnotes_client/footnotes_client.dart';

/// A message for the user. Server errors the app knows about carry their own
/// wording; anything else is most likely a connection problem.
String friendlyError(Object error) {
  if (error is FootnotesException) return error.message;
  return 'Something went wrong. Check your connection and try again.';
}

/// The server's error code, or null for other errors.
String? errorCode(Object error) =>
    error is FootnotesException ? error.code : null;
