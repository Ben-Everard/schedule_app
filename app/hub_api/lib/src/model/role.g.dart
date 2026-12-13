// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const Role _$mom = const Role._('mom');
const Role _$dad = const Role._('dad');
const Role _$family = const Role._('family');
const Role _$admin = const Role._('admin');

Role _$valueOf(String name) {
  switch (name) {
    case 'mom':
      return _$mom;
    case 'dad':
      return _$dad;
    case 'family':
      return _$family;
    case 'admin':
      return _$admin;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<Role> _$values = BuiltSet<Role>(const <Role>[
  _$mom,
  _$dad,
  _$family,
  _$admin,
]);

class _$RoleMeta {
  const _$RoleMeta();
  Role get mom => _$mom;
  Role get dad => _$dad;
  Role get family => _$family;
  Role get admin => _$admin;
  Role valueOf(String name) => _$valueOf(name);
  BuiltSet<Role> get values => _$values;
}

abstract class _$RoleMixin {
  // ignore: non_constant_identifier_names
  _$RoleMeta get Role => const _$RoleMeta();
}

Serializer<Role> _$roleSerializer = _$RoleSerializer();

class _$RoleSerializer implements PrimitiveSerializer<Role> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'mom': 'mom',
    'dad': 'dad',
    'family': 'family',
    'admin': 'admin',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'mom': 'mom',
    'dad': 'dad',
    'family': 'family',
    'admin': 'admin',
  };

  @override
  final Iterable<Type> types = const <Type>[Role];
  @override
  final String wireName = 'Role';

  @override
  Object serialize(Serializers serializers, Role object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  Role deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      Role.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
