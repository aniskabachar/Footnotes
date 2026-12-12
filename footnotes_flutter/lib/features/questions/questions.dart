// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:footnotes_client/footnotes_client.dart';

import '../../client.dart';
import '../../core/config.dart';
import '../../core/errors.dart';
import '../../core/labels.dart';
import '../../core/theme.dart';
import '../account/auth.dart';
import '../location/location_controller.dart';

/// Question pins around the user (F7).
final nearbyQuestionsProvider = FutureProvider<List<QuestionThread>>((
  ref,
) async {
  final point = ref.watch(locationProvider.select((s) => s.queryPoint));
  if (point == null) return const [];
  return client.question.nearby(
    point.latitude,
    point.longitude,
    kSearchRadiusMeters,
  );
});

/// A question pin: a square "?" so it never looks like a story.
class QuestionMarker extends StatelessWidget {
  const QuestionMarker({
    super.key,
    required this.answered,
    required this.onTap,
  });

  final bool answered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: answered ? 'Answered question' : 'Open question',
      child: GestureDetector(
        onTap: onTap,
        child: Transform.rotate(
          angle: 0.06,
          child: Container(
            decoration: BoxDecoration(
              color: answered ? FnColors.paper : FnColors.ink,
              border: Border.all(color: FnColors.ink, width: 1.5),
            ),
            alignment: Alignment.center,
            child: Text(
              '?',
              style: mono(
                size: 18,
                weight: FontWeight.w700,
                color: answered ? FnColors.ink : FnColors.paper,
                letterSpacing: 0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Asks a new question at the user's position.
Future<void> askQuestion(BuildContext context, WidgetRef ref) async {
  final position = ref.read(locationProvider).position;
  if (position == null) return;
  if (!await ensureSignedIn(context, reason: 'to ask a question')) return;
  if (!context.mounted) return;
  final text = await showDialog<String>(
    context: context,
    builder: (_) => const _TextDialog(
      title: 'Ask about this spot',
      hint: 'e.g. What was this building before?',
      action: 'PIN QUESTION',
      maxLength: 280,
    ),
  );
  if (text == null || !context.mounted) return;
  try {
    await client.question.ask(position.latitude, position.longitude, text);
    ref.invalidate(nearbyQuestionsProvider);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Question pinned here.')),
      );
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }
}

/// Shows a question with its answers and lets signed-in users answer.
Future<void> showQuestion(
  BuildContext context,
  WidgetRef ref,
  QuestionThread thread,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  backgroundColor: FnColors.paper,
  shape: const RoundedRectangleBorder(),
  builder: (_) => _QuestionSheet(thread: thread),
);

class _QuestionSheet extends ConsumerStatefulWidget {
  const _QuestionSheet({required this.thread});
  final QuestionThread thread;

  @override
  ConsumerState<_QuestionSheet> createState() => _QuestionSheetState();
}

class _QuestionSheetState extends ConsumerState<_QuestionSheet> {
  late final List<Answer> _answers = [...widget.thread.answers];
  final _controller = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    if (!await ensureSignedIn(context, reason: 'to answer')) return;
    setState(() => _sending = true);
    try {
      final answer = await client.question.answer(
        widget.thread.question.id!,
        text,
      );
      _controller.clear();
      setState(() => _answers.add(answer));
      ref.invalidate(nearbyQuestionsProvider);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        24,
        20,
        24,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'A QUESTION · ${formatDistance(widget.thread.distanceMeters)} AWAY',
            style: mono(size: 10),
          ),
          const SizedBox(height: 8),
          Text(widget.thread.question.text, style: text.headlineSmall),
          const SizedBox(height: 16),
          Flexible(
            child: _answers.isEmpty
                ? Text(
                    'No answers yet. Do you know?',
                    style: text.bodyMedium?.copyWith(color: FnColors.inkSoft),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    itemCount: _answers.length,
                    separatorBuilder: (_, _) => const Divider(height: 16),
                    itemBuilder: (_, i) =>
                        Text(_answers[i].text, style: text.bodyLarge),
                  ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            maxLength: 1000,
            minLines: 1,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'Your answer',
              border: OutlineInputBorder(borderRadius: BorderRadius.zero),
            ),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: _sending ? null : _send,
            child: const Text('ANSWER'),
          ),
        ],
      ),
    );
  }
}

/// A one-field dialog that returns the trimmed text, or null.
class _TextDialog extends StatefulWidget {
  const _TextDialog({
    required this.title,
    required this.hint,
    required this.action,
    required this.maxLength,
  });

  final String title;
  final String hint;
  final String action;
  final int maxLength;

  @override
  State<_TextDialog> createState() => _TextDialogState();
}

class _TextDialogState extends State<_TextDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: FnColors.paper,
      shape: const RoundedRectangleBorder(),
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: widget.maxLength,
        maxLines: 3,
        minLines: 1,
        decoration: InputDecoration(hintText: widget.hint),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('CANCEL'),
        ),
        FilledButton(
          onPressed: () {
            final text = _controller.text.trim();
            if (text.isNotEmpty) Navigator.of(context).pop(text);
          },
          child: Text(widget.action),
        ),
      ],
    );
  }
}
