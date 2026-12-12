// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:footnotes_client/footnotes_client.dart';
import 'package:latlong2/latlong.dart';

import '../../core/config.dart';
import '../../core/labels.dart';
import '../../core/theme.dart';
import '../account/auth.dart';
import '../contribute/add_story_page.dart';
import '../contribute/my_stories_page.dart';
import '../location/location_controller.dart';
import '../moderation/review_page.dart';
import '../questions/questions.dart';
import '../story/story_screen.dart';
import '../tour/tour_page.dart';
import 'era_filter.dart';
import 'location_intro.dart';
import 'map_markers.dart';
import 'nearby_provider.dart';

/// Warm, desaturated "old paper" tint for the OpenStreetMap tiles.
const _sepia = ColorFilter.matrix(<double>[
  0.32, 0.56, 0.10, 0, 20, //
  0.28, 0.50, 0.09, 0, 14, //
  0.22, 0.40, 0.08, 0, 4, //
  0, 0, 0, 1, 0, //
]);

/// One story as shown on the map, with the lock computed from the live
/// position (the server enforces it again when the story is opened).
class _Pin {
  _Pin(this.number, this.story, this.distance);
  final int number;
  final StorySummary story;
  final double? distance;
  bool get locked => distance == null || distance! > kUnlockRadiusMeters;
  LatLng get point => LatLng(story.latitude, story.longitude);
}

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final _map = MapController();
  bool _follow = true;
  bool _mapReady = false;
  int? _selectedId;
  Set<int>? _unlockedIds;

  @override
  Widget build(BuildContext context) {
    final location = ref.watch(locationProvider);
    final stories = ref.watch(nearbyStoriesProvider);
    final questions = ref.watch(nearbyQuestionsProvider).value ?? const [];
    final era = ref.watch(eraFilterProvider);
    final position = location.position;

    ref.listen(locationProvider.select((s) => s.position), (previous, next) {
      if (next != null && (_follow || previous == null) && _mapReady) {
        _map.move(next, _map.camera.zoom < 15 ? 17 : _map.camera.zoom);
      }
    });

    // Numbered over all nearby stories, so a footnote keeps its number
    // when the era filter hides others.
    final allPins = <_Pin>[
      for (final (i, s) in (stories.value ?? const <StorySummary>[]).indexed)
        _Pin(
          i + 1,
          s,
          position == null
              ? null
              : metersBetween(position, LatLng(s.latitude, s.longitude)),
        ),
    ];
    final pins = [
      for (final pin in allPins)
        if (era == null || pin.story.era == era) pin,
    ];
    // Only once the stories and the position are both known, so arriving
    // on the map does not announce what was already in range.
    if (stories.hasValue && position != null) _announceUnlocks(allPins);

    if (location.mode == LocationMode.undecided) {
      return const Scaffold(body: LocationIntro());
    }

    final demo = location.mode == LocationMode.demo;
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _map,
            options: MapOptions(
              initialCenter: position ?? kDefaultCenter,
              initialZoom: 17,
              onMapReady: () => _mapReady = true,
              onPositionChanged: (camera, hasGesture) {
                if (hasGesture && _follow) setState(() => _follow = false);
              },
              onTap: (_, _) => setState(() => _selectedId = null),
              onLongPress: (_, point) {
                if (demo) {
                  _follow = true;
                  ref.read(locationProvider.notifier).teleport(point);
                }
              },
            ),
            children: [
              ColorFiltered(
                colorFilter: _sepia,
                child: TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'dev.footnotes.app',
                ),
              ),
              if (position != null)
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: position,
                      radius: kUnlockRadiusMeters,
                      useRadiusInMeter: true,
                      color: FnColors.you.withValues(alpha: 0.10),
                      borderColor: FnColors.you.withValues(alpha: 0.7),
                      borderStrokeWidth: 1.5,
                    ),
                  ],
                ),
              MarkerLayer(
                markers: [
                  for (final q in questions)
                    Marker(
                      point: LatLng(
                        q.question.latitude,
                        q.question.longitude,
                      ),
                      width: 32,
                      height: 32,
                      child: QuestionMarker(
                        answered: q.answers.isNotEmpty,
                        onTap: () => showQuestion(context, ref, q),
                      ),
                    ),
                ],
              ),
              MarkerLayer(
                markers: [
                  for (final pin in pins.reversed)
                    Marker(
                      point: pin.point,
                      width: 44,
                      height: 44,
                      child: FootnoteMarker(
                        number: pin.number,
                        locked: pin.locked,
                        selected: pin.story.id == _selectedId,
                        onTap: () => _select(pin),
                      ),
                    ),
                ],
              ),
              if (position != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: position,
                      width: 44,
                      height: 44,
                      child: YouMarker(demo: demo),
                    ),
                  ],
                ),
            ],
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Masthead(demo: demo),
                  const Spacer(),
                  _MapButton(
                    icon: Icons.center_focus_strong_outlined,
                    tooltip: 'Back to my position',
                    onPressed: position == null
                        ? null
                        : () {
                            setState(() => _follow = true);
                            _map.move(position, 17);
                          },
                  ),
                  const SizedBox(width: 8),
                  _MapButton(
                    icon: demo ? Icons.gps_fixed : Icons.near_me_outlined,
                    tooltip: demo ? 'Use real GPS' : 'Switch to demo mode',
                    onPressed: () {
                      final controller = ref.read(locationProvider.notifier);
                      demo ? controller.useGps() : controller.useDemo();
                    },
                  ),
                  const SizedBox(width: 8),
                  _MainMenu(nearby: stories.value ?? const []),
                ],
              ),
            ),
          ),
          // OpenStreetMap requires visible attribution.
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 70, 14, 0),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  color: FnColors.paper.withValues(alpha: 0.85),
                  child: Text(
                    '© OpenStreetMap contributors',
                    style: mono(size: 9, letterSpacing: 0.5),
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SafeArea(
                  top: false,
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: const EraTimeline(),
                    ),
                  ),
                ),
                _FootnotesPanel(
                  stories: stories,
                  pins: pins,
                  demo: demo,
                  selectedId: _selectedId,
                  onSelect: _select,
                  onTeleport: _teleportTo,
                  onOpen: _open,
                  onRetry: () => ref.invalidate(nearbyStoriesProvider),
                  filtered: era != null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _select(_Pin pin) {
    setState(() {
      _selectedId = pin.story.id;
      _follow = false;
    });
    if (_mapReady) _map.move(pin.point, _map.camera.zoom);
    if (!pin.locked) _open(pin);
  }

  /// Puts the demo position about 10 m south of the story, inside the unlock
  /// radius but not on top of the pin.
  void _teleportTo(_Pin pin) {
    _follow = true;
    ref
        .read(locationProvider.notifier)
        .teleport(LatLng(pin.story.latitude - 0.00009, pin.story.longitude));
  }

  void _open(_Pin pin) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StoryScreen(storyId: pin.story.id, number: pin.number),
      ),
    );
  }

  /// Shows "Unlocked" when a story comes into range. The first computation
  /// only records the state, so opening the app does not announce anything.
  void _announceUnlocks(List<_Pin> pins) {
    final unlocked = {
      for (final p in pins)
        if (!p.locked) p.story.id,
    };
    final previous = _unlockedIds;
    _unlockedIds = unlocked;
    if (previous == null) return;
    final fresh = pins.where(
      (p) => !p.locked && !previous.contains(p.story.id),
    );
    if (fresh.isEmpty) return;
    final pin = fresh.first;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            // Close by itself even though it has an action.
            persist: false,
            content: Text(
              'Unlocked ${superscript(pin.number)} ${pin.story.title}',
            ),
            action: SnackBarAction(
              label: 'READ',
              textColor: FnColors.paperDeep,
              onPressed: () => _open(pin),
            ),
          ),
        );
    });
  }
}

class _Masthead extends StatelessWidget {
  const _Masthead({required this.demo});
  final bool demo;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        decoration: BoxDecoration(
          color: FnColors.paper,
          border: Border.all(color: FnColors.ink, width: 1.5),
          boxShadow: const [
            BoxShadow(color: FnColors.ink, offset: Offset(4, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Footnotes',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontStyle: FontStyle.italic,
                height: 1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              demo ? 'DEMO MODE · LONG-PRESS TO MOVE' : 'LIVE LOCATION',
              style: mono(
                size: 10,
                color: demo ? FnColors.stamp : FnColors.you,
                weight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapButton extends StatelessWidget {
  const _MapButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: FnColors.paper,
        shape: const RoundedRectangleBorder(
          side: BorderSide(color: FnColors.ink, width: 1.5),
        ),
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            width: 46,
            height: 46,
            child: Icon(
              icon,
              color: onPressed == null ? FnColors.locked : FnColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

/// The list of nearby stories, styled as the footnotes at the bottom of a
/// page.
class _FootnotesPanel extends StatelessWidget {
  const _FootnotesPanel({
    required this.stories,
    required this.pins,
    required this.demo,
    required this.selectedId,
    required this.onSelect,
    required this.onTeleport,
    required this.onOpen,
    required this.onRetry,
    required this.filtered,
  });

  final bool filtered;
  final AsyncValue<List<StorySummary>> stories;
  final List<_Pin> pins;
  final bool demo;
  final int? selectedId;
  final void Function(_Pin) onSelect;
  final void Function(_Pin) onTeleport;
  final void Function(_Pin) onOpen;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final unlockedCount = pins.where((p) => !p.locked).length;

    Widget content;
    // Riverpod keeps the previous list while it refetches or retries, so
    // check error and loading before trusting an empty list.
    if (stories.hasError && pins.isEmpty) {
      content = _PanelMessage(
        text: 'Could not reach the archive. Check your connection.',
        action: TextButton(onPressed: onRetry, child: const Text('TRY AGAIN')),
      );
    } else if (stories.isLoading && pins.isEmpty) {
      content = const _PanelMessage(text: 'Reading the archive…', busy: true);
    } else if (pins.isEmpty && filtered) {
      content = const _PanelMessage(
        text: 'No stories from this era nearby. Tap the era again to see all.',
      );
    } else if (pins.isEmpty) {
      content = _PanelMessage(
        text: demo
            ? 'No stories within ${formatDistance(kSearchRadiusMeters)} of '
                  'here. Long-press the map to move somewhere else.'
            : 'No stories within ${formatDistance(kSearchRadiusMeters)} of '
                  'you yet.',
      );
    } else {
      content = ListView.separated(
        shrinkWrap: true,
        padding: const EdgeInsets.only(bottom: 12),
        itemCount: pins.length,
        separatorBuilder: (_, _) => const Divider(height: 1, indent: 56),
        itemBuilder: (context, i) => _FootnoteRow(
          pin: pins[i],
          demo: demo,
          selected: pins[i].story.id == selectedId,
          onTap: () => onSelect(pins[i]),
          onTeleport: () => onTeleport(pins[i]),
          onOpen: () => onOpen(pins[i]),
        ),
      );
    }

    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        constraints: BoxConstraints(maxWidth: 640, maxHeight: height * 0.42),
        decoration: BoxDecoration(
          color: FnColors.paper,
          border: Border.all(color: FnColors.ink, width: 1.5),
          boxShadow: const [
            BoxShadow(color: FnColors.ink, offset: Offset(4, 4)),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  Text(
                    'NEAR YOU',
                    style: mono(
                      size: 11,
                      color: FnColors.ink,
                      weight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  if (pins.isNotEmpty)
                    Text(
                      '$unlockedCount / ${pins.length} UNLOCKED',
                      style: mono(size: 10),
                    ),
                ],
              ),
            ),
            const Divider(height: 1, color: FnColors.ink, thickness: 1.5),
            Flexible(child: content),
          ],
        ),
      ),
    );
  }
}

class _FootnoteRow extends StatelessWidget {
  const _FootnoteRow({
    required this.pin,
    required this.demo,
    required this.selected,
    required this.onTap,
    required this.onTeleport,
    required this.onOpen,
  });

  final _Pin pin;
  final bool demo;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onTeleport;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final story = pin.story;
    final text = Theme.of(context).textTheme;
    final distance = pin.distance;
    return Material(
      color: selected ? FnColors.paperDeep : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 32,
                child: Text(
                  superscript(pin.number),
                  style: mono(
                    size: 20,
                    color: pin.locked ? FnColors.locked : FnColors.stamp,
                    weight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      story.title,
                      style: text.titleMedium?.copyWith(
                        color: pin.locked ? FnColors.inkSoft : FnColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        story.placeName,
                        eraLabel(story.era),
                        if (distance != null) formatDistance(distance),
                      ].join(' · '),
                      style: text.bodySmall?.copyWith(color: FnColors.inkSoft),
                    ),
                    if (selected && pin.locked) ...[
                      const SizedBox(height: 8),
                      Text(
                        distance == null
                            ? 'Sealed. Get closer to unlock it.'
                            : 'Sealed. Walk '
                                  '${formatDistance(distance - kUnlockRadiusMeters)}'
                                  ' closer to unlock it.',
                        style: mono(size: 11, color: FnColors.stamp),
                      ),
                      if (demo) ...[
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: onTeleport,
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                          ),
                          icon: const Icon(Icons.near_me, size: 16),
                          label: const Text('TELEPORT HERE'),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: pin.locked
                    ? const Icon(Icons.lock_outline, color: FnColors.locked)
                    : IconButton(
                        tooltip: 'Read',
                        onPressed: onOpen,
                        icon: const Icon(
                          Icons.arrow_forward,
                          color: FnColors.stamp,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PanelMessage extends StatelessWidget {
  const _PanelMessage({required this.text, this.action, this.busy = false});
  final String text;
  final Widget? action;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          if (busy) ...[
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: FnColors.stamp,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(child: Text(text)),
          ?action,
        ],
      ),
    );
  }
}

/// Everything beyond reading: contributing, questions, tours, account.
class _MainMenu extends ConsumerWidget {
  const _MainMenu({required this.nearby});

  /// Nearby approved stories, nearest first, for building a tour.
  final List<StorySummary> nearby;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signedIn = ref.watch(signedInProvider);
    final moderator = ref.watch(isModeratorProvider).value ?? false;

    Future<void> push(Widget page) => Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => page));

    Future<void> run(String action) async {
      switch (action) {
        case 'add':
          if (await ensureSignedIn(context, reason: 'to add a story') &&
              context.mounted) {
            await push(const AddStoryPage());
          }
        case 'ask':
          await askQuestion(context, ref);
        case 'tour':
          await startTour(context, nearby);
        case 'join':
          await joinTour(context);
        case 'mine':
          if (await ensureSignedIn(context, reason: 'to see your stories') &&
              context.mounted) {
            await push(const MyStoriesPage());
          }
        case 'review':
          await push(const ReviewPage());
        case 'signin':
          await ensureSignedIn(context);
        case 'signout':
          await signOut();
      }
    }

    PopupMenuItem<String> item(String value, IconData icon, String label) =>
        PopupMenuItem(
          value: value,
          child: Row(
            children: [
              Icon(icon, size: 20, color: FnColors.ink),
              const SizedBox(width: 12),
              Text(label),
            ],
          ),
        );

    return Material(
      color: FnColors.ink,
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: FnColors.ink, width: 1.5),
      ),
      child: PopupMenuButton<String>(
        tooltip: 'Menu',
        color: FnColors.paper,
        shape: const RoundedRectangleBorder(
          side: BorderSide(color: FnColors.ink, width: 1.5),
        ),
        onSelected: run,
        itemBuilder: (_) => [
          item('add', Icons.mic_none, 'Add a story here'),
          item('ask', Icons.help_outline, 'Ask about this spot'),
          const PopupMenuDivider(),
          item('tour', Icons.groups_outlined, 'Guide a group tour'),
          item('join', Icons.qr_code_2, 'Join a tour with a code'),
          const PopupMenuDivider(),
          if (signedIn) item('mine', Icons.inventory_2_outlined, 'My stories'),
          if (moderator)
            item('review', Icons.fact_check_outlined, 'Review submissions'),
          signedIn
              ? item('signout', Icons.logout, 'Sign out')
              : item('signin', Icons.login, 'Sign in'),
        ],
        child: const SizedBox(
          width: 46,
          height: 46,
          child: Icon(Icons.menu, color: FnColors.paper),
        ),
      ),
    );
  }
}
