// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const EventStatus _$pendingConfirmation =
    const EventStatus._('pendingConfirmation');
const EventStatus _$confirmed = const EventStatus._('confirmed');
const EventStatus _$cancelled = const EventStatus._('cancelled');
const EventStatus _$moved = const EventStatus._('moved');

EventStatus _$valueOf(String name) {
  switch (name) {
    case 'pendingConfirmation':
      return _$pendingConfirmation;
    case 'confirmed':
      return _$confirmed;
    case 'cancelled':
      return _$cancelled;
    case 'moved':
      return _$moved;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EventStatus> _$values =
    BuiltSet<EventStatus>(const <EventStatus>[
  _$pendingConfirmation,
  _$confirmed,
  _$cancelled,
  _$moved,
]);

class _$EventStatusMeta {
  const _$EventStatusMeta();
  EventStatus get pendingConfirmation => _$pendingConfirmation;
  EventStatus get confirmed => _$confirmed;
  EventStatus get cancelled => _$cancelled;
  EventStatus get moved => _$moved;
  EventStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<EventStatus> get values => _$values;
}

abstract class _$EventStatusMixin {
  // ignore: non_constant_identifier_names
  _$EventStatusMeta get EventStatus => const _$EventStatusMeta();
}

Serializer<EventStatus> _$eventStatusSerializer = _$EventStatusSerializer();

class _$EventStatusSerializer implements PrimitiveSerializer<EventStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pendingConfirmation': 'pending_confirmation',
    'confirmed': 'confirmed',
    'cancelled': 'cancelled',
    'moved': 'moved',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'pending_confirmation': 'pendingConfirmation',
    'confirmed': 'confirmed',
    'cancelled': 'cancelled',
    'moved': 'moved',
  };

  @override
  final Iterable<Type> types = const <Type>[EventStatus];
  @override
  final String wireName = 'EventStatus';

  @override
  Object serialize(Serializers serializers, EventStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  EventStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      EventStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
