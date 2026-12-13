//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hub_api/src/model/nudge_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'nudges_post_request.g.dart';

/// NudgesPostRequest
///
/// Properties:
/// * [targetPersonId] - Reference to a Person by id.
/// * [at] - An instant in time, stored UTC, ISO-8601 with offset.
/// * [text] 
/// * [relatedEventId] 
/// * [status] 
@BuiltValue()
abstract class NudgesPostRequest implements Built<NudgesPostRequest, NudgesPostRequestBuilder> {
  /// Reference to a Person by id.
  @BuiltValueField(wireName: r'targetPersonId')
  String get targetPersonId;

  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'at')
  DateTime get at;

  @BuiltValueField(wireName: r'text')
  String get text;

  @BuiltValueField(wireName: r'relatedEventId')
  String? get relatedEventId;

  @BuiltValueField(wireName: r'status')
  NudgeStatus get status;
  // enum statusEnum {  scheduled,  sent,  done,  snoozed,  dismissed,  };

  NudgesPostRequest._();

  factory NudgesPostRequest([void updates(NudgesPostRequestBuilder b)]) = _$NudgesPostRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(NudgesPostRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<NudgesPostRequest> get serializer => _$NudgesPostRequestSerializer();
}

class _$NudgesPostRequestSerializer implements PrimitiveSerializer<NudgesPostRequest> {
  @override
  final Iterable<Type> types = const [NudgesPostRequest, _$NudgesPostRequest];

  @override
  final String wireName = r'NudgesPostRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    NudgesPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'targetPersonId';
    yield serializers.serialize(
      object.targetPersonId,
      specifiedType: const FullType(String),
    );
    yield r'at';
    yield serializers.serialize(
      object.at,
      specifiedType: const FullType(DateTime),
    );
    yield r'text';
    yield serializers.serialize(
      object.text,
      specifiedType: const FullType(String),
    );
    if (object.relatedEventId != null) {
      yield r'relatedEventId';
      yield serializers.serialize(
        object.relatedEventId,
        specifiedType: const FullType(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(NudgeStatus),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    NudgesPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required NudgesPostRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'targetPersonId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.targetPersonId = valueDes;
          break;
        case r'at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.at = valueDes;
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.text = valueDes;
          break;
        case r'relatedEventId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.relatedEventId = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(NudgeStatus),
          ) as NudgeStatus;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  NudgesPostRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = NudgesPostRequestBuilder();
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


