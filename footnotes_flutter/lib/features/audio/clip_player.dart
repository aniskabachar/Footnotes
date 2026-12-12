// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

import '../../core/theme.dart';

/// A play/stop row for one recording, e.g. the speaker's own voice or their
/// permission clip.
class ClipPlayer extends StatefulWidget {
  const ClipPlayer({
    super.key,
    required this.source,
    required this.label,
    this.icon = Icons.graphic_eq,
  });

  /// A URL, or a local recording (blob URL on web, file path elsewhere).
  final Source source;
  final String label;
  final IconData icon;

  @override
  State<ClipPlayer> createState() => _ClipPlayerState();
}

class _ClipPlayerState extends State<ClipPlayer> {
  final _player = AudioPlayer();
  bool _playing = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _player.onPlayerComplete.listen((_) {
      if (mounted) setState(() => _playing = false);
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_playing) {
      await _player.stop();
      setState(() => _playing = false);
      return;
    }
    try {
      await _player.play(widget.source);
      setState(() {
        _playing = true;
        _failed = false;
      });
    } catch (_) {
      setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FnColors.paperDeep,
      child: InkWell(
        onTap: _toggle,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Icon(
                _playing ? Icons.stop_circle_outlined : Icons.play_circle,
                color: FnColors.stamp,
                size: 28,
              ),
              const SizedBox(width: 10),
              Icon(widget.icon, size: 18, color: FnColors.inkSoft),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _failed ? '${widget.label} (could not play)' : widget.label,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
