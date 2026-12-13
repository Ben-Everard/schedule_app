//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'show_to_mom.g.dart';

/// Per-field visibility for Mom. Absent or false means the field is hidden.
///
/// Properties:
/// * [title] 
/// * [start] 
/// * [end] 
/// * [getReadyAt] 
/// * [leaveAt] 
/// * [expectedReturnAt] 
/// * [driverId] 
/// * [attendeeIds] 
/// * [placeId] 
/// * [reason] 
/// * [bring] 
/// * [reassurance] 
/// * [photo] 
@BuiltValue()
abstract class ShowToMom implements Built<ShowToMom, ShowToMomBuilder> {
  @BuiltValueField(wireName: r'title')
  bool? get title;

  @BuiltValueField(wireName: r'start')
  bool? get start;

  @BuiltValueField(wireName: r'end')
  bool? get end;

  @BuiltValueField(wireName: r'getReadyAt')
  bool? get getReadyAt;

  @BuiltValueField(wireName: r'leaveAt')
  bool? get leaveAt;

  @BuiltValueField(wireName: r'expectedReturnAt')
  bool? get expectedReturnAt;

  @BuiltValueField(wireName: r'driverId')
  bool? get driverId;

  @BuiltValueField(wireName: r'attendeeIds')
  bool? get attendeeIds;

  @BuiltValueField(wireName: r'placeId')
  bool? get placeId;

  @BuiltValueField(wireName: r'reason')
  bool? get reason;

  @BuiltValueField(wireName: r'bring')
  bool? get bring;

  @BuiltValueField(wireName: r'reassurance')
  bool? get reassurance;

  @BuiltValueField(wireName: r'photo')
  bool? get photo;

  ShowToMom._();

  factory ShowToMom([void updates(ShowToMomBuilder b)]) = _$ShowToMom;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ShowToMomBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ShowToMom> get serializer => _$ShowToMomSerializer();
}

class _$ShowToMomSerializer implements PrimitiveSerializer<ShowToMom> {
  @override
  final Iterable<Type> types = const [ShowToMom, _$ShowToMom];

  @override
  final String wireName = r'ShowToMom';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ShowToMom object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(bool),
      );
    }
    if (object.start != null) {
      yield r'start';
      yield serializers.serialize(
        object.start,
        specifiedType: const FullType(bool),
      );
    }
    if (object.end != null) {
      yield r'end';
      yield serializers.serialize(
        object.end,
        specifiedType: const FullType(bool),
      );
    }
    if (object.getReadyAt != null) {
      yield r'getReadyAt';
      yield serializers.serialize(
        object.getReadyAt,
        specifiedType: const FullType(bool),
      );
    }
    if (object.leaveAt != null) {
      yield r'leaveAt';
      yield serializers.serialize(
        object.leaveAt,
        specifiedType: const FullType(bool),
      );
    }
    if (object.expectedReturnAt != null) {
      yield r'expectedReturnAt';
      yield serializers.serialize(
        object.expectedReturnAt,
        specifiedType: const FullType(bool),
      );
    }
    if (object.driverId != null) {
      yield r'driverId';
      yield serializers.serialize(
        object.driverId,
        specifiedType: const FullType(bool),
      );
    }
    if (object.attendeeIds != null) {
      yield r'attendeeIds';
      yield serializers.serialize(
        object.attendeeIds,
        specifiedType: const FullType(bool),
      );
    }
    if (object.placeId != null) {
      yield r'placeId';
      yield serializers.serialize(
        object.placeId,
        specifiedType: const FullType(bool),
      );
    }
    if (object.reason != null) {
      yield r'reason';
      yield serializers.serialize(
        object.reason,
        specifiedType: const FullType(bool),
      );
    }
    if (object.bring != null) {
      yield r'bring';
      yield serializers.serialize(
        object.bring,
        specifiedType: const FullType(bool),
      );
    }
    if (object.reassurance != null) {
      yield r'reassurance';
      yield serializers.serialize(
        object.reassurance,
        specifiedType: const FullType(bool),
      );
    }
    if (object.photo != null) {
      yield r'photo';
      yield serializers.serialize(
        object.photo,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ShowToMom object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ShowToMomBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.start = valueDes;
          break;
        case r'end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.end = valueDes;
          break;
        case r'getReadyAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.getReadyAt = valueDes;
          break;
        case r'leaveAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.leaveAt = valueDes;
          break;
        case r'expectedReturnAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.expectedReturnAt = valueDes;
          break;
        case r'driverId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.driverId = valueDes;
          break;
        case r'attendeeIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.attendeeIds = valueDes;
          break;
        case r'placeId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.placeId = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.reason = valueDes;
          break;
        case r'bring':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.bring = valueDes;
          break;
        case r'reassurance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.reassurance = valueDes;
          break;
        case r'photo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.photo = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ShowToMom deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ShowToMomBuilder();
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


