// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:footnotes_client/footnotes_client.dart';
import 'package:image_picker/image_picker.dart';

import '../../client.dart';
import '../../core/errors.dart';
import '../../core/labels.dart';
import '../../core/theme.dart';
import '../location/location_controller.dart';
import 'recorder_field.dart';

/// Uploads [bytes] as one file of [kind] and returns its storage path.
Future<String> uploadFile(
  String kind,
  Uint8List bytes,
  String extension,
) async {
  final ticket = await client.contribute.uploadTicket(
    kind,
    extension,
    bytes.length,
  );
  final ok = await FileUploader(
    ticket.description,
  ).uploadByteData(ByteData.sublistView(bytes));
  if (!ok) throw Exception('Upload failed');
  return ticket.path;
}

/// Adding an oral history at the current spot (F4): record the story and
/// the speaker's permission, get a transcript, add the source, submit for
/// review.
class AddStoryPage extends ConsumerStatefulWidget {
  const AddStoryPage({super.key});

  @override
  ConsumerState<AddStoryPage> createState() => _AddStoryPageState();
}

class _AddStoryPageState extends ConsumerState<AddStoryPage> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _body = TextEditingController();
  final _place = TextEditingController();
  final _sourceDetail = TextEditingController();
  final _permissionFrom = TextEditingController();

  String _language = 'hi-IN';
  Era _era = Era.postIndependence;
  SourceType _sourceType = SourceType.eyewitness;

  String? _storyAudioPath;
  String? _permissionAudioPath;
  String? _thenPhotoPath;
  String? _nowPhotoPath;
  String? _storyStatus;
  String? _permissionStatus;
  String? _photoStatus;
  bool _submitting = false;

  @override
  void dispose() {
    for (final c in [_title, _body, _place, _sourceDetail, _permissionFrom]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _onStoryRecorded(Recording? recording) async {
    setState(() {
      _storyAudioPath = null;
      _storyStatus = null;
    });
    if (recording == null) return;
    setState(() => _storyStatus = 'Uploading…');
    try {
      final path = await uploadFile(
        'storyAudio',
        recording.bytes,
        recording.extension,
      );
      setState(() {
        _storyAudioPath = path;
        _storyStatus = 'Uploaded. Writing it down…';
      });
      final transcript = await client.contribute.transcribe(path, _language);
      setState(() {
        if (transcript.isNotEmpty) {
          _body.text = _body.text.trim().isEmpty
              ? transcript
              : '${_body.text.trim()}\n\n$transcript';
        }
        _storyStatus = transcript.isEmpty
            ? 'Uploaded. No words were recognised; type the story below.'
            : 'Uploaded and written down below. Check the text.';
      });
    } catch (e) {
      setState(
        () => _storyStatus = _storyAudioPath == null
            ? 'Upload failed: ${friendlyError(e)}'
            : 'Uploaded. ${friendlyError(e)}',
      );
    }
  }

  Future<void> _onPermissionRecorded(Recording? recording) async {
    setState(() {
      _permissionAudioPath = null;
      _permissionStatus = null;
    });
    if (recording == null) return;
    setState(() => _permissionStatus = 'Uploading…');
    try {
      final path = await uploadFile(
        'permissionAudio',
        recording.bytes,
        recording.extension,
      );
      setState(() {
        _permissionAudioPath = path;
        _permissionStatus = 'Permission saved.';
      });
    } catch (e) {
      setState(() => _permissionStatus = 'Upload failed: ${friendlyError(e)}');
    }
  }

  Future<void> _pickPhoto(String kind) async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      imageQuality: 80,
    );
    if (file == null) return;
    setState(() => _photoStatus = 'Uploading photo…');
    try {
      final bytes = await file.readAsBytes();
      final name = file.name.toLowerCase();
      final ext = name.contains('.') ? name.split('.').last : 'jpg';
      final path = await uploadFile(
        kind,
        bytes,
        {'jpg', 'jpeg', 'png', 'webp'}.contains(ext) ? ext : 'jpg',
      );
      setState(() {
        if (kind == 'thenPhoto') {
          _thenPhotoPath = path;
        } else {
          _nowPhotoPath = path;
        }
        _photoStatus = 'Photo added.';
      });
    } catch (e) {
      setState(() => _photoStatus = 'Photo upload failed: ${friendlyError(e)}');
    }
  }

  Future<void> _submit() async {
    final position = ref.read(locationProvider).position;
    if (position == null) return;
    if (!_form.currentState!.validate()) return;
    if (_permissionAudioPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Record the speaker giving permission first.'),
        ),
      );
      return;
    }
    setState(() => _submitting = true);
    try {
      await client.contribute.submit(
        StoryDraft(
          title: _title.text.trim(),
          body: _body.text.trim(),
          language: _language,
          placeName: _place.text.trim(),
          latitude: position.latitude,
          longitude: position.longitude,
          era: _era,
          sourceType: _sourceType,
          sourceDetail: _sourceDetail.text.trim(),
          permissionFrom: _permissionFrom.text.trim(),
          permissionAudioPath: _permissionAudioPath!,
          originalAudioPath: _storyAudioPath,
          thenPhotoPath: _thenPhotoPath,
          nowPhotoPath: _nowPhotoPath,
        ),
      );
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: FnColors.paper,
          shape: const RoundedRectangleBorder(),
          title: const Text('Thank you'),
          content: const Text(
            'Your story is waiting for a moderator to check it. It appears '
            'on the map once approved.',
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('BACK TO THE MAP'),
            ),
          ],
        ),
      );
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final position = ref.watch(locationProvider).position;
    final text = Theme.of(context).textTheme;
    String? required(String? v) =>
        (v == null || v.trim().isEmpty) ? 'Required' : null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: FnColors.paper,
        title: Text('ADD A STORY', style: mono(size: 12, color: FnColors.ink)),
      ),
      body: position == null
          ? const Center(child: Text('Your position is not known yet.'))
          : Form(
              key: _form,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
                children: [
                  Text('Record a footnote', style: text.headlineMedium),
                  const SizedBox(height: 6),
                  Text(
                    'Pinned where you stand: '
                    '${position.latitude.toStringAsFixed(5)}, '
                    '${position.longitude.toStringAsFixed(5)}',
                    style: mono(size: 11),
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    initialValue: _language,
                    decoration: _decoration('Language of the story'),
                    items: [
                      for (final e in voiceLanguages.entries)
                        DropdownMenuItem(value: e.key, child: Text(e.value)),
                    ],
                    onChanged: (v) => setState(() => _language = v ?? 'hi-IN'),
                  ),
                  const SizedBox(height: 16),
                  RecorderField(
                    label: '1 · The story',
                    hint:
                        'Let the speaker tell it in their own words, up to '
                        '30 seconds. It is written down automatically.',
                    maxLength: const Duration(seconds: 30),
                    onRecorded: _onStoryRecorded,
                    busyText: _storyStatus,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _body,
                    minLines: 4,
                    maxLines: 12,
                    maxLength: 6000,
                    decoration: _decoration('The story, written down'),
                    validator: required,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _title,
                    maxLength: 120,
                    decoration: _decoration('Title'),
                    validator: required,
                  ),
                  TextFormField(
                    controller: _place,
                    maxLength: 120,
                    decoration: _decoration('Place name, e.g. Old clock tower'),
                    validator: required,
                  ),
                  DropdownButtonFormField<Era>(
                    initialValue: _era,
                    decoration: _decoration('When it happened'),
                    items: [
                      for (final era in Era.values)
                        DropdownMenuItem(
                          value: era,
                          child: Text(eraLabel(era)),
                        ),
                    ],
                    onChanged: (v) => setState(() => _era = v ?? _era),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<SourceType>(
                    initialValue: _sourceType,
                    decoration: _decoration('Kind of source'),
                    items: [
                      for (final s in SourceType.values)
                        DropdownMenuItem(value: s, child: Text(sourceLabel(s))),
                    ],
                    onChanged: (v) =>
                        setState(() => _sourceType = v ?? _sourceType),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _sourceDetail,
                    maxLength: 300,
                    decoration: _decoration(
                      'Source: speaker name and age, book and page, archive file…',
                    ),
                    validator: required,
                  ),
                  TextFormField(
                    controller: _permissionFrom,
                    maxLength: 120,
                    decoration: _decoration('Who gave permission to share it'),
                    validator: required,
                  ),
                  const SizedBox(height: 8),
                  RecorderField(
                    label: '2 · Permission (required)',
                    hint:
                        'Ask the speaker to say: "I, [name], agree that this '
                        'story can be shared on Footnotes."',
                    maxLength: const Duration(seconds: 20),
                    onRecorded: _onPermissionRecorded,
                    busyText: _permissionStatus,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '3 · PHOTOS (OPTIONAL)',
                    style: mono(size: 11, color: FnColors.ink),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _pickPhoto('thenPhoto'),
                        icon: Icon(
                          _thenPhotoPath == null ? Icons.history : Icons.check,
                          size: 18,
                        ),
                        label: const Text('OLD PHOTO'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _pickPhoto('nowPhoto'),
                        icon: Icon(
                          _nowPhotoPath == null
                              ? Icons.photo_camera_outlined
                              : Icons.check,
                          size: 18,
                        ),
                        label: const Text('PHOTO TODAY'),
                      ),
                    ],
                  ),
                  if (_photoStatus != null) ...[
                    const SizedBox(height: 8),
                    Text(_photoStatus!, style: mono(size: 11)),
                  ],
                  const SizedBox(height: 28),
                  FilledButton(
                    onPressed: _submitting ? null : _submit,
                    child: Text(_submitting ? 'SENDING…' : 'SEND FOR REVIEW'),
                  ),
                ],
              ),
            ),
    );
  }

  InputDecoration _decoration(String label) => InputDecoration(
    labelText: label,
    border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
  );
}
