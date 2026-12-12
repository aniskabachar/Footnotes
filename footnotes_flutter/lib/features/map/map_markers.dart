// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/labels.dart';
import '../../core/theme.dart';

/// A story pin drawn as a footnote mark. Locked marks are faded paper with
/// a lock; when the user walks into range the mark "inks in" with a pop.
class FootnoteMarker extends StatelessWidget {
  const FootnoteMarker({
    super.key,
    required this.number,
    required this.locked,
    required this.selected,
    required this.onTap,
  });

  final int number;
  final bool locked;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fill = locked ? FnColors.paperDeep : FnColors.stamp;
    final ink = locked ? FnColors.locked : FnColors.paper;
    return Semantics(
      button: true,
      label: locked ? 'Locked story $number' : 'Story $number',
      child: GestureDetector(
        onTap: onTap,
        child: TweenAnimationBuilder<double>(
          key: ValueKey(locked),
          tween: Tween(begin: locked ? 1 : 0.4, end: 1),
          duration: const Duration(milliseconds: 650),
          curve: Curves.elasticOut,
          builder: (context, scale, child) => Transform.scale(
            scale: scale * (selected ? 1.2 : 1),
            child: child,
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: fill,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? FnColors.ink : ink.withValues(alpha: 0.6),
                width: selected ? 2.5 : 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: FnColors.ink.withValues(alpha: locked ? 0.15 : 0.35),
                  blurRadius: locked ? 4 : 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: locked
                ? const Icon(
                    Icons.lock_outline,
                    size: 16,
                    color: FnColors.locked,
                  )
                : Text(
                    superscript(number),
                    style: mono(
                      size: 18,
                      color: ink,
                      weight: FontWeight.w700,
                      letterSpacing: 0,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

/// The user's position: a teal dot with a slow pulse.
class YouMarker extends StatefulWidget {
  const YouMarker({super.key, required this.demo});

  /// Demo positions get a dashed look so the audience can tell.
  final bool demo;

  @override
  State<YouMarker> createState() => _YouMarkerState();
}

class _YouMarkerState extends State<YouMarker>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.demo ? 'Your demo position' : 'Your position',
      child: AnimatedBuilder(
        animation: _pulse,
        builder: (context, _) => Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 16 + 24 * _pulse.value,
              height: 16 + 24 * _pulse.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: FnColors.you.withValues(
                  alpha: 0.35 * (1 - _pulse.value),
                ),
              ),
            ),
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.demo ? FnColors.paper : FnColors.you,
                border: Border.all(
                  color: widget.demo ? FnColors.you : FnColors.paper,
                  width: 3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
