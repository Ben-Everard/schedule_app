//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'event_source.g.dart';

class EventSource extends EnumClass {

  @BuiltValueEnumConst(wireName: r'manual')
  static const EventSource manual = _$manual;
  @BuiltValueEnumConst(wireName: r'google_calendar')
  static const EventSource googleCalendar = _$googleCalendar;

  static Serializer<EventSource> get serializer => _$eventSourceSerializer;

  const EventSource._(String name): super(name);

  static BuiltSet<EventSource> get values => _$values;
  static EventSource valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class EventSourceMixin = Object with _$EventSourceMixin;

