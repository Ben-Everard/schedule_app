import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';

import '../api/hub_providers.dart';

/// What the one shared player is doing right now. `key` identifies which audio
/// (e.g. `/audio/today` or `/audio/event/{id}`) so each button knows whether
/// *it* is the one playing.
enum PlaybackStatus { idle, loading, playing }

class PlaybackState {
  const PlaybackState(this.status, {this.key, this.error});

  final PlaybackStatus status;
  final String? key;
  final String? error;

  bool isActive(String k) => key == k && status != PlaybackStatus.idle;
}

/// One shared player for the whole app, so Mom only ever hears one thing at a
/// time. Audio is fetched as BYTES through dio (not streamed by URL): the hub
/// synthesizes on demand and can take several seconds, which would trip the
/// audio engine's short HTTP timeouts — dio waits patiently instead.
final playbackProvider =
    StateNotifierProvider<PlaybackController, PlaybackState>((ref) {
  final dio = ref.watch(hubApiProvider).dio;
  final controller = PlaybackController(dio);
  ref.onDispose(controller.dispose);
  return controller;
});

class PlaybackController extends StateNotifier<PlaybackState> {
  PlaybackController(this._dio)
      : super(const PlaybackState(PlaybackStatus.idle)) {
    _sub = _player.playerStateStream.listen((s) {
      if (s.processingState == ProcessingState.completed) {
        _player.stop();
        if (mounted) state = const PlaybackState(PlaybackStatus.idle);
      }
    });
  }

  final Dio _dio;
  final AudioPlayer _player = AudioPlayer();
  late final StreamSubscription<PlayerState> _sub;

  /// Tap once to play [path]; tap the same one again to stop. Starting a new
  /// one stops whatever was playing.
  Future<void> toggle(String path) async {
    if (state.isActive(path)) {
      await stop();
      return;
    }
    await _player.stop();
    state = PlaybackState(PlaybackStatus.loading, key: path);
    try {
      final res = await _dio.get<List<int>>(
        path,
        options: Options(
          responseType: ResponseType.bytes,
          // Synthesis (esp. the first call while the model warms up) is slow.
          receiveTimeout: const Duration(seconds: 120),
        ),
      );
      final bytes = Uint8List.fromList(res.data ?? const <int>[]);
      if (bytes.isEmpty) throw Exception('empty audio');
      await _player.setAudioSource(_BytesSource(bytes));
      if (!mounted) return;
      state = PlaybackState(PlaybackStatus.playing, key: path);
      await _player.play();
    } catch (_) {
      if (mounted) {
        state = PlaybackState(PlaybackStatus.idle, key: path, error: 'unavailable');
      }
    }
  }

  Future<void> stop() async {
    await _player.stop();
    if (mounted) state = const PlaybackState(PlaybackStatus.idle);
  }

  @override
  void dispose() {
    _sub.cancel();
    _player.dispose();
    super.dispose();
  }
}

/// Plays already-downloaded WAV bytes (avoids a second network round-trip and
/// any URL-streaming timeout issues).
class _BytesSource extends StreamAudioSource {
  _BytesSource(this._bytes);

  final Uint8List _bytes;

  @override
  Future<StreamAudioResponse> request([int? start, int? end]) async {
    final s = start ?? 0;
    final e = end ?? _bytes.length;
    return StreamAudioResponse(
      sourceLength: _bytes.length,
      contentLength: e - s,
      offset: s,
      stream: Stream<List<int>>.value(_bytes.sublist(s, e)),
      contentType: 'audio/wav',
    );
  }
}

/// A calm play/stop button that drives the shared player. [big] renders the
/// large "Play today" pill; otherwise a compact per-event button.
class PlayButton extends ConsumerWidget {
  const PlayButton({
    super.key,
    required this.path,
    this.label = 'Play',
    this.big = false,
  });

  final String path;
  final String label;
  final bool big;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playback = ref.watch(playbackProvider);
    final active = playback.key == path ? playback.status : PlaybackStatus.idle;

    final Widget icon;
    final String text;
    switch (active) {
      case PlaybackStatus.loading:
        icon = const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(strokeWidth: 2.5, color: Color(0xFF3B6B3B)),
        );
        text = 'Just a moment…';
      case PlaybackStatus.playing:
        icon = const Icon(Icons.stop_rounded, color: Color(0xFF3B6B3B));
        text = 'Stop';
      case PlaybackStatus.idle:
        icon = const Icon(Icons.volume_up_rounded, color: Color(0xFF3B6B3B));
        text = label;
    }

    final fontSize = big ? 24.0 : 20.0;
    final vPad = big ? 18.0 : 12.0;

    return Semantics(
      button: true,
      label: text,
      child: Material(
        color: const Color(0xFFEAF2EA),
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => ref.read(playbackProvider.notifier).toggle(path),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: vPad),
            child: Row(
              mainAxisSize: big ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon,
                const SizedBox(width: 12),
                Text(
                  text,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF2B2B2B),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
