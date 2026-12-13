// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_state.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const EventState _$done = const EventState._('done');
const EventState _$now = const EventState._('now');
const EventState _$upcoming = const EventState._('upcoming');
const EventState _$moved = const EventState._('moved');

EventState _$valueOf(String name) {
  switch (name) {
    case 'done':
      return _$done;
    case 'now':
      return _$now;
    case 'upcoming':
      return _$upcoming;
    case 'moved':
      return _$moved;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EventState> _$values = BuiltSet<EventState>(const <EventState>[
  _$done,
  _$now,
  _$upcoming,
  _$moved,
]);

class _$EventStateMeta {
  const _$EventStateMeta();
  EventState get done => _$done;
  EventState get now => _$now;
  EventState get upcoming => _$upcoming;
  EventState get moved => _$moved;
  EventState valueOf(String name) => _$valueOf(name);
  BuiltSet<EventState> get values => _$values;
}

abstract class _$EventStateMixin {
  // ignore: non_constant_identifier_names
  _$EventStateMeta get EventState => const _$EventStateMeta();
}

Serializer<EventState> _$eventStateSerializer = _$EventStateSerializer();

class _$EventStateSerializer implements PrimitiveSerializer<EventState> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'done': 'done',
    'now': 'now',
    'upcoming': 'upcoming',
    'moved': 'moved',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'done': 'done',
    'now': 'now',
    'upcoming': 'upcoming',
    'moved': 'moved',
  };

  @override
  final Iterable<Type> types = const <Type>[EventState];
  @override
  final String wireName = 'EventState';

  @override
  Object serialize(Serializers serializers, EventState object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  EventState deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      EventState.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
