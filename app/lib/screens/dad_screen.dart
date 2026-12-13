import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hub_api/hub_api.dart';

import '../api/hub_providers.dart';
import '../auth/caregiver_gate.dart';
import '../auth/pin_store.dart';
import '../theme.dart';
import 'edit_event_screen.dart';
import 'event_detail_screen.dart';
import 'propose_test_screen.dart';

/// Dad's controls. Unfiltered list of every event with one-tap confirm, move,
/// and cancel. After any change we invalidate both the events list and Mom's
/// DayView so everything reflects the new version.
class DadScreen extends ConsumerWidget {
  const DadScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(eventsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Caregiver controls'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add an event',
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ProposeTestScreen()),
              );
              ref.invalidate(eventsProvider);
            },
          ),
          PopupMenuButton<String>(
            tooltip: 'Settings',
            icon: const Icon(Icons.more_vert),
            onSelected: (value) => _onMenu(context, ref, value),
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'change_pin',
                child: Text('Change PIN'),
              ),
              PopupMenuItem(
                value: 'mark_mom',
                child: Text("Set as Mom's phone (hide controls)"),
              ),
              PopupMenuItem(
                value: 'mark_caregiver',
                child: Text('Set as caregiver phone'),
              ),
            ],
          ),
        ],
      ),
      body: events.when(
        data: (list) {
          if (list.isEmpty) {
            return const Center(child: Text('No events yet.'));
          }
          return RefreshIndicator(
            onRefresh: () => ref.refresh(eventsProvider.future),
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: list.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, i) =>
                  _EventCard(event: list[i], ref: ref),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Could not load events.\n$e')),
      ),
    );
  }

  Future<void> _onMenu(
      BuildContext context, WidgetRef ref, String value) async {
    final store = ref.read(pinStoreProvider);
    switch (value) {
      case 'change_pin':
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const CaregiverGate(changePin: true),
          ),
        );
      case 'mark_mom':
        final yes = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Set as Mom's phone?"),
            content: const Text(
              'The controls entrance will be hidden on this phone. You can '
              'still reach controls with a long-press on the day at the top.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text("Hide controls"),
              ),
            ],
          ),
        );
        if (yes != true) return;
        await store.setMomDevice(true);
        ref.invalidate(isMomDeviceProvider);
        if (context.mounted) {
          Navigator.of(context).popUntil((r) => r.isFirst);
        }
      case 'mark_caregiver':
        await store.setMomDevice(false);
        ref.invalidate(isMomDeviceProvider);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('This phone shows the controls.')),
          );
        }
    }
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event, required this.ref});

  final Event event;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final isPending = event.status == EventStatus.pendingConfirmation;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    event.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                _StatusChip(status: event.status),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${_fmt(event.start)}  ·  ${event.audience.name}',
              style: const TextStyle(color: AppColors.inkMuted, fontSize: 14),
            ),
            const SizedBox(height: 4),
            OverflowBar(
              alignment: MainAxisAlignment.end,
              spacing: 4,
              children: [
                if (isPending)
                  FilledButton(
                    onPressed: () => _confirm(context),
                    child: const Text('Confirm'),
                  ),
                TextButton(
                  onPressed: () => _preview(context),
                  child: const Text('Preview'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => EditEventScreen(event: event),
                    ),
                  ),
                  child: const Text('Edit'),
                ),
                TextButton(
                  onPressed: () => _cancel(context),
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  EventsApi get _api => ref.read(hubApiProvider).getEventsApi();

  void _refreshAll() {
    ref.invalidate(eventsProvider);
    ref.invalidate(dayViewProvider);
  }

  Future<void> _run(BuildContext context, Future<void> Function() action,
      String ok) async {
    try {
      await action();
      _refreshAll();
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(ok)));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Something went wrong: $e')));
      }
    }
  }

  /// Show how Mom would see this event's detail (server-rendered, audience +
  /// per-field filtered) — works for any event, any date.
  Future<void> _preview(BuildContext context) async {
    try {
      final dio = ref.read(hubApiProvider).dio;
      final res = await dio.get<Map<String, dynamic>>(
        '/events/${event.id}/mom-preview',
      );
      final data = res.data ?? const {};
      if (data['visible'] != true) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Mom won't see this (audience: Dad only).")),
          );
        }
        return;
      }
      final detail =
          standardSerializers.deserializeWith(EventDetail.serializer, data['detail'])!;
      if (context.mounted) {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => EventDetailScreen(detail: detail)),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Preview failed: $e')));
      }
    }
  }

  Future<void> _confirm(BuildContext context) => _run(
        context,
        () => _api.eventsEventIdConfirmPost(eventId: event.id),
        'Confirmed — Mom can see it now.',
      );

  Future<void> _cancel(BuildContext context) async {
    final choice = await showModalBottomSheet<CancelDisplay>(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Show as moving to another day'),
              subtitle: const Text('Mom sees a gentle note'),
              onTap: () => Navigator.pop(context, CancelDisplay.showAsMoved),
            ),
            ListTile(
              title: const Text('Hide it completely'),
              subtitle: const Text('Mom sees nothing'),
              onTap: () => Navigator.pop(context, CancelDisplay.hide_),
            ),
          ],
        ),
      ),
    );
    if (choice == null) return;
    if (!context.mounted) return;
    await _run(
      context,
      () => _api.eventsEventIdCancelPost(
        eventId: event.id,
        cancelInput: CancelInput((b) => b..cancelDisplay = choice),
      ),
      'Cancelled.',
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final EventStatus status;

  @override
  Widget build(BuildContext context) {
    late final String label;
    late final Color color;
    if (status == EventStatus.pendingConfirmation) {
      label = 'Pending';
      color = AppColors.pending;
    } else if (status == EventStatus.confirmed) {
      label = 'Confirmed';
      color = AppColors.confirmed;
    } else if (status == EventStatus.cancelled) {
      label = 'Cancelled';
      color = AppColors.cancelled;
    } else {
      label = 'Moved';
      color = AppColors.moved;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label, style: TextStyle(color: color, fontSize: 13)),
    );
  }
}

String _fmt(DateTime utc) {
  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final d = utc.toLocal();
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final ampm = d.hour < 12 ? 'AM' : 'PM';
  final min = d.minute.toString().padLeft(2, '0');
  return '${days[d.weekday - 1]}, ${months[d.month - 1]} ${d.day} · $h:$min $ampm';
}
