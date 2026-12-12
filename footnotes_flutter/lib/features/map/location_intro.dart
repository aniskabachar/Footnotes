// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config.dart';
import '../../core/theme.dart';
import '../location/location_controller.dart';

/// First screen: explains why Footnotes needs the location before the
/// browser or phone asks for it, and offers demo mode instead.
class LocationIntro extends ConsumerWidget {
  const LocationIntro({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = ref.watch(locationProvider);
    final controller = ref.read(locationProvider.notifier);
    final text = Theme.of(context).textTheme;

    return Material(
      color: FnColors.paper,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('FOOTNOTES', style: mono(size: 12, letterSpacing: 4)),
                  const SizedBox(height: 18),
                  Text(
                    'Every place\nhas footnotes.',
                    style: text.displayMedium?.copyWith(height: 1.0),
                  ),
                  const SizedBox(height: 10),
                  Container(width: 64, height: 4, color: FnColors.stamp),
                  const SizedBox(height: 24),
                  Text(
                    'Stories, sources and voices are pinned to the spots where '
                    'they happened. Each one stays sealed until you stand '
                    'within ${kUnlockRadiusMeters.round()} m of it.',
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Footnotes uses your location only to find and unlock '
                    'stories near you.',
                    style: text.bodyMedium?.copyWith(color: FnColors.inkSoft),
                  ),
                  if (location.message != null) ...[
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: const BoxDecoration(
                        border: Border(
                          left: BorderSide(color: FnColors.stamp, width: 4),
                        ),
                        color: FnColors.paperDeep,
                      ),
                      child: Text(location.message!),
                    ),
                  ],
                  const SizedBox(height: 32),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      FilledButton.icon(
                        onPressed: location.busy ? null : controller.useGps,
                        icon: location.busy
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: FnColors.paper,
                                ),
                              )
                            : const Icon(Icons.my_location, size: 18),
                        label: const Text('USE MY LOCATION'),
                      ),
                      OutlinedButton.icon(
                        onPressed: location.busy
                            ? null
                            : () => controller.useDemo(),
                        icon: const Icon(Icons.near_me_outlined, size: 18),
                        label: const Text('EXPLORE IN DEMO MODE'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
