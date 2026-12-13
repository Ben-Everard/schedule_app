import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../api/hub_providers.dart';
import '../theme.dart';

/// Add an event by speaking (or typing) a plain sentence. The transcript runs
/// through the hub's local-AI parser and is saved as **pending** for review —
/// nothing reaches Mom until a person confirms it.
///
/// Voice is the primary entry; the text field is an editable fallback.
///
/// NOTE: on Android the device recognizer may transcribe via Google's cloud.
/// The fully-local path (Whisper in /worker) is tracked on the roadmap.
class ProposeTestScreen extends ConsumerStatefulWidget {
  const ProposeTestScreen({super.key});

  @override
  ConsumerState<ProposeTestScreen> createState() => _ProposeTestScreenState();
}

class _ProposeTestScreenState extends ConsumerState<ProposeTestScreen> {
  final _controller = TextEditingController();
  final SpeechToText _speech = SpeechToText();
  bool _loading = false;
  bool _speechAvailable = false;
  bool _listening = false;
  String _micError = '';
  _Outcome? _outcome;

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  Future<void> _initSpeech() async {
    try {
      final ok = await _speech.initialize(
        onStatus: (s) {
          if (s == 'done' || s == 'notListening') {
            if (mounted) setState(() => _listening = false);
          }
        },
        onError: (e) {
          if (mounted) {
            setState(() {
              _listening = false;
              _micError = e.errorMsg;
            });
          }
        },
      );
      if (mounted) setState(() => _speechAvailable = ok);
    } catch (_) {
      if (mounted) setState(() => _speechAvailable = false);
    }
  }

  Future<void> _toggleMic() async {
    if (_listening) {
      await _speech.stop();
      if (mounted) setState(() => _listening = false);
      return;
    }
    if (!_speechAvailable) return;
    setState(() {
      _micError = '';
      _outcome = null;
      _listening = true;
    });
    await _speech.listen(
      onResult: (r) {
        setState(() => _controller.text = r.recognizedWords);
      },
      listenOptions: SpeechListenOptions(
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 4),
        partialResults: true,
        cancelOnError: true,
      ),
    );
  }

  @override
  void dispose() {
    _speech.stop();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _parse() async {
    if (_listening) {
      await _speech.stop();
      if (mounted) setState(() => _listening = false);
    }
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _loading = true;
      _outcome = null;
    });
    try {
      final dio = ref.read(hubApiProvider).dio;
      final res = await dio.post<Map<String, dynamic>>(
        '/events/propose',
        data: {'text': text},
        options: Options(
          validateStatus: (s) => s != null && s < 500,
          // Local LLM inference is slow (esp. the first call while the model
          // loads); override the client's short default receive timeout.
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 120),
        ),
      );
      final data = res.data ?? const {};
      final proposal = (data['proposal'] as Map<String, dynamic>?) ?? const {};
      final people =
          (proposal['people'] as List?)?.cast<String>() ?? const <String>[];

      if (res.statusCode == 201) {
        final event = (data['event'] as Map<String, dynamic>?) ?? const {};
        ref.invalidate(eventsProvider); // the new pending event is now in the list
        setState(() {
          _outcome = _Outcome.ok(
            title: proposal['title'] as String? ?? '(no title)',
            startIso: event['start'] as String?,
            place: proposal['place'] as String?,
            people: people,
            reason: proposal['reason'] as String?,
          );
        });
      } else if (res.statusCode == 422) {
        setState(() {
          _outcome = _Outcome.noTime(
            title: proposal['title'] as String?,
            place: proposal['place'] as String?,
            people: people,
          );
        });
      } else {
        setState(() => _outcome = _Outcome.error(data['error']?.toString() ?? 'Error'));
      }
    } on DioException catch (e) {
      setState(() => _outcome = _Outcome.error('Could not reach the hub: ${e.message}'));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add an event')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpace.md),
        children: [
          Text(
            _listening
                ? 'Listening… say the plan'
                : 'Tap the mic and say the plan, or type it below.',
            style: const TextStyle(fontSize: 16, color: AppColors.inkSoft),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpace.lg),
          Center(child: _MicButton(
            listening: _listening,
            enabled: _speechAvailable && !_loading,
            onTap: _toggleMic,
          )),
          const SizedBox(height: AppSpace.sm),
          if (!_speechAvailable)
            const Text(
              'Voice input is unavailable on this device — type instead.',
              style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
              textAlign: TextAlign.center,
            ),
          if (_micError.isNotEmpty)
            Text(
              "Didn't catch that. Try again or type it.",
              style: const TextStyle(fontSize: 13, color: AppColors.attention),
              textAlign: TextAlign.center,
            ),
          const SizedBox(height: AppSpace.lg),
          TextField(
            controller: _controller,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: 'e.g. Lunch with Sarah next Tuesday at noon at the diner',
            ),
            onSubmitted: (_) => _parse(),
          ),
          const SizedBox(height: AppSpace.md),
          FilledButton.icon(
            onPressed: _loading ? null : _parse,
            icon: _loading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.auto_awesome),
            label: Text(_loading ? 'Reading it…' : 'Add as pending'),
          ),
          const SizedBox(height: AppSpace.lg),
          if (_outcome != null) _ResultCard(outcome: _outcome!),
        ],
      ),
    );
  }
}

/// Big round mic. Quietly pulses (via color) while listening.
class _MicButton extends StatelessWidget {
  const _MicButton({
    required this.listening,
    required this.enabled,
    required this.onTap,
  });

  final bool listening;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = !enabled
        ? AppColors.inkFaint
        : listening
            ? AppColors.attention
            : AppColors.primary;
    return Semantics(
      button: true,
      label: listening ? 'Stop listening' : 'Start voice input',
      child: Material(
        color: bg,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: SizedBox(
            width: 96,
            height: 96,
            child: Icon(
              listening ? Icons.stop_rounded : Icons.mic_rounded,
              color: Colors.white,
              size: 44,
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.outcome});

  final _Outcome outcome;

  @override
  Widget build(BuildContext context) {
    if (outcome.kind == _Kind.error) {
      return _Banner(color: AppColors.attention, text: outcome.message ?? 'Error');
    }

    final lines = <Widget>[];
    void row(String label, String? value) {
      if (value == null || value.isEmpty) return;
      lines.add(Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 16, color: Colors.black87),
            children: [
              TextSpan(text: '$label: ', style: const TextStyle(color: Colors.black54)),
              TextSpan(text: value),
            ],
          ),
        ),
      ));
    }

    row('Title', outcome.title);
    if (outcome.startIso != null) row('When', _fmt(outcome.startIso!));
    row('Place', outcome.place);
    if (outcome.people.isNotEmpty) row('People', outcome.people.join(', '));
    row('Reason', outcome.reason);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Banner(
          color: outcome.kind == _Kind.ok ? AppColors.confirmed : AppColors.pending,
          text: outcome.kind == _Kind.ok
              ? 'Saved as pending — review it in Dad mode.'
              : "Couldn't find a date/time — add one and try again.",
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: lines),
          ),
        ),
        if (outcome.kind == _Kind.ok) ...[
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      ],
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.color, required this.text});
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
    );
  }
}

enum _Kind { ok, noTime, error }

class _Outcome {
  _Outcome._(this.kind,
      {this.title, this.startIso, this.place, this.people = const [], this.reason, this.message});
  factory _Outcome.ok({
    required String title,
    String? startIso,
    String? place,
    List<String> people = const [],
    String? reason,
  }) =>
      _Outcome._(_Kind.ok,
          title: title, startIso: startIso, place: place, people: people, reason: reason);
  factory _Outcome.noTime({String? title, String? place, List<String> people = const []}) =>
      _Outcome._(_Kind.noTime, title: title, place: place, people: people);
  factory _Outcome.error(String message) => _Outcome._(_Kind.error, message: message);

  final _Kind kind;
  final String? title;
  final String? startIso;
  final String? place;
  final List<String> people;
  final String? reason;
  final String? message;
}

String _fmt(String iso) {
  final d = DateTime.parse(iso).toLocal();
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final ampm = d.hour < 12 ? 'AM' : 'PM';
  final min = d.minute.toString().padLeft(2, '0');
  return '${months[d.month - 1]} ${d.day} · $h:$min $ampm';
}
