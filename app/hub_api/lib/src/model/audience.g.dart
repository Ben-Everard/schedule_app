// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audience.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const Audience _$mom = const Audience._('mom');
const Audience _$household = const Audience._('household');
const Audience _$dadOnly = const Audience._('dadOnly');

Audience _$valueOf(String name) {
  switch (name) {
    case 'mom':
      return _$mom;
    case 'household':
      return _$household;
    case 'dadOnly':
      return _$dadOnly;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<Audience> _$values = BuiltSet<Audience>(const <Audience>[
  _$mom,
  _$household,
  _$dadOnly,
]);

class _$AudienceMeta {
  const _$AudienceMeta();
  Audience get mom => _$mom;
  Audience get household => _$household;
  Audience get dadOnly => _$dadOnly;
  Audience valueOf(String name) => _$valueOf(name);
  BuiltSet<Audience> get values => _$values;
}

abstract class _$AudienceMixin {
  // ignore: non_constant_identifier_names
  _$AudienceMeta get Audience => const _$AudienceMeta();
}

Serializer<Audience> _$audienceSerializer = _$AudienceSerializer();

class _$AudienceSerializer implements PrimitiveSerializer<Audience> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'mom': 'mom',
    'household': 'household',
    'dadOnly': 'dad_only',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'mom': 'mom',
    'household': 'household',
    'dad_only': 'dadOnly',
  };

  @override
  final Iterable<Type> types = const <Type>[Audience];
  @override
  final String wireName = 'Audience';

  @override
  Object serialize(Serializers serializers, Audience object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  Audience deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      Audience.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
