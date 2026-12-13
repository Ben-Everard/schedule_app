// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const EventSource _$manual = const EventSource._('manual');
const EventSource _$googleCalendar = const EventSource._('googleCalendar');

EventSource _$valueOf(String name) {
  switch (name) {
    case 'manual':
      return _$manual;
    case 'googleCalendar':
      return _$googleCalendar;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EventSource> _$values =
    BuiltSet<EventSource>(const <EventSource>[
  _$manual,
  _$googleCalendar,
]);

class _$EventSourceMeta {
  const _$EventSourceMeta();
  EventSource get manual => _$manual;
  EventSource get googleCalendar => _$googleCalendar;
  EventSource valueOf(String name) => _$valueOf(name);
  BuiltSet<EventSource> get values => _$values;
}

abstract class _$EventSourceMixin {
  // ignore: non_constant_identifier_names
  _$EventSourceMeta get EventSource => const _$EventSourceMeta();
}

Serializer<EventSource> _$eventSourceSerializer = _$EventSourceSerializer();

class _$EventSourceSerializer implements PrimitiveSerializer<EventSource> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'manual': 'manual',
    'googleCalendar': 'google_calendar',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'manual': 'manual',
    'google_calendar': 'googleCalendar',
  };

  @override
  final Iterable<Type> types = const <Type>[EventSource];
  @override
  final String wireName = 'EventSource';

  @override
  Object serialize(Serializers serializers, EventSource object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  EventSource deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      EventSource.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
