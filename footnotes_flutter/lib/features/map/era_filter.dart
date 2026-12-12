// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:footnotes_client/footnotes_client.dart';

import '../../core/labels.dart';
import '../../core/theme.dart';

/// The era shown on the map (F5), or null for all eras.
final eraFilterProvider = NotifierProvider<EraFilter, Era?>(EraFilter.new);

class EraFilter extends Notifier<Era?> {
  @override
  Era? build() => null;

  void select(Era? era) => state = era;
}

/// A timeline of eras: tap one to see only its stories, tap again for all.
class EraTimeline extends ConsumerWidget {
  const EraTimeline({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(eraFilterProvider);
    final filter = ref.read(eraFilterProvider.notifier);
    return Container(
      decoration: BoxDecoration(
        color: FnColors.paper,
        border: Border.all(color: FnColors.ink, width: 1.5),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _EraCell(
              label: 'ALL ERAS',
              selected: selected == null,
              onTap: () => filter.select(null),
            ),
            for (final era in Era.values)
              _EraCell(
                label: eraLabel(era).toUpperCase(),
                selected: selected == era,
                onTap: () => filter.select(selected == era ? null : era),
              ),
          ],
        ),
      ),
    );
  }
}

class _EraCell extends StatelessWidget {
  const _EraCell({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          color: selected ? FnColors.ink : Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Text(
            label,
            style: mono(
              size: 10,
              color: selected ? FnColors.paper : FnColors.ink,
              weight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
    );
  }
}
