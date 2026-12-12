// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:footnotes_client/footnotes_client.dart';

import '../../client.dart';
import '../../core/errors.dart';
import '../../core/labels.dart';
import '../../core/theme.dart';
import '../audio/clip_player.dart';

final pendingStoriesProvider = FutureProvider.autoDispose<List<Story>>(
  (ref) => client.moderation.pending(),
);

/// Moderators check each submitted story, listen to the permission clip,
/// and approve or reject it (F4).
class ReviewPage extends ConsumerWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pending = ref.watch(pendingStoriesProvider);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FnColors.paper,
        title: Text(
          'REVIEW SUBMISSIONS',
          style: mono(size: 12, color: FnColors.ink),
        ),
        actions: const [_PrepareNarrationsButton()],
      ),
      body: pending.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: FnColors.stamp),
        ),
        error: (e, _) => Center(child: Text(friendlyError(e))),
        data: (list) => list.isEmpty
            ? const Center(child: Text('Nothing waiting for review.'))
            : ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: list.length,
                separatorBuilder: (_, _) => const Divider(height: 40),
                itemBuilder: (_, i) => _Submission(story: list[i]),
              ),
      ),
    );
  }
}

class _Submission extends ConsumerStatefulWidget {
  const _Submission({required this.story});
  final Story story;

  @override
  ConsumerState<_Submission> createState() => _SubmissionState();
}

class _SubmissionState extends ConsumerState<_Submission> {
  bool _busy = false;

  Future<void> _decide(bool approve) async {
    setState(() => _busy = true);
    try {
      final id = widget.story.id!;
      approve
          ? await client.moderation.approve(id)
          : await client.moderation.reject(id);
      ref.invalidate(pendingStoriesProvider);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.story;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${s.placeName.toUpperCase()} · ${eraLabel(s.era).toUpperCase()} · '
          '${languageName(s.language)}',
          style: mono(size: 10),
        ),
        const SizedBox(height: 6),
        Text(s.title, style: text.headlineSmall),
        const SizedBox(height: 8),
        Text(s.body, style: text.bodyMedium),
        const SizedBox(height: 10),
        Text(
          'SOURCE · ${sourceLabel(s.sourceType).toUpperCase()}: ${s.sourceDetail}',
          style: mono(size: 11, color: FnColors.ink),
        ),
        Text(
          'PERMISSION FROM: ${s.permissionFrom}',
          style: mono(size: 11, color: FnColors.ink),
        ),
        const SizedBox(height: 10),
        if (s.permissionAudioUrl != null)
          ClipPlayer(
            source: UrlSource(s.permissionAudioUrl!),
            label: 'Permission clip: listen before approving',
            icon: Icons.verified_outlined,
          )
        else
          Text(
            'NO PERMISSION CLIP',
            style: mono(size: 11, color: FnColors.stamp),
          ),
        if (s.originalAudioUrl != null) ...[
          const SizedBox(height: 8),
          ClipPlayer(
            source: UrlSource(s.originalAudioUrl!),
            label: 'Story recording',
          ),
        ],
        if (s.nowPhotoUrl != null || s.thenPhotoUrl != null) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              for (final url in [s.thenPhotoUrl, s.nowPhotoUrl])
                if (url != null)
                  Image.network(
                    url,
                    height: 120,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
            ],
          ),
        ],
        const SizedBox(height: 14),
        Row(
          children: [
            FilledButton(
              onPressed: _busy ? null : () => _decide(true),
              child: const Text('APPROVE'),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              onPressed: _busy ? null : () => _decide(false),
              child: const Text('REJECT'),
            ),
          ],
        ),
      ],
    );
  }
}

/// Narrates every approved story in all its languages ahead of time, so
/// listeners never wait for the voice service.
class _PrepareNarrationsButton extends StatefulWidget {
  const _PrepareNarrationsButton();

  @override
  State<_PrepareNarrationsButton> createState() =>
      _PrepareNarrationsButtonState();
}

class _PrepareNarrationsButtonState extends State<_PrepareNarrationsButton> {
  bool _busy = false;

  Future<void> _prepare() async {
    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final count = await client.moderation.prepareAllNarrations();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            'Preparing narrations for $count stories. This runs on the '
            'server and can take a few minutes.',
          ),
        ),
      );
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(friendlyError(e))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Prepare all narrations',
      onPressed: _busy ? null : _prepare,
      icon: const Icon(Icons.record_voice_over_outlined),
    );
  }
}
