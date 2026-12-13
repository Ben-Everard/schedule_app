import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hub_api/hub_api.dart';

import '../api/hub_providers.dart';

/// Edit any event (usually a pending one before approval): title, times,
/// description, and who may see it. Saves via PATCH; refreshes both the Dad
/// list and Mom's view.
class EditEventScreen extends ConsumerStatefulWidget {
  const EditEventScreen({super.key, required this.event});

  final Event event;

  @override
  ConsumerState<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends ConsumerState<EditEventScreen> {
  late final TextEditingController _title;
  late final TextEditingController _reason;
  late DateTime _start;
  DateTime? _end;
  late Audience _audience;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.event;
    _title = TextEditingController(text: e.title);
    _reason = TextEditingController(text: e.reason ?? '');
    _start = e.start.toLocal();
    _end = e.end?.toLocal();
    _audience = e.audience;
  }

  @override
  void dispose() {
    _title.dispose();
    _reason.dispose();
    super.dispose();
  }

  Future<DateTime?> _pick(DateTime initial) async {
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 1),
      lastDate: DateTime(initial.year + 3),
    );
    if (date == null || !mounted) return null;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null) return null;
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final body = <String, dynamic>{
      'title': _title.text.trim(),
      'audience': _audienceWire(_audience),
      'start': _start.toUtc().toIso8601String(),
      if (_end != null) 'end': _end!.toUtc().toIso8601String(),
      'reason': _reason.text.trim().isEmpty ? null : _reason.text.trim(),
    };
    try {
      final dio = ref.read(hubApiProvider).dio;
      await dio.patch<Map<String, dynamic>>(
        '/events/${widget.event.id}',
        data: body,
        options: Options(receiveTimeout: const Duration(seconds: 15)),
      );
      ref.invalidate(eventsProvider);
      ref.invalidate(dayViewProvider);
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Could not save: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit event'),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _title,
            decoration: const InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          _DateTileRow(
            label: 'Starts',
            value: _fmt(_start),
            onEdit: () async {
              final picked = await _pick(_start);
              if (picked != null) setState(() => _start = picked);
            },
          ),
          _DateTileRow(
            label: 'Ends',
            value: _end == null ? 'None' : _fmt(_end!),
            onEdit: () async {
              final picked = await _pick(_end ?? _start);
              if (picked != null) setState(() => _end = picked);
            },
            onClear: _end == null ? null : () => setState(() => _end = null),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _reason,
            minLines: 1,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Description / reason',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<Audience>(
            initialValue: _audience,
            decoration: const InputDecoration(
              labelText: 'Who can see it',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: Audience.mom, child: Text('Mom')),
              DropdownMenuItem(value: Audience.household, child: Text('Household')),
              DropdownMenuItem(value: Audience.dadOnly, child: Text('Dad only')),
            ],
            onChanged: (v) => setState(() => _audience = v ?? _audience),
          ),
        ],
      ),
    );
  }
}

class _DateTileRow extends StatelessWidget {
  const _DateTileRow({
    required this.label,
    required this.value,
    required this.onEdit,
    this.onClear,
  });

  final String label;
  final String value;
  final VoidCallback onEdit;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      subtitle: Text(value, style: const TextStyle(fontSize: 16)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (onClear != null)
            IconButton(icon: const Icon(Icons.clear), onPressed: onClear),
          TextButton(onPressed: onEdit, child: const Text('Change')),
        ],
      ),
    );
  }
}

String _audienceWire(Audience a) {
  if (a == Audience.dadOnly) return 'dad_only';
  return a.name; // mom / household
}

String _fmt(DateTime local) {
  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final h = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final ampm = local.hour < 12 ? 'AM' : 'PM';
  final min = local.minute.toString().padLeft(2, '0');
  return '${days[local.weekday - 1]}, ${months[local.month - 1]} ${local.day} · $h:$min $ampm';
}
