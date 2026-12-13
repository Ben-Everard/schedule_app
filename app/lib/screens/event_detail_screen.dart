import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hub_api/hub_api.dart';

import '../audio/audio_player.dart';

/// Full-screen detail for one event. Shows only the Mom-visible fields the hub
/// already filtered and pre-rendered; empty fields simply don't appear.
class EventDetailScreen extends ConsumerWidget {
  const EventDetailScreen({super.key, required this.detail});

  final EventDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photoUrl = detail.photo?.url;
    final people = detail.people?.toList() ?? const [];
    final bring = detail.bring?.toList() ?? const [];

    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: const Color(0xFF2B2B2B),
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 48),
          children: [
            if (photoUrl != null && photoUrl.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    photoUrl,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
              ),
            Text(
              detail.title,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w700,
                height: 1.1,
                color: Color(0xFF2B2B2B),
              ),
            ),
            if (detail.when_ != null) ...[
              const SizedBox(height: 10),
              Text(
                detail.when_!,
                style: const TextStyle(fontSize: 26, color: Color(0xFF3B6B3B)),
              ),
            ],
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: PlayButton(
                path: '/audio/event/${detail.id}',
                label: 'Play this',
              ),
            ),
            const SizedBox(height: 24),
            if (detail.place != null)
              _DetailLine(
                primary: detail.place!,
                secondary: detail.placeDescription,
              ),
            if (people.isNotEmpty) _DetailLine(primary: 'With ${_join(people)}'),
            if (detail.driver != null)
              _DetailLine(primary: '${detail.driver} is driving'),
            if (detail.getReady != null) _DetailLine(primary: detail.getReady!),
            if (detail.leave != null) _DetailLine(primary: detail.leave!),
            if (detail.expectedReturn != null)
              _DetailLine(primary: detail.expectedReturn!),
            if (detail.reason != null) _DetailLine(primary: detail.reason!),
            if (bring.isNotEmpty) _BringList(items: bring),
            if (detail.reassurance != null)
              _Reassurance(text: detail.reassurance!),
          ],
        ),
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({required this.primary, this.secondary});

  final String primary;
  final String? secondary;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            primary,
            style: const TextStyle(fontSize: 24, color: Color(0xFF2B2B2B)),
          ),
          if (secondary != null && secondary!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                secondary!,
                style: const TextStyle(fontSize: 19, color: Color(0xFF8A8A8A)),
              ),
            ),
        ],
      ),
    );
  }
}

class _BringList extends StatelessWidget {
  const _BringList({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Bring',
            style: TextStyle(fontSize: 20, color: Color(0xFF8A8A8A)),
          ),
          const SizedBox(height: 4),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                '•  $item',
                style: const TextStyle(fontSize: 24, color: Color(0xFF2B2B2B)),
              ),
            ),
        ],
      ),
    );
  }
}

class _Reassurance extends StatelessWidget {
  const _Reassurance({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF2EA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 22, color: Color(0xFF2B2B2B), height: 1.3),
      ),
    );
  }
}

String _join(List<String> names) {
  if (names.length == 1) return names.first;
  if (names.length == 2) return '${names[0]} and ${names[1]}';
  return '${names.sublist(0, names.length - 1).join(', ')}, and ${names.last}';
}
