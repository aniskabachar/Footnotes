// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../core/theme.dart';

/// Whether a user is signed in. Updates when they sign in or out.
final signedInProvider = NotifierProvider<SignedInController, bool>(
  SignedInController.new,
);

class SignedInController extends Notifier<bool> {
  @override
  bool build() {
    void update() => state = client.auth.isAuthenticated;
    client.auth.authInfoListenable.addListener(update);
    ref.onDispose(() => client.auth.authInfoListenable.removeListener(update));
    return client.auth.isAuthenticated;
  }
}

/// Whether the signed-in user may review submitted stories.
final isModeratorProvider = FutureProvider<bool>((ref) async {
  if (!ref.watch(signedInProvider)) return false;
  try {
    return await client.moderation.isModerator();
  } catch (_) {
    return false;
  }
});

Future<void> signOut() => client.auth.signOutDevice();

/// Returns true when signed in, showing the sign-in page first if needed.
Future<bool> ensureSignedIn(BuildContext context, {String? reason}) async {
  if (client.auth.isAuthenticated) return true;
  final ok = await Navigator.of(context).push<bool>(
    MaterialPageRoute(builder: (_) => SignInPage(reason: reason)),
  );
  return ok ?? client.auth.isAuthenticated;
}

class SignInPage extends StatelessWidget {
  const SignInPage({super.key, this.reason});

  /// Why signing in is needed, e.g. "to add a story".
  final String? reason;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FnColors.paper,
        title: Text('SIGN IN', style: mono(size: 12, color: FnColors.ink)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Join the archive',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  reason == null
                      ? 'Sign in with your email to contribute.'
                      : 'Sign in with your email $reason.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
                SignInWidget(
                  client: client,
                  onAuthenticated: () {
                    if (Navigator.of(context).canPop()) {
                      Navigator.of(context).pop(true);
                    }
                  },
                  onError: (error) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Sign-in failed: $error')),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
