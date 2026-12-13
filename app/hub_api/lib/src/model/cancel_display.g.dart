// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_display.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CancelDisplay _$hide_ = const CancelDisplay._('hide_');
const CancelDisplay _$showAsMoved = const CancelDisplay._('showAsMoved');

CancelDisplay _$valueOf(String name) {
  switch (name) {
    case 'hide_':
      return _$hide_;
    case 'showAsMoved':
      return _$showAsMoved;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CancelDisplay> _$values =
    BuiltSet<CancelDisplay>(const <CancelDisplay>[
  _$hide_,
  _$showAsMoved,
]);

class _$CancelDisplayMeta {
  const _$CancelDisplayMeta();
  CancelDisplay get hide_ => _$hide_;
  CancelDisplay get showAsMoved => _$showAsMoved;
  CancelDisplay valueOf(String name) => _$valueOf(name);
  BuiltSet<CancelDisplay> get values => _$values;
}

abstract class _$CancelDisplayMixin {
  // ignore: non_constant_identifier_names
  _$CancelDisplayMeta get CancelDisplay => const _$CancelDisplayMeta();
}

Serializer<CancelDisplay> _$cancelDisplaySerializer =
    _$CancelDisplaySerializer();

class _$CancelDisplaySerializer implements PrimitiveSerializer<CancelDisplay> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'hide_': 'hide',
    'showAsMoved': 'show_as_moved',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'hide': 'hide_',
    'show_as_moved': 'showAsMoved',
  };

  @override
  final Iterable<Type> types = const <Type>[CancelDisplay];
  @override
  final String wireName = 'CancelDisplay';

  @override
  Object serialize(Serializers serializers, CancelDisplay object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  CancelDisplay deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      CancelDisplay.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
