//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:hub_api/src/model/event_summary.dart';
import 'package:hub_api/src/model/part_of_day.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'day_section.g.dart';

/// DaySection
///
/// Properties:
/// * [partOfDay] 
/// * [items] 
@BuiltValue()
abstract class DaySection implements Built<DaySection, DaySectionBuilder> {
  @BuiltValueField(wireName: r'partOfDay')
  PartOfDay get partOfDay;
  // enum partOfDayEnum {  morning,  afternoon,  evening,  night,  };

  @BuiltValueField(wireName: r'items')
  BuiltList<EventSummary> get items;

  DaySection._();

  factory DaySection([void updates(DaySectionBuilder b)]) = _$DaySection;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DaySectionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DaySection> get serializer => _$DaySectionSerializer();
}

class _$DaySectionSerializer implements PrimitiveSerializer<DaySection> {
  @override
  final Iterable<Type> types = const [DaySection, _$DaySection];

  @override
  final String wireName = r'DaySection';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DaySection object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'partOfDay';
    yield serializers.serialize(
      object.partOfDay,
      specifiedType: const FullType(PartOfDay),
    );
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(EventSummary)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DaySection object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DaySectionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'partOfDay':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PartOfDay),
          ) as PartOfDay;
          result.partOfDay = valueDes;
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(EventSummary)]),
          ) as BuiltList<EventSummary>;
          result.items.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DaySection deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DaySectionBuilder();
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


