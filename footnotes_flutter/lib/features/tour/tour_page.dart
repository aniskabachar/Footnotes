// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:footnotes_client/footnotes_client.dart';

import '../../client.dart';
import '../../core/errors.dart';
import '../../core/labels.dart';
import '../../core/theme.dart';
import '../account/auth.dart';
import '../audio/narrator.dart';
import '../story/story_screen.dart';

/// Starts a tour through [stories] (in this order) and opens it.
Future<void> startTour(
  BuildContext context,
  List<StorySummary> stories,
) async {
  if (stories.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('There are no stories nearby to tour.')),
    );
    return;
  }
  if (!await ensureSignedIn(context, reason: 'to guide a tour')) return;
  if (!context.mounted) return;
  final picked = await showModalBottomSheet<List<int>>(
    context: context,
    backgroundColor: FnColors.paper,
    shape: const RoundedRectangleBorder(),
    isScrollControlled: true,
    builder: (_) => _PickStops(stories: stories),
  );
  if (picked == null || picked.isEmpty || !context.mounted) return;
  try {
    final event = await client.tour.create(picked);
    if (!context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => TourPage(code: event.code)),
    );
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }
}

/// Asks for a tour code and opens the tour.
Future<void> joinTour(BuildContext context) async {
  final controller = TextEditingController();
  final code = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: FnColors.paper,
      shape: const RoundedRectangleBorder(),
      title: const Text('Join a group tour'),
      content: TextField(
        controller: controller,
        autofocus: true,
        textCapitalization: TextCapitalization.characters,
        maxLength: 6,
        style: mono(size: 24, color: FnColors.ink, letterSpacing: 6),
        decoration: const InputDecoration(hintText: 'CODE'),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp('[A-Za-z0-9]')),
        ],
        onSubmitted: (v) => Navigator.of(context).pop(v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('CANCEL'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(controller.text),
          child: const Text('JOIN'),
        ),
      ],
    ),
  );
  controller.dispose();
  final clean = code?.trim().toUpperCase() ?? '';
  if (clean.length != 6 || !context.mounted) return;
  await Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => TourPage(code: clean)),
  );
}

class _PickStops extends StatefulWidget {
  const _PickStops({required this.stories});
  final List<StorySummary> stories;

  @override
  State<_PickStops> createState() => _PickStopsState();
}

class _PickStopsState extends State<_PickStops> {
  late final Set<int> _chosen = {
    for (final s in widget.stories.take(5)) s.id,
  };

  @override
  Widget build(BuildContext context) {
    final stops = widget.stories.take(20).toList();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Choose the stops',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text('Nearest first. Up to 20.', style: mono(size: 11)),
            const SizedBox(height: 8),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final s in stops)
                    CheckboxListTile(
                      value: _chosen.contains(s.id),
                      onChanged: (v) => setState(
                        () => v == true
                            ? _chosen.add(s.id)
                            : _chosen.remove(s.id),
                      ),
                      title: Text(s.title),
                      subtitle: Text(
                        '${s.placeName} · ${formatDistance(s.distanceMeters)}',
                      ),
                      activeColor: FnColors.ink,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _chosen.isEmpty
                  ? null
                  : () => Navigator.of(context).pop([
                      for (final s in stops)
                        if (_chosen.contains(s.id)) s.id,
                    ]),
              child: Text('START TOUR WITH ${_chosen.length} STOPS'),
            ),
          ],
        ),
      ),
    );
  }
}

/// A live group tour (F8). Everyone sees the same stop; the guide moves the
/// group on, and each phone reads the new stop aloud when "Read aloud" is on.
class TourPage extends ConsumerStatefulWidget {
  const TourPage({super.key, required this.code});
  final String code;

  @override
  ConsumerState<TourPage> createState() => _TourPageState();
}

class _TourPageState extends ConsumerState<TourPage> {
  StreamSubscription<TourEvent>? _subscription;
  TourEvent? _event;
  Object? _error;
  bool _ended = false;
  bool _autoRead = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _connect();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _connect() {
    _subscription?.cancel();
    setState(() => _error = null);
    _subscription = client.tour
        .watch(widget.code)
        .listen(
          _onEvent,
          onError: (Object e) {
            if (mounted) setState(() => _error = e);
          },
          onDone: () {
            if (mounted && !(_event?.active ?? true)) {
              setState(() => _ended = true);
            }
          },
        );
  }

  void _onEvent(TourEvent event) {
    final moved = _event?.storyId != event.storyId;
    setState(() {
      _event = event;
      _ended = !event.active;
    });
    if (!event.active) {
      ref.read(narratorProvider.notifier).stop();
    } else if (moved && _autoRead) {
      _readAloud(event);
    }
  }

  Future<void> _readAloud(TourEvent event) async {
    try {
      final detail = await ref.read(
        storyProvider((id: event.storyId, tourCode: event.code)).future,
      );
      if (!mounted || _event?.storyId != event.storyId) return;
      final narrator = ref.read(narratorProvider.notifier);
      await narrator.stop();
      await narrator.toggle(
        storyId: event.storyId,
        language: detail.story.language,
        text: '${detail.story.title}. ${detail.story.body}',
        tourCode: event.code,
      );
    } catch (_) {
      // The story view shows its own error.
    }
  }

  Future<void> _guide(Future<TourEvent> Function(String) action) async {
    setState(() => _busy = true);
    try {
      await action(widget.code);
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
    final event = _event;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FnColors.paper,
        title: Text(
          'GROUP TOUR · ${widget.code}',
          style: mono(size: 12, color: FnColors.ink, weight: FontWeight.w700),
        ),
        actions: [
          Row(
            children: [
              Text('READ ALOUD', style: mono(size: 10)),
              Switch(
                value: _autoRead,
                activeThumbColor: FnColors.stamp,
                onChanged: (v) {
                  setState(() => _autoRead = v);
                  if (!v) ref.read(narratorProvider.notifier).stop();
                },
              ),
            ],
          ),
        ],
      ),
      body: _ended
          ? const StoryError(message: 'The guide ended this tour. Thank you!')
          : _error != null && event == null
          ? StoryError(
              message: friendlyError(_error!),
              onRetry: _error is FootnotesException ? null : _connect,
            )
          : event == null
          ? const Center(
              child: CircularProgressIndicator(color: FnColors.stamp),
            )
          : Column(
              children: [
                _TourHeader(
                  event: event,
                  busy: _busy,
                  disconnected: _error != null,
                  onReconnect: _connect,
                  onPrevious: () => _guide(client.tour.previous),
                  onNext: () => _guide(client.tour.next),
                  onEnd: () => _guide(client.tour.end),
                ),
                Expanded(
                  child: _TourStop(
                    key: ValueKey(event.storyId),
                    event: event,
                  ),
                ),
              ],
            ),
    );
  }
}

class _TourHeader extends StatelessWidget {
  const _TourHeader({
    required this.event,
    required this.busy,
    required this.disconnected,
    required this.onReconnect,
    required this.onPrevious,
    required this.onNext,
    required this.onEnd,
  });

  final TourEvent event;
  final bool busy;
  final bool disconnected;
  final VoidCallback onReconnect;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final last = event.stopIndex >= event.stopCount - 1;
    return Container(
      width: double.infinity,
      color: FnColors.ink,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'STOP ${event.stopIndex + 1} OF ${event.stopCount}',
                style: mono(size: 11, color: FnColors.paperDeep),
              ),
              const Spacer(),
              if (event.isGuide)
                Text(
                  'SHARE CODE  ${event.code}',
                  style: mono(
                    size: 14,
                    color: FnColors.paper,
                    weight: FontWeight.w700,
                    letterSpacing: 3,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: (event.stopIndex + 1) / event.stopCount,
            color: FnColors.stamp,
            backgroundColor: FnColors.inkSoft,
          ),
          if (disconnected) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  'CONNECTION LOST',
                  style: mono(size: 11, color: FnColors.stamp),
                ),
                const SizedBox(width: 12),
                TextButton(
                  onPressed: onReconnect,
                  child: Text(
                    'RECONNECT',
                    style: mono(size: 11, color: FnColors.paper),
                  ),
                ),
              ],
            ),
          ],
          if (event.isGuide) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _GuideButton(
                  label: 'PREVIOUS',
                  icon: Icons.arrow_back,
                  onPressed: busy || event.stopIndex == 0 ? null : onPrevious,
                ),
                _GuideButton(
                  label: 'NEXT STOP',
                  icon: Icons.arrow_forward,
                  primary: true,
                  onPressed: busy || last ? null : onNext,
                ),
                _GuideButton(
                  label: 'END TOUR',
                  icon: Icons.flag_outlined,
                  onPressed: busy ? null : onEnd,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _GuideButton extends StatelessWidget {
  const _GuideButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.primary = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: primary ? FnColors.stamp : FnColors.paper,
        foregroundColor: primary ? FnColors.paper : FnColors.ink,
        disabledBackgroundColor: FnColors.inkSoft,
      ),
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}

class _TourStop extends ConsumerWidget {
  const _TourStop({super.key, required this.event});
  final TourEvent event;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final key = (id: event.storyId, tourCode: event.code);
    final story = ref.watch(storyProvider(key));
    return story.when(
      loading: () => const Center(
        child: CircularProgressIndicator(color: FnColors.stamp),
      ),
      error: (e, _) => StoryError(
        message: friendlyError(e),
        onRetry: () => ref.invalidate(storyProvider(key)),
      ),
      data: (detail) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 48),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: StoryBody(
              detail: detail,
              number: event.stopIndex + 1,
              tourCode: event.code,
            ),
          ),
        ),
      ),
    );
  }
}
