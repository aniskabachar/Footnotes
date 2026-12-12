import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import 'text_chunks.dart';

/// A Gnani call that failed. [message] is safe to log, never contains the key.
class GnaniException implements Exception {
  GnaniException(this.message);
  final String message;
  @override
  String toString() => 'GnaniException: $message';
}

/// Gnani Vachana speech APIs (docs.gnani.ai): Timbre text-to-speech and
/// Prisma speech-to-text, over REST.
///
/// The API key is the Serverpod password `gnaniApiKey`; without it,
/// [isConfigured] is false and callers fall back (the app uses on-device
/// speech instead). Gnani allows one active request per key, so calls are
/// queued.
class GnaniClient {
  GnaniClient._();

  static final instance = GnaniClient._();

  static const _baseUrl = 'https://api.vachana.ai';
  static const _ttsModel = 'timbre-v3.0';
  static const _sttModel = 'prisma-v3.0';

  /// Every Timbre v3.0 voice speaks all supported languages.
  static const voice = 'Shivani';

  /// Languages both Timbre and Prisma support.
  static const languages = {
    'bn-IN',
    'en-IN',
    'gu-IN',
    'hi-IN',
    'kn-IN',
    'ml-IN',
    'mr-IN',
    'pa-IN',
    'ta-IN',
    'te-IN',
  };

  /// Prisma's limit for one clip.
  static const maxClipSeconds = 30;

  final _http = http.Client();
  Future<void> _queue = Future.value();

  String? get _apiKey => Serverpod.instance.getPassword('gnaniApiKey');

  bool get isConfigured => (_apiKey ?? '').trim().isNotEmpty;

  /// Speaks [text] in [language] and returns MP3 bytes. Long text is split
  /// into chunks (Timbre takes at most 2,048 characters) and the MP3s joined.
  Future<Uint8List> synthesize(String text, String language) async {
    final out = BytesBuilder(copy: false);
    for (final chunk in splitForSpeech(text)) {
      out.add(
        await _serial(() async {
          final response = await _http
              .post(
                Uri.parse('$_baseUrl/api/v1/tts/inference'),
                headers: {
                  'Content-Type': 'application/json',
                  'X-API-Key-ID': _requireKey(),
                },
                body: jsonEncode({
                  'text': chunk,
                  'voice': voice,
                  'model': _ttsModel,
                  'language': language,
                  'audio_config': {
                    'sample_rate': 24000,
                    'container': 'mp3',
                    'bitrate': '64k',
                  },
                }),
              )
              .timeout(const Duration(seconds: 60));
          if (response.statusCode != 200) {
            throw GnaniException(
              'Text-to-speech failed (${response.statusCode}): '
              '${_errorMessage(response.body)}',
            );
          }
          return response.bodyBytes;
        }),
      );
    }
    return out.takeBytes();
  }

  /// Transcribes one clip (at most [maxClipSeconds] long). [fileName]'s
  /// extension tells Gnani the format (wav, mp3, ogg, flac, aac or m4a).
  /// [language] is a code from [languages], or `indic-auto`.
  Future<String> transcribe(
    Uint8List audio, {
    required String fileName,
    required String language,
  }) {
    return _serial(() async {
      final request =
          http.MultipartRequest('POST', Uri.parse('$_baseUrl/stt/v3'))
            ..headers['X-API-Key-ID'] = _requireKey()
            ..fields['model'] = _sttModel
            ..fields['language_code'] = language
            ..fields['format'] = 'transcribe'
            ..files.add(
              http.MultipartFile.fromBytes(
                'audio_file',
                audio,
                filename: fileName,
              ),
            );
      final response = await http.Response.fromStream(
        await _http.send(request).timeout(const Duration(seconds: 60)),
      );
      if (response.statusCode != 200) {
        throw GnaniException(
          'Speech-to-text failed (${response.statusCode}): '
          '${_errorMessage(response.body)}',
        );
      }
      final body = jsonDecode(response.body);
      if (body is! Map<String, dynamic> || body['success'] == false) {
        throw GnaniException('Speech-to-text returned an unexpected reply.');
      }
      return (body['transcript'] as String? ?? '').trim();
    });
  }

  /// Runs [task] after every earlier call finished.
  Future<T> _serial<T>(Future<T> Function() task) {
    final result = _queue.then((_) => task());
    _queue = result.then((_) {}, onError: (_) {});
    return result;
  }

  String _requireKey() {
    final key = _apiKey?.trim();
    if (key == null || key.isEmpty) {
      throw GnaniException('The gnaniApiKey password is not set.');
    }
    return key;
  }

  /// Pulls the message out of Gnani's several error shapes.
  static String _errorMessage(String body) {
    try {
      final json = jsonDecode(body);
      if (json is Map<String, dynamic>) {
        final error = json['error'];
        final detail = json['detail'];
        if (json['message'] is String) return json['message'] as String;
        if (error is Map && error['message'] is String) {
          return error['message'] as String;
        }
        if (detail is Map && detail['message'] is String) {
          return detail['message'] as String;
        }
      }
    } on FormatException {
      // Not JSON: fall through.
    }
    return body.length > 200 ? '${body.substring(0, 200)}…' : body;
  }
}
