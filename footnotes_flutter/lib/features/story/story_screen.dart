// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:footnotes_client/footnotes_client.dart';

import '../../client.dart';
import '../../core/config.dart';
import '../../core/errors.dart';
import '../../core/labels.dart';
import '../../core/theme.dart';
import '../account/auth.dart';
import '../audio/clip_player.dart';
import '../audio/narrator.dart';
import '../location/location_controller.dart';

/// Which story to load, and the group tour it is opened from, if any.
typedef StoryKey = ({int id, String? tourCode});

/// The full story. The server only returns it when the caller's position is
/// within the unlock radius, or the story is a stop of the given tour.
final storyProvider = FutureProvider.autoDispose.family<StoryDetail, StoryKey>((
  ref,
  key,
) async {
  final position = ref.read(locationProvider).position ?? kDefaultCenter;
  return client.story.getStory(
    key.id,
    position.latitude,
    position.longitude,
    key.tourCode,
  );
});

class StoryScreen extends ConsumerWidget {
  const StoryScreen({
    super.key,
    required this.storyId,
    required this.number,
    this.tourCode,
  });

  final int storyId;

  /// The footnote number the story has on the map (or its tour stop).
  final int number;

  /// Set when opened from a group tour (F8).
  final String? tourCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final key = (id: storyId, tourCode: tourCode);
    final story = ref.watch(storyProvider(key));
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FnColors.paper,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'FOOTNOTE ${superscript(number)}',
          style: mono(size: 12, color: FnColors.ink, weight: FontWeight.w700),
        ),
      ),
      body: story.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: FnColors.stamp),
        ),
        error: (error, _) => StoryError(
          message: friendlyError(error),
          onRetry: error is FootnotesException
              ? null
              : () => ref.invalidate(storyProvider(key)),
        ),
        data: (detail) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: StoryBody(
                detail: detail,
                number: number,
                tourCode: tourCode,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The story's content. Also used inside the group tour page.
class StoryBody extends ConsumerStatefulWidget {
  const StoryBody({
    super.key,
    required this.detail,
    required this.number,
    this.tourCode,
  });

  final StoryDetail detail;
  final int number;
  final String? tourCode;

  @override
  ConsumerState<StoryBody> createState() => _StoryBodyState();
}

class _StoryBodyState extends ConsumerState<StoryBody> {
  late String _language = widget.detail.story.language;
  StoryDetail? _updated;
  bool _confirming = false;

  StoryDetail get _detail => _updated ?? widget.detail;

  @override
  void didUpdateWidget(StoryBody old) {
    super.didUpdateWidget(old);
    if (old.detail.story.id != widget.detail.story.id) {
      _language = widget.detail.story.language;
      _updated = null;
    }
  }

  /// The story's own language first, then its translations.
  List<String> get _languages => [
    _detail.story.language,
    ...?_detail.story.translations?.keys.where(
      (l) => l != _detail.story.language,
    ),
  ];

  String get _text => _language == _detail.story.language
      ? _detail.story.body
      : _detail.story.translations?[_language] ?? _detail.story.body;

  /// Moderators add the story's text in another language, so it can be
  /// narrated in that language too.
  Future<void> _editTranslation() async {
    final story = _detail.story;
    final result = await showDialog<({String language, String text})>(
      context: context,
      builder: (_) => _TranslationDialog(story: story),
    );
    if (result == null || !mounted) return;
    try {
      final updated = await client.moderation.setTranslation(
        story.id!,
        result.language,
        result.text,
      );
      if (!mounted) return;
      setState(() {
        _updated = _detail.copyWith(story: updated);
        if (updated.translations?[_language] == null &&
            _language != updated.language) {
          _language = updated.language;
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.text.trim().isEmpty
                ? 'Translation removed.'
                : 'Saved. Narration in ${languageName(result.language)} '
                      'is being prepared.',
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    }
  }

  Future<void> _toggleConfirm() async {
    if (!await ensureSignedIn(context, reason: 'to confirm stories')) return;
    setState(() => _confirming = true);
    try {
      final id = _detail.story.id!;
      final updated = _detail.confirmedByMe
          ? await client.story.unconfirm(id)
          : await client.story.confirm(id);
      if (mounted) setState(() => _updated = updated);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    } finally {
      if (mounted) setState(() => _confirming = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final story = _detail.story;
    final text = Theme.of(context).textTheme;
    final thenPhoto = story.thenPhotoUrl;
    final nowPhoto = story.nowPhotoUrl;
    final singlePhoto = thenPhoto ?? nowPhoto;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${story.placeName.toUpperCase()} · '
          '${eraLabel(story.era).toUpperCase()}',
          style: mono(size: 11),
        ),
        const SizedBox(height: 10),
        Text(story.title, style: text.displaySmall?.copyWith(height: 1.05)),
        const SizedBox(height: 18),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SourceStamp(source: story.sourceType),
            Text(
              _detail.confirmations == 1
                  ? 'Confirmed by 1 local'
                  : 'Confirmed by ${_detail.confirmations} locals',
              style: mono(size: 11, color: FnColors.ink),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _ListenBar(
          storyId: story.id!,
          languages: _languages,
          selected: _language,
          text: _text,
          tourCode: widget.tourCode,
          onLanguage: (l) {
            ref.read(narratorProvider.notifier).stop();
            setState(() => _language = l);
          },
        ),
        const SizedBox(height: 24),
        if (thenPhoto != null && nowPhoto != null) ...[
          ThenNowSlider(thenUrl: thenPhoto, nowUrl: nowPhoto),
          const SizedBox(height: 24),
        ] else if (singlePhoto != null) ...[
          _Photo(url: singlePhoto),
          const SizedBox(height: 24),
        ],
        Text(
          _text,
          style: text.bodyLarge?.copyWith(height: 1.65, fontSize: 17),
        ),
        if (story.originalAudioUrl != null) ...[
          const SizedBox(height: 24),
          Text('IN THEIR OWN VOICE', style: mono(size: 10)),
          const SizedBox(height: 6),
          ClipPlayer(
            source: UrlSource(story.originalAudioUrl!),
            label: 'Original recording',
            icon: Icons.record_voice_over_outlined,
          ),
        ],
        const SizedBox(height: 32),
        Container(width: 96, height: 1.5, color: FnColors.ink),
        const SizedBox(height: 12),
        _Footnote(
          mark: superscript(widget.number),
          label: 'Source · ${sourceLabel(story.sourceType)}',
          text: story.sourceDetail,
        ),
        const SizedBox(height: 10),
        _Footnote(
          mark: '✓',
          label: 'Shared with permission of',
          text: story.permissionFrom,
        ),
        if (story.permissionAudioUrl != null) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: ClipPlayer(
              source: UrlSource(story.permissionAudioUrl!),
              label: 'Permission, in their words',
              icon: Icons.verified_outlined,
            ),
          ),
        ],
        const SizedBox(height: 28),
        OutlinedButton.icon(
          onPressed: _confirming ? null : _toggleConfirm,
          icon: Icon(
            _detail.confirmedByMe
                ? Icons.check_box
                : Icons.check_box_outline_blank,
            size: 18,
          ),
          label: Text(
            _detail.confirmedByMe
                ? 'YOU CONFIRMED THIS'
                : 'I KNOW THIS IS TRUE',
          ),
        ),
        if (ref.watch(isModeratorProvider).value ?? false) ...[
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: _editTranslation,
            icon: const Icon(Icons.translate, size: 18),
            label: const Text('ADD OR EDIT A TRANSLATION'),
          ),
        ],
      ],
    );
  }
}

/// Choose a language and write (or clear) the story's text in it.
class _TranslationDialog extends StatefulWidget {
  const _TranslationDialog({required this.story});
  final Story story;

  @override
  State<_TranslationDialog> createState() => _TranslationDialogState();
}

class _TranslationDialogState extends State<_TranslationDialog> {
  late final List<String> _languages = [
    for (final l in voiceLanguages.keys)
      if (l != widget.story.language) l,
  ];
  late String _language = _languages.firstWhere(
    (l) => widget.story.translations?[l] == null,
    orElse: () => _languages.first,
  );
  late final _text = TextEditingController(
    text: widget.story.translations?[_language] ?? '',
  );

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: FnColors.paper,
      shape: const RoundedRectangleBorder(),
      title: const Text('Translation'),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _language,
              decoration: const InputDecoration(labelText: 'Language'),
              items: [
                for (final l in _languages)
                  DropdownMenuItem(
                    value: l,
                    child: Text(
                      widget.story.translations?[l] == null
                          ? languageName(l)
                          : '${languageName(l)} ✓',
                    ),
                  ),
              ],
              onChanged: (l) => setState(() {
                _language = l ?? _language;
                _text.text = widget.story.translations?[_language] ?? '';
              }),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _text,
              minLines: 5,
              maxLines: 12,
              maxLength: 6000,
              decoration: const InputDecoration(
                hintText:
                    'The whole story in this language. Leave empty '
                    'to remove the translation.',
                border: OutlineInputBorder(borderRadius: BorderRadius.zero),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('CANCEL'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(
            context,
          ).pop((language: _language, text: _text.text)),
          child: const Text('SAVE'),
        ),
      ],
    );
  }
}

/// Language picker and the Listen button (F3).
class _ListenBar extends ConsumerWidget {
  const _ListenBar({
    required this.storyId,
    required this.languages,
    required this.selected,
    required this.text,
    required this.tourCode,
    required this.onLanguage,
  });

  final int storyId;
  final List<String> languages;
  final String selected;
  final String text;
  final String? tourCode;
  final ValueChanged<String> onLanguage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final narrator = ref.watch(narratorProvider);
    final active = narrator.isPlaying(storyId, selected);
    final loading = active && narrator.phase == NarratorPhase.loading;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: FnColors.ink, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FilledButton.icon(
                onPressed: () => ref
                    .read(narratorProvider.notifier)
                    .toggle(
                      storyId: storyId,
                      language: selected,
                      text: text,
                      tourCode: tourCode,
                    ),
                icon: loading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: FnColors.paper,
                        ),
                      )
                    : Icon(active ? Icons.stop : Icons.volume_up, size: 18),
                label: Text(active ? 'STOP' : 'LISTEN'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  active && narrator.onDevice
                      ? 'Read by this device'
                      : 'Hear it in ${languageName(selected)}',
                  style: mono(size: 11),
                ),
              ),
            ],
          ),
          if (languages.length > 1) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final l in languages)
                  ChoiceChip(
                    label: Text(languageName(l)),
                    selected: l == selected,
                    onSelected: (_) => onLanguage(l),
                    selectedColor: FnColors.ink,
                    labelStyle: TextStyle(
                      color: l == selected ? FnColors.paper : FnColors.ink,
                    ),
                    shape: const RoundedRectangleBorder(),
                    showCheckmark: false,
                  ),
              ],
            ),
          ],
          if (narrator.message != null && narrator.storyId == storyId) ...[
            const SizedBox(height: 8),
            Text(
              narrator.message!,
              style: mono(size: 11, color: FnColors.stamp),
            ),
          ],
        ],
      ),
    );
  }
}

/// The source badge, drawn as a slightly crooked archive stamp.
class SourceStamp extends StatelessWidget {
  const SourceStamp({super.key, required this.source});
  final SourceType source;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.05,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: FnColors.stamp, width: 2),
        ),
        child: Text(
          sourceLabel(source).toUpperCase(),
          style: mono(
            size: 12,
            color: FnColors.stamp,
            weight: FontWeight.w700,
            letterSpacing: 3,
          ),
        ),
      ),
    );
  }
}

/// Drag to fade from the old photo to today's (F2).
class ThenNowSlider extends StatefulWidget {
  const ThenNowSlider({super.key, required this.thenUrl, required this.nowUrl});
  final String thenUrl;
  final String nowUrl;

  @override
  State<ThenNowSlider> createState() => _ThenNowSliderState();
}

class _ThenNowSliderState extends State<ThenNowSlider> {
  double _now = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 4 / 3,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _Photo(url: widget.nowUrl, framed: false),
              Opacity(
                opacity: 1 - _now,
                child: _Photo(url: widget.thenUrl, framed: false),
              ),
            ],
          ),
        ),
        Row(
          children: [
            Text('THEN', style: mono(color: FnColors.ink)),
            Expanded(
              child: Slider(
                value: _now,
                onChanged: (v) => setState(() => _now = v),
                activeColor: FnColors.stamp,
                inactiveColor: FnColors.paperDeep,
                semanticFormatterCallback: (v) =>
                    '${(v * 100).round()} percent today',
              ),
            ),
            Text('NOW', style: mono(color: FnColors.ink)),
          ],
        ),
      ],
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.url, this.framed = true});
  final String url;
  final bool framed;

  @override
  Widget build(BuildContext context) {
    final image = Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
        color: FnColors.paperDeep,
        alignment: Alignment.center,
        child: Text('PHOTO UNAVAILABLE', style: mono()),
      ),
    );
    if (!framed) return image;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: FnColors.ink, width: 1.5),
      ),
      child: AspectRatio(aspectRatio: 4 / 3, child: image),
    );
  }
}

class _Footnote extends StatelessWidget {
  const _Footnote({
    required this.mark,
    required this.label,
    required this.text,
  });
  final String mark;
  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 28,
          child: Text(
            mark,
            style: mono(size: 14, color: FnColors.stamp, letterSpacing: 0),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label.toUpperCase(), style: mono(size: 10)),
              const SizedBox(height: 2),
              Text(text, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}

class StoryError extends StatelessWidget {
  const StoryError({super.key, required this.message, this.onRetry});
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock_outline, size: 40, color: FnColors.stamp),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 20),
            if (onRetry != null)
              FilledButton(onPressed: onRetry, child: const Text('TRY AGAIN'))
            else if (Navigator.of(context).canPop())
              OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('BACK'),
              ),
          ],
        ),
      ),
    );
  }
}
