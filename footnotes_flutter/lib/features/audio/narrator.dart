import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../../client.dart';
import '../../core/config.dart';
import '../../core/labels.dart';
import '../location/location_controller.dart';

enum NarratorPhase { idle, loading, playing }

class NarratorState {
  const NarratorState({
    this.phase = NarratorPhase.idle,
    this.storyId,
    this.language,
    this.onDevice = false,
    this.message,
  });

  final NarratorPhase phase;
  final int? storyId;
  final String? language;

  /// True when the device's own voice is speaking (Gnani unavailable).
  final bool onDevice;

  /// A problem to show, e.g. no voice for the language on this device.
  final String? message;

  bool isPlaying(int id, String lang) =>
      storyId == id && language == lang && phase != NarratorPhase.idle;
}

/// Reads stories aloud (F3). Asks the server for Gnani narration (cached
/// MP3); when that is unavailable, uses the device's own text-to-speech
/// (the browser's speech synthesis on web). One story plays at a time.
final narratorProvider = NotifierProvider<Narrator, NarratorState>(
  Narrator.new,
);

class Narrator extends Notifier<NarratorState> {
  final _player = AudioPlayer();
  final _tts = FlutterTts();
  StreamSubscription<void>? _completion;
  int _request = 0;

  @override
  NarratorState build() {
    _completion = _player.onPlayerComplete.listen((_) => _finish());
    _tts.setCompletionHandler(_finish);
    _tts.setCancelHandler(_finish);
    _tts.setErrorHandler((_) => _finish());
    ref.onDispose(() {
      _completion?.cancel();
      _player.dispose();
      _tts.stop();
    });
    return const NarratorState();
  }

  /// Plays [text] (the story in [language]). Calling it for the story that
  /// is already playing stops it instead.
  Future<void> toggle({
    required int storyId,
    required String language,
    required String text,
    String? tourCode,
  }) async {
    if (state.isPlaying(storyId, language)) {
      await stop();
      return;
    }
    await stop();
    final request = ++_request;
    state = NarratorState(
      phase: NarratorPhase.loading,
      storyId: storyId,
      language: language,
    );

    String? url;
    try {
      final position = ref.read(locationProvider).position ?? kDefaultCenter;
      url = await client.narration.getNarration(
        storyId,
        language,
        position.latitude,
        position.longitude,
        tourCode,
      );
    } catch (_) {
      url = null; // Fall back to the device voice.
    }
    if (request != _request) return; // Stopped or replaced meanwhile.

    if (url != null) {
      try {
        await _player.play(UrlSource(url));
        state = NarratorState(
          phase: NarratorPhase.playing,
          storyId: storyId,
          language: language,
        );
        return;
      } catch (_) {
        // Fall through to the device voice.
      }
    }
    await _speakOnDevice(storyId, language, text, request);
  }

  /// Browsers load their voice list a moment after the page opens, so a
  /// story read aloud straight away would find no voice. Waits up to two
  /// seconds for the list.
  Future<void> _voicesLoaded() async {
    for (var i = 0; i < 20; i++) {
      final voices = await _tts.getVoices;
      if (voices is List && voices.isNotEmpty) return;
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }

  Future<void> _speakOnDevice(
    int storyId,
    String language,
    String text,
    int request,
  ) async {
    try {
      // Prefer a voice for the exact language (en-IN), else any voice of
      // the same language (en-US reading an en-IN story is fine).
      await _voicesLoaded();
      if (request != _request) return;
      var voiceLanguage = language;
      if (await _tts.isLanguageAvailable(language) == false) {
        final base = language.split('-').first;
        voiceLanguage = await _tts.isLanguageAvailable(base) == true
            ? base
            : '';
      }
      if (request != _request) return;
      if (voiceLanguage.isEmpty) {
        state = NarratorState(
          storyId: storyId,
          language: language,
          message:
              'This device has no ${languageName(language)} voice, and '
              'online narration is not available right now.',
        );
        return;
      }
      await _tts.setLanguage(voiceLanguage);
      await _tts.setSpeechRate(0.5);
      state = NarratorState(
        phase: NarratorPhase.playing,
        storyId: storyId,
        language: language,
        onDevice: true,
      );
      await _tts.speak(text);
    } catch (_) {
      state = NarratorState(
        storyId: storyId,
        language: language,
        message: 'Could not read this story aloud.',
      );
    }
  }

  Future<void> stop() async {
    _request++;
    await _player.stop();
    await _tts.stop();
    state = const NarratorState();
  }

  void _finish() {
    if (state.phase == NarratorPhase.playing) state = const NarratorState();
  }
}
