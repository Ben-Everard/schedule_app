import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'screens/today_screen.dart';
import 'theme.dart';

void main() {
  runApp(const ProviderScope(child: LocalHouseApp()));
}

class LocalHouseApp extends StatelessWidget {
  const LocalHouseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Local House',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      scrollBehavior: const _NoStretchScrollBehavior(),
      home: const TodayScreen(),
    );
  }
}

/// Drops the Android overscroll "stretch" (and glow) — scrolling past the end
/// just stops, which reads calmer for Mom.
class _NoStretchScrollBehavior extends MaterialScrollBehavior {
  const _NoStretchScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) =>
      child;
}
