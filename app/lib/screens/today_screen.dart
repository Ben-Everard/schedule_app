import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hub_api/hub_api.dart';

import '../api/hub_providers.dart';
import '../audio/audio_player.dart';
import '../auth/caregiver_gate.dart';
import '../auth/pin_store.dart';
import '../widget/home_widget_sync.dart';
import 'event_detail_screen.dart';

/// Mom's Today view. Calm, plain, large. Day name is the biggest element,
/// then the date, then the part of day. Nothing looks like an error or alert.
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dayView = ref.watch(dayViewProvider);

    // Auto-refresh: when the hub's version moves past what we're showing,
    // refetch the DayView. (Stands in for the FCM refresh ping.)
    ref.listen<AsyncValue<int>>(hubVersionProvider, (_, next) {
      final hubVersion = next.valueOrNull;
      if (hubVersion == null) return;
      final shown = ref.read(dayViewProvider).valueOrNull?.version;
      if (shown != null && hubVersion != shown) {
        ref.invalidate(dayViewProvider);
      }
    });

    // Keep the home-screen widget in step with whatever the app is showing.
    ref.listen<AsyncValue<DayView>>(dayViewProvider, (_, next) {
      final view = next.valueOrNull;
      if (view != null) pushTodayToWidget(view);
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      body: SafeArea(
        child: Stack(
          children: [
            dayView.when(
              data: (view) => _TodayBody(
                view: view,
                onRefresh: () => ref.refresh(dayViewProvider.future),
                // Quiet long-press entry to controls — the only door on Mom's
                // phone (gear hidden there), and an escape hatch everywhere.
                onSecretEntry: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CaregiverGate(),
                  ),
                ),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => _CalmMessage(
                text: 'Just a moment.',
                onRetry: () => ref.invalidate(dayViewProvider),
                // Debug-only: surface what the app actually tried to reach.
                detail: kDebugMode ? 'Trying: $hubBaseUrl\n\n$err' : null,
              ),
            ),
            // Discreet entry to the caregiver controls, PIN-gated. Hidden
            // entirely on Mom's phone so she never sees a door to tap.
            if (ref.watch(isMomDeviceProvider).valueOrNull == false)
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  icon: Icon(Icons.settings_outlined, color: Colors.grey.shade400),
                  tooltip: 'Caregiver controls',
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const CaregiverGate(),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TodayBody extends StatelessWidget {
  const _TodayBody({
    required this.view,
    required this.onRefresh,
    required this.onSecretEntry,
  });

  final DayView view;
  final Future<void> Function() onRefresh;
  final VoidCallback onSecretEntry;

  @override
  Widget build(BuildContext context) {
    final sections = view.sections.toList();
    final details = view.details.toMap();

    void open(String id) {
      final detail = details[id];
      if (detail == null) return;
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => EventDetailScreen(detail: detail),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 48),
        children: [
          GestureDetector(
            onLongPress: onSecretEntry,
            behavior: HitTestBehavior.opaque,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  view.dayName,
                  style: const TextStyle(
                    fontSize: 52,
                    fontWeight: FontWeight.w700,
                    height: 1.05,
                    color: Color(0xFF2B2B2B),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  view.dateLabel,
                  style: const TextStyle(fontSize: 26, color: Color(0xFF4A4A4A)),
                ),
                const SizedBox(height: 4),
                Text(
                  _prettyPartOfDay(view.partOfDay),
                  style: const TextStyle(fontSize: 20, color: Color(0xFF8A8A8A)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const PlayButton(
            path: '/audio/today',
            label: 'Play today',
            big: true,
          ),
          const SizedBox(height: 28),
          if (view.now != null)
            _NowCard(summary: view.now!, onTap: () => open(view.now!.id)),
          if (sections.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 24),
              child: Text(
                'Nothing on the calendar today.',
                style: TextStyle(fontSize: 24, color: Color(0xFF4A4A4A)),
              ),
            ),
          for (final section in sections)
            _SectionBlock(section: section, onTapItem: open),
        ],
      ),
    );
  }
}

class _NowCard extends StatelessWidget {
  const _NowCard({required this.summary, this.onTap});

  final EventSummary summary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFEAF2EA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Right now',
                  style: TextStyle(fontSize: 18, color: Color(0xFF3B6B3B)),
                ),
                const SizedBox(height: 6),
                Text(
                  summary.sentence,
                  style: const TextStyle(fontSize: 28, color: Color(0xFF2B2B2B)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionBlock extends StatelessWidget {
  const _SectionBlock({required this.section, required this.onTapItem});

  final DaySection section;
  final void Function(String id) onTapItem;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 8),
          child: Text(
            _prettyPartOfDay(section.partOfDay),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF8A8A8A),
            ),
          ),
        ),
        for (final item in section.items)
          _EventLine(item: item, onTap: () => onTapItem(item.id)),
      ],
    );
  }
}

class _EventLine extends StatelessWidget {
  const _EventLine({required this.item, this.onTap});

  final EventSummary item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final done = item.state == EventState.done;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          item.sentence,
          style: TextStyle(
            fontSize: 26,
            height: 1.2,
            color: done ? const Color(0xFFA0A0A0) : const Color(0xFF2B2B2B),
            fontStyle: item.state == EventState.moved
                ? FontStyle.italic
                : FontStyle.normal,
          ),
        ),
      ),
    );
  }
}

class _CalmMessage extends StatelessWidget {
  const _CalmMessage({required this.text, required this.onRetry, this.detail});

  final String text;
  final VoidCallback onRetry;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: const TextStyle(fontSize: 24, color: Color(0xFF4A4A4A)),
            ),
            const SizedBox(height: 16),
            TextButton(onPressed: onRetry, child: const Text('Try again')),
            if (detail != null) ...[
              const SizedBox(height: 24),
              Text(
                detail!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: Color(0xFFB04A4A)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

String _prettyPartOfDay(PartOfDay part) {
  switch (part) {
    case PartOfDay.morning:
      return 'Morning';
    case PartOfDay.afternoon:
      return 'Afternoon';
    case PartOfDay.evening:
      return 'Evening';
    case PartOfDay.night:
      return 'Night';
  }
  return part.name;
}
