import 'dart:math';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../common/guards.dart';
import '../generated/protocol.dart';
import '../voice/gnani_client.dart';

/// Adding an oral-history story (F4): signed-in users upload their
/// recordings and photos, get a transcript from Gnani, and submit the story
/// for moderation. New stories stay `pending` until a moderator approves
/// them.
class ContributeEndpoint extends Endpoint {
  static const _audioExtensions = {'wav', 'm4a', 'mp3', 'ogg', 'aac'};
  static const _photoExtensions = {'jpg', 'jpeg', 'png', 'webp'};
  static const _kinds = {
    'storyAudio': _audioExtensions,
    'permissionAudio': _audioExtensions,
    'thenPhoto': _photoExtensions,
    'nowPhoto': _photoExtensions,
  };
  static const int maxFileBytes = 4 * 1024 * 1024;

  /// Permission to upload one file of [kind] (storyAudio, permissionAudio,
  /// thenPhoto or nowPhoto). The server picks the path, inside the caller's
  /// own folder.
  Future<UploadTicket> uploadTicket(
    Session session,
    String kind,
    String extension,
    int sizeBytes,
  ) async {
    final userId = requireUserId(session);
    final ext = extension.toLowerCase().replaceAll('.', '');
    final allowed = _kinds[kind];
    if (allowed == null || !allowed.contains(ext)) {
      throw FootnotesException(
        code: 'invalidInput',
        message: 'That kind of file cannot be uploaded here.',
      );
    }
    if (sizeBytes <= 0 || sizeBytes > maxFileBytes) {
      throw FootnotesException(
        code: 'invalidInput',
        message: 'Files must be smaller than 4 MB.',
      );
    }
    final path = '${_folder(userId)}${_randomId()}-$kind.$ext';
    final description = await session.storage.createUploadDescription(
      storageId: 'public',
      path: path,
      options: UploadOptions(
        maxFileSize: maxFileBytes,
        contentLength: sizeBytes,
        preventOverwrite: true,
      ),
    );
    return UploadTicket(path: path, description: description);
  }

  /// Transcribes an uploaded recording with Gnani speech-to-text. The clip
  /// must be at most 30 seconds long. [language] is a BCP-47 code such as
  /// hi-IN, or `indic-auto` to detect it.
  Future<String> transcribe(
    Session session,
    String path,
    String language,
  ) async {
    final userId = requireUserId(session);
    await _requireOwnUpload(session, userId, path);
    if (language != 'indic-auto' && !GnaniClient.languages.contains(language)) {
      throw FootnotesException(
        code: 'invalidInput',
        message: 'Transcription is not available for that language.',
      );
    }
    final gnani = GnaniClient.instance;
    if (!gnani.isConfigured) {
      throw FootnotesException(
        code: 'voiceUnavailable',
        message:
            'Automatic transcription is not set up yet. Type the story '
            'instead.',
      );
    }
    final data = await session.storage.retrieveFile(
      storageId: 'public',
      path: path,
    );
    try {
      return await gnani.transcribe(
        Uint8List.sublistView(data),
        fileName: path.split('/').last,
        language: language,
      );
    } on GnaniException catch (e) {
      session.log(
        'Transcription failed: ${e.message}',
        level: LogLevel.warning,
      );
      throw FootnotesException(
        code: 'transcriptionFailed',
        message:
            'Could not transcribe the recording. Keep clips under '
            '${GnaniClient.maxClipSeconds} seconds, or type the story.',
      );
    }
  }

  /// Submits a story for moderation. Source, permission and the recorded
  /// permission clip are required.
  Future<Story> submit(Session session, StoryDraft draft) async {
    final userId = requireUserId(session);
    requireLocation(draft.latitude, draft.longitude);
    final language = requireText(draft.language, 'the language', max: 12);

    Future<String?> url(String? path) async {
      if (path == null || path.isEmpty) return null;
      await _requireOwnUpload(session, userId, path);
      return (await session.storage.publicDownloadUrl(
        storageId: 'public',
        path: path,
      )).toString();
    }

    final story = Story(
      title: requireText(draft.title, 'the title', max: 120),
      body: requireText(draft.body, 'the story', max: 6000),
      language: language,
      placeName: requireText(draft.placeName, 'the place name', max: 120),
      latitude: draft.latitude,
      longitude: draft.longitude,
      era: draft.era,
      sourceType: draft.sourceType,
      sourceDetail: requireText(draft.sourceDetail, 'the source', max: 300),
      permissionFrom: requireText(
        draft.permissionFrom,
        'who gave permission',
        max: 120,
      ),
      permissionAudioUrl: await url(
        requireText(draft.permissionAudioPath, 'the permission recording'),
      ),
      originalAudioUrl: await url(draft.originalAudioPath),
      thenPhotoUrl: await url(draft.thenPhotoPath),
      nowPhotoUrl: await url(draft.nowPhotoPath),
      status: StoryStatus.pending,
      authorId: userId,
    );
    final saved = await Story.db.insertRow(session, story);
    return saved.copyWith(authorId: null);
  }

  /// The caller's own submissions with their moderation status, newest
  /// first.
  Future<List<Story>> myStories(Session session) async {
    final userId = requireUserId(session);
    final rows = await Story.db.find(
      session,
      where: (t) => t.authorId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 100,
    );
    return [for (final s in rows) s.copyWith(authorId: null)];
  }

  static String _folder(UuidValue userId) => 'contributions/${userId.uuid}/';

  /// Throws unless [path] is in the caller's folder and was uploaded.
  Future<void> _requireOwnUpload(
    Session session,
    UuidValue userId,
    String path,
  ) async {
    if (!path.startsWith(_folder(userId)) || path.contains('..')) {
      throw FootnotesException(
        code: 'forbidden',
        message: 'That file does not belong to you.',
      );
    }
    final verified =
        await session.storage.verifyUpload(storageId: 'public', path: path) ||
        await session.storage.fileExists(storageId: 'public', path: path);
    if (!verified) {
      throw FootnotesException(
        code: 'invalidInput',
        message: 'An upload did not finish. Please try again.',
      );
    }
  }

  static final _random = Random.secure();
  static String _randomId() => List.generate(
    16,
    (_) => _random.nextInt(16).toRadixString(16),
  ).join();
}
