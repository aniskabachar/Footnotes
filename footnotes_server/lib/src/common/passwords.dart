import 'package:serverpod/serverpod.dart';

/// The Serverpod password [name], from `config/passwords.yaml` or the
/// `SERVERPOD_PASSWORD_<name>` environment variable.
///
/// On Windows, Dart reports environment variable names in upper case, so a
/// password set as `SERVERPOD_PASSWORD_adminEmails` arrives as `ADMINEMAILS`.
/// Both spellings are accepted.
String? serverPassword(String name) {
  final passwords = Serverpod.instance;
  return passwords.getPassword(name) ??
      passwords.getPassword(name.toUpperCase());
}
