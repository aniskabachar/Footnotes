// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:cross_file/cross_file.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../../core/labels.dart';
import '../../core/theme.dart';
import '../audio/clip_player.dart';

/// A finished recording.
class Recording {
  Recording({
    required this.bytes,
    required this.extension,
    required this.source,
    required this.length,
  });

  final Uint8List bytes;

  /// wav in the browser, m4a on phones. Both are formats Gnani accepts.
  final String extension;

  /// For playing it back before uploading.
  final Source source;
  final Duration length;
}

/// Records one clip of at most [maxLength], with play-back and re-record.
class RecorderField extends StatefulWidget {
  const RecorderField({
    super.key,
    required this.label,
    required this.hint,
    required this.maxLength,
    required this.onRecorded,
    this.busyText,
  });

  final String label;
  final String hint;
  final Duration maxLength;
  final ValueChanged<Recording?> onRecorded;

  /// Shown under the clip while the parent works on it (e.g. uploading).
  final String? busyText;

  @override
  State<RecorderField> createState() => _RecorderFieldState();
}

class _RecorderFieldState extends State<RecorderField> {
  final _recorder = AudioRecorder();
  Timer? _ticker;
  Duration _elapsed = Duration.zero;
  bool _recording = false;
  Recording? _recording_;
  String? _error;

  @override
  void dispose() {
    _ticker?.cancel();
    _recorder.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    setState(() => _error = null);
    try {
      if (!await _recorder.hasPermission()) {
        setState(
          () => _error =
              'Footnotes needs the microphone to record. Allow it in your '
              'browser or phone settings.',
        );
        return;
      }
      final config = kIsWeb
          ? const RecordConfig(
              encoder: AudioEncoder.wav,
              sampleRate: 16000,
              numChannels: 1,
            )
          : const RecordConfig(
              encoder: AudioEncoder.aacLc,
              sampleRate: 16000,
              numChannels: 1,
              bitRate: 64000,
            );
      final path = kIsWeb
          ? ''
          : '${(await getTemporaryDirectory()).path}/'
                'footnotes-${DateTime.now().millisecondsSinceEpoch}.m4a';
      await _recorder.start(config, path: path);
      _elapsed = Duration.zero;
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => _elapsed += const Duration(seconds: 1));
        if (_elapsed >= widget.maxLength) _stop();
      });
      setState(() {
        _recording = true;
        _recording_ = null;
      });
      widget.onRecorded(null);
    } catch (e) {
      setState(() => _error = 'Could not start recording.');
    }
  }

  Future<void> _stop() async {
    _ticker?.cancel();
    final length = _elapsed;
    try {
      final path = await _recorder.stop();
      setState(() => _recording = false);
      if (path == null) return;
      // On web the path is a blob URL; XFile reads both kinds.
      final bytes = await XFile(path).readAsBytes();
      final recording = Recording(
        bytes: bytes,
        extension: kIsWeb ? 'wav' : 'm4a',
        source: kIsWeb ? UrlSource(path) : DeviceFileSource(path),
        length: length,
      );
      setState(() => _recording_ = recording);
      widget.onRecorded(recording);
    } catch (e) {
      setState(() {
        _recording = false;
        _error = 'Could not save the recording.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final recording = _recording_;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: FnColors.ink, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label.toUpperCase(),
            style: mono(size: 11, color: FnColors.ink),
          ),
          const SizedBox(height: 4),
          Text(widget.hint, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 12),
          Row(
            children: [
              FilledButton.icon(
                style: _recording
                    ? FilledButton.styleFrom(backgroundColor: FnColors.stamp)
                    : null,
                onPressed: _recording ? _stop : _start,
                icon: Icon(_recording ? Icons.stop : Icons.mic, size: 18),
                label: Text(
                  _recording
                      ? 'STOP ${formatClock(_elapsed)} / '
                            '${formatClock(widget.maxLength)}'
                      : recording == null
                      ? 'RECORD'
                      : 'RECORD AGAIN',
                ),
              ),
            ],
          ),
          if (recording != null) ...[
            const SizedBox(height: 10),
            ClipPlayer(
              source: recording.source,
              label: 'Your recording · ${formatClock(recording.length)}',
            ),
          ],
          if (widget.busyText != null) ...[
            const SizedBox(height: 8),
            Text(widget.busyText!, style: mono(size: 11)),
          ],
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: mono(size: 11, color: FnColors.stamp)),
          ],
        ],
      ),
    );
  }
}
