//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hub_api/src/model/cancel_display.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cancel_input.g.dart';

/// CancelInput
///
/// Properties:
/// * [cancelDisplay] 
@BuiltValue()
abstract class CancelInput implements Built<CancelInput, CancelInputBuilder> {
  @BuiltValueField(wireName: r'cancelDisplay')
  CancelDisplay get cancelDisplay;
  // enum cancelDisplayEnum {  hide,  show_as_moved,  };

  CancelInput._();

  factory CancelInput([void updates(CancelInputBuilder b)]) = _$CancelInput;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CancelInputBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CancelInput> get serializer => _$CancelInputSerializer();
}

class _$CancelInputSerializer implements PrimitiveSerializer<CancelInput> {
  @override
  final Iterable<Type> types = const [CancelInput, _$CancelInput];

  @override
  final String wireName = r'CancelInput';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CancelInput object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'cancelDisplay';
    yield serializers.serialize(
      object.cancelDisplay,
      specifiedType: const FullType(CancelDisplay),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CancelInput object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CancelInputBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cancelDisplay':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CancelDisplay),
          ) as CancelDisplay;
          result.cancelDisplay = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CancelInput deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CancelInputBuilder();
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


