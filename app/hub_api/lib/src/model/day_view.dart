//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:hub_api/src/model/event_summary.dart';
import 'package:hub_api/src/model/event_detail.dart';
import 'package:hub_api/src/model/part_of_day.dart';
import 'package:hub_api/src/model/day_section.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'day_view.g.dart';

/// DayView
///
/// Properties:
/// * [date] - A calendar date (local to the house timezone), YYYY-MM-DD.
/// * [version] 
/// * [generatedAt] - An instant in time, stored UTC, ISO-8601 with offset.
/// * [dayName] 
/// * [dateLabel] 
/// * [partOfDay] 
/// * [now] 
/// * [next] 
/// * [sections] 
/// * [details] 
@BuiltValue()
abstract class DayView implements Built<DayView, DayViewBuilder> {
  /// A calendar date (local to the house timezone), YYYY-MM-DD.
  @BuiltValueField(wireName: r'date')
  String get date;

  @BuiltValueField(wireName: r'version')
  int get version;

  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'generatedAt')
  DateTime get generatedAt;

  @BuiltValueField(wireName: r'dayName')
  String get dayName;

  @BuiltValueField(wireName: r'dateLabel')
  String get dateLabel;

  @BuiltValueField(wireName: r'partOfDay')
  PartOfDay get partOfDay;
  // enum partOfDayEnum {  morning,  afternoon,  evening,  night,  };

  @BuiltValueField(wireName: r'now')
  EventSummary? get now;

  @BuiltValueField(wireName: r'next')
  EventSummary? get next;

  @BuiltValueField(wireName: r'sections')
  BuiltList<DaySection> get sections;

  @BuiltValueField(wireName: r'details')
  BuiltMap<String, EventDetail> get details;

  DayView._();

  factory DayView([void updates(DayViewBuilder b)]) = _$DayView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DayViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DayView> get serializer => _$DayViewSerializer();
}

class _$DayViewSerializer implements PrimitiveSerializer<DayView> {
  @override
  final Iterable<Type> types = const [DayView, _$DayView];

  @override
  final String wireName = r'DayView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DayView object, {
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
    yield r'generatedAt';
    yield serializers.serialize(
      object.generatedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'dayName';
    yield serializers.serialize(
      object.dayName,
      specifiedType: const FullType(String),
    );
    yield r'dateLabel';
    yield serializers.serialize(
      object.dateLabel,
      specifiedType: const FullType(String),
    );
    yield r'partOfDay';
    yield serializers.serialize(
      object.partOfDay,
      specifiedType: const FullType(PartOfDay),
    );
    if (object.now != null) {
      yield r'now';
      yield serializers.serialize(
        object.now,
        specifiedType: const FullType(EventSummary),
      );
    }
    if (object.next != null) {
      yield r'next';
      yield serializers.serialize(
        object.next,
        specifiedType: const FullType(EventSummary),
      );
    }
    yield r'sections';
    yield serializers.serialize(
      object.sections,
      specifiedType: const FullType(BuiltList, [FullType(DaySection)]),
    );
    yield r'details';
    yield serializers.serialize(
      object.details,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(EventDetail)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DayView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DayViewBuilder result,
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
        case r'generatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.generatedAt = valueDes;
          break;
        case r'dayName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.dayName = valueDes;
          break;
        case r'dateLabel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.dateLabel = valueDes;
          break;
        case r'partOfDay':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PartOfDay),
          ) as PartOfDay;
          result.partOfDay = valueDes;
          break;
        case r'now':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(EventSummary),
          ) as EventSummary?;
          if (valueDes == null) continue;
          result.now.replace(valueDes);
          break;
        case r'next':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(EventSummary),
          ) as EventSummary?;
          if (valueDes == null) continue;
          result.next.replace(valueDes);
          break;
        case r'sections':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DaySection)]),
          ) as BuiltList<DaySection>;
          result.sections.replace(valueDes);
          break;
        case r'details':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(EventDetail)]),
          ) as BuiltMap<String, EventDetail>;
          result.details.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DayView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DayViewBuilder();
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


