import 'package:home_widget/home_widget.dart';
import 'package:hub_api/hub_api.dart';

/// Push the current DayView into the native home-screen widget.
///
/// The widget is deliberately dumb: we compute the exact lines here (same calm
/// wording as the app) and store them; the Kotlin side just draws them. Called
/// whenever the app has a fresh DayView.
Future<void> pushTodayToWidget(DayView view) async {
  final focus = _focus(view);

  await HomeWidget.saveWidgetData<String>('day', view.dayName);
  await HomeWidget.saveWidgetData<String>('date', view.dateLabel);
  await HomeWidget.saveWidgetData<String>('part', _prettyPart(view.partOfDay));
  await HomeWidget.saveWidgetData<String>('focusLabel', focus.label);
  await HomeWidget.saveWidgetData<String>('focus', focus.text);
  await HomeWidget.saveWidgetData<String>('upNext', _upNext(view));

  await HomeWidget.updateWidget(
    androidName: 'TodayWidgetProvider',
    // iOSName would go here when/if an iOS widget is added.
  );
}

class _Focus {
  const _Focus(this.label, this.text);
  final String label;
  final String text;
}

/// The single most relevant line: what's happening now, else what's next, else
/// the first thing today, else a calm "nothing" message.
_Focus _focus(DayView view) {
  if (view.now != null) return _Focus('Right now', view.now!.sentence);
  if (view.next != null) return _Focus('Next', view.next!.sentence);
  for (final section in view.sections) {
    if (section.items.isNotEmpty) {
      return _Focus('Today', section.items.first.sentence);
    }
  }
  return const _Focus('', 'Nothing on the calendar today.');
}

/// When something is happening now AND there's a next item, show that next item
/// as a secondary line. Otherwise blank (and the widget hides the row).
String _upNext(DayView view) {
  if (view.now != null && view.next != null) {
    return 'Next: ${view.next!.sentence}';
  }
  return '';
}

String _prettyPart(PartOfDay part) {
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
