//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'move_input.g.dart';

/// MoveInput
///
/// Properties:
/// * [start] - An instant in time, stored UTC, ISO-8601 with offset.
/// * [end] - An instant in time, stored UTC, ISO-8601 with offset.
@BuiltValue()
abstract class MoveInput implements Built<MoveInput, MoveInputBuilder> {
  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'start')
  DateTime get start;

  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'end')
  DateTime? get end;

  MoveInput._();

  factory MoveInput([void updates(MoveInputBuilder b)]) = _$MoveInput;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MoveInputBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MoveInput> get serializer => _$MoveInputSerializer();
}

class _$MoveInputSerializer implements PrimitiveSerializer<MoveInput> {
  @override
  final Iterable<Type> types = const [MoveInput, _$MoveInput];

  @override
  final String wireName = r'MoveInput';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MoveInput object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'start';
    yield serializers.serialize(
      object.start,
      specifiedType: const FullType(DateTime),
    );
    if (object.end != null) {
      yield r'end';
      yield serializers.serialize(
        object.end,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MoveInput object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MoveInputBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.start = valueDes;
          break;
        case r'end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.end = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MoveInput deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MoveInputBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


