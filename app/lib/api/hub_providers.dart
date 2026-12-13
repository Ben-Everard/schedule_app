import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hub_api/hub_api.dart';

/// Base URL of the hub.
///
/// Default targets the Android emulator's alias for the host machine's
/// localhost (10.0.2.2). Override at build/run time with:
///   flutter run --dart-define=HUB_BASE_URL=http://100.x.y.z:8080   (Tailscale IP)
const hubBaseUrl = String.fromEnvironment(
  'HUB_BASE_URL',
  defaultValue: 'http://10.0.2.2:8080',
);

/// The generated hub client (dio under the hood), shared across the app.
final hubApiProvider = Provider<HubApi>((ref) {
  return HubApi(basePathOverride: hubBaseUrl);
});

/// Mom's DayView, pulled from the hub. autoDispose so it refetches when the
/// Today screen is reopened; refresh by invalidating this provider.
final dayViewProvider = FutureProvider.autoDispose<DayView>((ref) async {
  final api = ref.watch(hubApiProvider);
  final response = await api.getDayviewApi().dayviewGet();
  final data = response.data;
  if (data == null) {
    throw StateError('The hub returned an empty DayView.');
  }
  return data;
});

/// All events (every status/audience) — for Dad mode, which is unfiltered.
final eventsProvider = FutureProvider.autoDispose<List<Event>>((ref) async {
  final api = ref.watch(hubApiProvider);
  final response = await api.getEventsApi().eventsGet();
  final list = response.data?.toList() ?? <Event>[];
  list.sort((a, b) => a.start.compareTo(b.start));
  return list;
});

/// Polls the hub's current version (via the X-Hub-Version header) every few
/// seconds. A stand-in for the FCM refresh ping: when this value changes, the
/// UI knows the hub has newer content and can refetch. One source, one version.
final hubVersionProvider = StreamProvider.autoDispose<int>((ref) async* {
  final dio = ref.watch(hubApiProvider).dio;
  while (true) {
    try {
      final res = await dio.get<void>('/health');
      final v = int.tryParse(res.headers.value('x-hub-version') ?? '');
      if (v != null) yield v;
    } catch (_) {
      // Hub unreachable — keep polling quietly.
    }
    await Future<void>.delayed(const Duration(seconds: 5));
  }
});
