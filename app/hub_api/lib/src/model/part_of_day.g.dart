// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'part_of_day.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PartOfDay _$morning = const PartOfDay._('morning');
const PartOfDay _$afternoon = const PartOfDay._('afternoon');
const PartOfDay _$evening = const PartOfDay._('evening');
const PartOfDay _$night = const PartOfDay._('night');

PartOfDay _$valueOf(String name) {
  switch (name) {
    case 'morning':
      return _$morning;
    case 'afternoon':
      return _$afternoon;
    case 'evening':
      return _$evening;
    case 'night':
      return _$night;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PartOfDay> _$values = BuiltSet<PartOfDay>(const <PartOfDay>[
  _$morning,
  _$afternoon,
  _$evening,
  _$night,
]);

class _$PartOfDayMeta {
  const _$PartOfDayMeta();
  PartOfDay get morning => _$morning;
  PartOfDay get afternoon => _$afternoon;
  PartOfDay get evening => _$evening;
  PartOfDay get night => _$night;
  PartOfDay valueOf(String name) => _$valueOf(name);
  BuiltSet<PartOfDay> get values => _$values;
}

abstract class _$PartOfDayMixin {
  // ignore: non_constant_identifier_names
  _$PartOfDayMeta get PartOfDay => const _$PartOfDayMeta();
}

Serializer<PartOfDay> _$partOfDaySerializer = _$PartOfDaySerializer();

class _$PartOfDaySerializer implements PrimitiveSerializer<PartOfDay> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'morning': 'morning',
    'afternoon': 'afternoon',
    'evening': 'evening',
    'night': 'night',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'morning': 'morning',
    'afternoon': 'afternoon',
    'evening': 'evening',
    'night': 'night',
  };

  @override
  final Iterable<Type> types = const <Type>[PartOfDay];
  @override
  final String wireName = 'PartOfDay';

  @override
  Object serialize(Serializers serializers, PartOfDay object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  PartOfDay deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      PartOfDay.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
