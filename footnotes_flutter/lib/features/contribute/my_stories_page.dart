// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:footnotes_client/footnotes_client.dart';

import '../../client.dart';
import '../../core/errors.dart';
import '../../core/labels.dart';
import '../../core/theme.dart';

final myStoriesProvider = FutureProvider.autoDispose<List<Story>>(
  (ref) => client.contribute.myStories(),
);

/// The signed-in user's submissions and whether they were approved.
class MyStoriesPage extends ConsumerWidget {
  const MyStoriesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stories = ref.watch(myStoriesProvider);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FnColors.paper,
        title: Text('MY STORIES', style: mono(size: 12, color: FnColors.ink)),
      ),
      body: stories.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: FnColors.stamp),
        ),
        error: (e, _) => Center(child: Text(friendlyError(e))),
        data: (list) => list.isEmpty
            ? const Center(child: Text('You have not added a story yet.'))
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                separatorBuilder: (_, _) => const Divider(),
                itemBuilder: (context, i) {
                  final s = list[i];
                  return ListTile(
                    title: Text(
                      s.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    subtitle: Text('${s.placeName} · ${eraLabel(s.era)}'),
                    trailing: StatusBadge(status: s.status),
                  );
                },
              ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});
  final StoryStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      StoryStatus.pending => ('WAITING FOR REVIEW', FnColors.inkSoft),
      StoryStatus.approved => ('ON THE MAP', FnColors.you),
      StoryStatus.rejected => ('NOT ACCEPTED', FnColors.stamp),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(border: Border.all(color: color, width: 1.5)),
      child: Text(label, style: mono(size: 10, color: color)),
    );
  }
}
