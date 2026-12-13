//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'clients_ack_post_request.g.dart';

/// ClientsAckPostRequest
///
/// Properties:
/// * [date] - A calendar date (local to the house timezone), YYYY-MM-DD.
/// * [version] 
@BuiltValue()
abstract class ClientsAckPostRequest implements Built<ClientsAckPostRequest, ClientsAckPostRequestBuilder> {
  /// A calendar date (local to the house timezone), YYYY-MM-DD.
  @BuiltValueField(wireName: r'date')
  String get date;

  @BuiltValueField(wireName: r'version')
  int get version;

  ClientsAckPostRequest._();

  factory ClientsAckPostRequest([void updates(ClientsAckPostRequestBuilder b)]) = _$ClientsAckPostRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ClientsAckPostRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ClientsAckPostRequest> get serializer => _$ClientsAckPostRequestSerializer();
}

class _$ClientsAckPostRequestSerializer implements PrimitiveSerializer<ClientsAckPostRequest> {
  @override
  final Iterable<Type> types = const [ClientsAckPostRequest, _$ClientsAckPostRequest];

  @override
  final String wireName = r'ClientsAckPostRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ClientsAckPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'date';
    yield serializers.serialize(
      object.date,
      specifiedType: const FullType(String),
    );
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ClientsAckPostRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ClientsAckPostRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.date = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.version = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ClientsAckPostRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ClientsAckPostRequestBuilder();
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


