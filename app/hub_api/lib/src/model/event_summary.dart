//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hub_api/src/model/event_state.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'event_summary.g.dart';

/// EventSummary
///
/// Properties:
/// * [id] 
/// * [sentence] 
/// * [state] 
@BuiltValue()
abstract class EventSummary implements Built<EventSummary, EventSummaryBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'sentence')
  String get sentence;

  @BuiltValueField(wireName: r'state')
  EventState get state;
  // enum stateEnum {  done,  now,  upcoming,  moved,  };

  EventSummary._();

  factory EventSummary([void updates(EventSummaryBuilder b)]) = _$EventSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(EventSummaryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<EventSummary> get serializer => _$EventSummarySerializer();
}

class _$EventSummarySerializer implements PrimitiveSerializer<EventSummary> {
  @override
  final Iterable<Type> types = const [EventSummary, _$EventSummary];

  @override
  final String wireName = r'EventSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    EventSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'sentence';
    yield serializers.serialize(
      object.sentence,
      specifiedType: const FullType(String),
    );
    yield r'state';
    yield serializers.serialize(
      object.state,
      specifiedType: const FullType(EventState),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    EventSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EventSummaryBuilder result,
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
        case r'sentence':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sentence = valueDes;
          break;
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(EventState),
          ) as EventState;
          result.state = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  EventSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = EventSummaryBuilder();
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


