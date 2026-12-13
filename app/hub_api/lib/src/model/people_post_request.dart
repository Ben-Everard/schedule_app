//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hub_api/src/model/asset_ref.dart';
import 'package:hub_api/src/model/role.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'people_post_request.g.dart';

/// PeoplePostRequest
///
/// Properties:
/// * [displayName] 
/// * [relationToMom] 
/// * [photo] 
/// * [role] 
@BuiltValue()
abstract class PeoplePostRequest implements Built<PeoplePostRequest, PeoplePostRequestBuilder> {
  @BuiltValueField(wireName: r'displayName')
  String get displayName;

  @BuiltValueField(wireName: r'relationToMom')
  String? get relationToMom;

  @BuiltValueField(wireName: r'photo')
  AssetRef? get photo;

  @BuiltValueField(wireName: r'role')
  Role get role;
  // enum roleEnum {  mom,  dad,  family,  admin,  };

  PeoplePostRequest._();

  factory PeoplePostRequest([void updates(PeoplePostRequestBuilder b)]) = _$PeoplePostRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PeoplePostRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PeoplePostRequest> get serializer => _$PeoplePostRequestSerializer();
}

class _$PeoplePostRequestSerializer implements PrimitiveSerializer<PeoplePostRequest> {
  @override
  final Iterable<Type> types = const [PeoplePostRequest, _$PeoplePostRequest];

  @override
  final String wireName = r'PeoplePostRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PeoplePostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'displayName';
    yield serializers.serialize(
      object.displayName,
      specifiedType: const FullType(String),
    );
    if (object.relationToMom != null) {
      yield r'relationToMom';
      yield serializers.serialize(
        object.relationToMom,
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
    yield r'role';
    yield serializers.serialize(
      object.role,
      specifiedType: const FullType(Role),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PeoplePostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PeoplePostRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'displayName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.displayName = valueDes;
          break;
        case r'relationToMom':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.relationToMom = valueDes;
          break;
        case r'photo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AssetRef),
          ) as AssetRef?;
          if (valueDes == null) continue;
          result.photo.replace(valueDes);
          break;
        case r'role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Role),
          ) as Role;
          result.role = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PeoplePostRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PeoplePostRequestBuilder();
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


