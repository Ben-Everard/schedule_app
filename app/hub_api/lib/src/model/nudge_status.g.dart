// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nudge_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const NudgeStatus _$scheduled = const NudgeStatus._('scheduled');
const NudgeStatus _$sent = const NudgeStatus._('sent');
const NudgeStatus _$done = const NudgeStatus._('done');
const NudgeStatus _$snoozed = const NudgeStatus._('snoozed');
const NudgeStatus _$dismissed = const NudgeStatus._('dismissed');

NudgeStatus _$valueOf(String name) {
  switch (name) {
    case 'scheduled':
      return _$scheduled;
    case 'sent':
      return _$sent;
    case 'done':
      return _$done;
    case 'snoozed':
      return _$snoozed;
    case 'dismissed':
      return _$dismissed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<NudgeStatus> _$values =
    BuiltSet<NudgeStatus>(const <NudgeStatus>[
  _$scheduled,
  _$sent,
  _$done,
  _$snoozed,
  _$dismissed,
]);

class _$NudgeStatusMeta {
  const _$NudgeStatusMeta();
  NudgeStatus get scheduled => _$scheduled;
  NudgeStatus get sent => _$sent;
  NudgeStatus get done => _$done;
  NudgeStatus get snoozed => _$snoozed;
  NudgeStatus get dismissed => _$dismissed;
  NudgeStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<NudgeStatus> get values => _$values;
}

abstract class _$NudgeStatusMixin {
  // ignore: non_constant_identifier_names
  _$NudgeStatusMeta get NudgeStatus => const _$NudgeStatusMeta();
}

Serializer<NudgeStatus> _$nudgeStatusSerializer = _$NudgeStatusSerializer();

class _$NudgeStatusSerializer implements PrimitiveSerializer<NudgeStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'scheduled': 'scheduled',
    'sent': 'sent',
    'done': 'done',
    'snoozed': 'snoozed',
    'dismissed': 'dismissed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'scheduled': 'scheduled',
    'sent': 'sent',
    'done': 'done',
    'snoozed': 'snoozed',
    'dismissed': 'dismissed',
  };

  @override
  final Iterable<Type> types = const <Type>[NudgeStatus];
  @override
  final String wireName = 'NudgeStatus';

  @override
  Object serialize(Serializers serializers, NudgeStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  NudgeStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      NudgeStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
