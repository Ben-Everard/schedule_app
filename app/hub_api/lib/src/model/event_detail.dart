//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:hub_api/src/model/asset_ref.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'event_detail.g.dart';

/// EventDetail
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [when_] 
/// * [place] 
/// * [placeDescription] 
/// * [people] 
/// * [driver] 
/// * [getReady] 
/// * [leave] 
/// * [expectedReturn] 
/// * [bring] 
/// * [reason] 
/// * [reassurance] 
/// * [photo] 
@BuiltValue()
abstract class EventDetail implements Built<EventDetail, EventDetailBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'when')
  String? get when_;

  @BuiltValueField(wireName: r'place')
  String? get place;

  @BuiltValueField(wireName: r'placeDescription')
  String? get placeDescription;

  @BuiltValueField(wireName: r'people')
  BuiltList<String>? get people;

  @BuiltValueField(wireName: r'driver')
  String? get driver;

  @BuiltValueField(wireName: r'getReady')
  String? get getReady;

  @BuiltValueField(wireName: r'leave')
  String? get leave;

  @BuiltValueField(wireName: r'expectedReturn')
  String? get expectedReturn;

  @BuiltValueField(wireName: r'bring')
  BuiltList<String>? get bring;

  @BuiltValueField(wireName: r'reason')
  String? get reason;

  @BuiltValueField(wireName: r'reassurance')
  String? get reassurance;

  @BuiltValueField(wireName: r'photo')
  AssetRef? get photo;

  EventDetail._();

  factory EventDetail([void updates(EventDetailBuilder b)]) = _$EventDetail;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(EventDetailBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<EventDetail> get serializer => _$EventDetailSerializer();
}

class _$EventDetailSerializer implements PrimitiveSerializer<EventDetail> {
  @override
  final Iterable<Type> types = const [EventDetail, _$EventDetail];

  @override
  final String wireName = r'EventDetail';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    EventDetail object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.when_ != null) {
      yield r'when';
      yield serializers.serialize(
        object.when_,
        specifiedType: const FullType(String),
      );
    }
    if (object.place != null) {
      yield r'place';
      yield serializers.serialize(
        object.place,
        specifiedType: const FullType(String),
      );
    }
    if (object.placeDescription != null) {
      yield r'placeDescription';
      yield serializers.serialize(
        object.placeDescription,
        specifiedType: const FullType(String),
      );
    }
    if (object.people != null) {
      yield r'people';
      yield serializers.serialize(
        object.people,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.driver != null) {
      yield r'driver';
      yield serializers.serialize(
        object.driver,
        specifiedType: const FullType(String),
      );
    }
    if (object.getReady != null) {
      yield r'getReady';
      yield serializers.serialize(
        object.getReady,
        specifiedType: const FullType(String),
      );
    }
    if (object.leave != null) {
      yield r'leave';
      yield serializers.serialize(
        object.leave,
        specifiedType: const FullType(String),
      );
    }
    if (object.expectedReturn != null) {
      yield r'expectedReturn';
      yield serializers.serialize(
        object.expectedReturn,
        specifiedType: const FullType(String),
      );
    }
    if (object.bring != null) {
      yield r'bring';
      yield serializers.serialize(
        object.bring,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.reason != null) {
      yield r'reason';
      yield serializers.serialize(
        object.reason,
        specifiedType: const FullType(String),
      );
    }
    if (object.reassurance != null) {
      yield r'reassurance';
      yield serializers.serialize(
        object.reassurance,
        specifiedType: const FullType(String),
      );
    }
    if (object.photo != null) {
      yield r'photo';
      yield serializers.serialize(
        object.photo,
        specifiedType: const FullType(AssetRef),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    EventDetail object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EventDetailBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'when':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.when_ = valueDes;
          break;
        case r'place':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.place = valueDes;
          break;
        case r'placeDescription':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.placeDescription = valueDes;
          break;
        case r'people':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.people.replace(valueDes);
          break;
        case r'driver':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.driver = valueDes;
          break;
        case r'getReady':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.getReady = valueDes;
          break;
        case r'leave':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.leave = valueDes;
          break;
        case r'expectedReturn':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.expectedReturn = valueDes;
          break;
        case r'bring':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.bring.replace(valueDes);
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reason = valueDes;
          break;
        case r'reassurance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reassurance = valueDes;
          break;
        case r'photo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AssetRef),
          ) as AssetRef?;
          if (valueDes == null) continue;
          result.photo.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  EventDetail deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = EventDetailBuilder();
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


