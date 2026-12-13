//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:hub_api/src/model/cancel_display.dart';
import 'package:built_collection/built_collection.dart';
import 'package:hub_api/src/model/audience.dart';
import 'package:hub_api/src/model/event_source.dart';
import 'package:hub_api/src/model/asset_ref.dart';
import 'package:hub_api/src/model/show_to_mom.dart';
import 'package:hub_api/src/model/event_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'event.g.dart';

/// Event
///
/// Properties:
/// * [id] 
/// * [source_] 
/// * [externalId] 
/// * [status] 
/// * [cancelDisplay] 
/// * [audience] 
/// * [title] 
/// * [start] - An instant in time, stored UTC, ISO-8601 with offset.
/// * [end] - An instant in time, stored UTC, ISO-8601 with offset.
/// * [getReadyAt] - An instant in time, stored UTC, ISO-8601 with offset.
/// * [leaveAt] - An instant in time, stored UTC, ISO-8601 with offset.
/// * [expectedReturnAt] - An instant in time, stored UTC, ISO-8601 with offset.
/// * [driverId] - Reference to a Person by id.
/// * [attendeeIds] 
/// * [placeId] - Reference to a Place by id.
/// * [reason] 
/// * [bring] 
/// * [reassurance] 
/// * [photo] 
/// * [showToMom] 
/// * [confirmedBy] - Reference to a Person by id.
/// * [confirmedAt] - An instant in time, stored UTC, ISO-8601 with offset.
/// * [updatedAt] - An instant in time, stored UTC, ISO-8601 with offset.
@BuiltValue()
abstract class Event implements Built<Event, EventBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'source')
  EventSource get source_;
  // enum source_Enum {  manual,  google_calendar,  };

  @BuiltValueField(wireName: r'externalId')
  String? get externalId;

  @BuiltValueField(wireName: r'status')
  EventStatus get status;
  // enum statusEnum {  pending_confirmation,  confirmed,  cancelled,  moved,  };

  @BuiltValueField(wireName: r'cancelDisplay')
  CancelDisplay? get cancelDisplay;
  // enum cancelDisplayEnum {  hide,  show_as_moved,  };

  @BuiltValueField(wireName: r'audience')
  Audience get audience;
  // enum audienceEnum {  mom,  household,  dad_only,  };

  @BuiltValueField(wireName: r'title')
  String get title;

  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'start')
  DateTime get start;

  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'end')
  DateTime? get end;

  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'getReadyAt')
  DateTime? get getReadyAt;

  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'leaveAt')
  DateTime? get leaveAt;

  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'expectedReturnAt')
  DateTime? get expectedReturnAt;

  /// Reference to a Person by id.
  @BuiltValueField(wireName: r'driverId')
  String? get driverId;

  @BuiltValueField(wireName: r'attendeeIds')
  BuiltList<String>? get attendeeIds;

  /// Reference to a Place by id.
  @BuiltValueField(wireName: r'placeId')
  String? get placeId;

  @BuiltValueField(wireName: r'reason')
  String? get reason;

  @BuiltValueField(wireName: r'bring')
  BuiltList<String>? get bring;

  @BuiltValueField(wireName: r'reassurance')
  String? get reassurance;

  @BuiltValueField(wireName: r'photo')
  AssetRef? get photo;

  @BuiltValueField(wireName: r'showToMom')
  ShowToMom? get showToMom;

  /// Reference to a Person by id.
  @BuiltValueField(wireName: r'confirmedBy')
  String? get confirmedBy;

  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'confirmedAt')
  DateTime? get confirmedAt;

  /// An instant in time, stored UTC, ISO-8601 with offset.
  @BuiltValueField(wireName: r'updatedAt')
  DateTime get updatedAt;

  Event._();

  factory Event([void updates(EventBuilder b)]) = _$Event;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(EventBuilder b) => b
      ..attendeeIds = ListBuilder();

  @BuiltValueSerializer(custom: true)
  static Serializer<Event> get serializer => _$EventSerializer();
}

class _$EventSerializer implements PrimitiveSerializer<Event> {
  @override
  final Iterable<Type> types = const [Event, _$Event];

  @override
  final String wireName = r'Event';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Event object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'source';
    yield serializers.serialize(
      object.source_,
      specifiedType: const FullType(EventSource),
    );
    if (object.externalId != null) {
      yield r'externalId';
      yield serializers.serialize(
        object.externalId,
        specifiedType: const FullType(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(EventStatus),
    );
    if (object.cancelDisplay != null) {
      yield r'cancelDisplay';
      yield serializers.serialize(
        object.cancelDisplay,
        specifiedType: const FullType(CancelDisplay),
      );
    }
    yield r'audience';
    yield serializers.serialize(
      object.audience,
      specifiedType: const FullType(Audience),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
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
    if (object.getReadyAt != null) {
      yield r'getReadyAt';
      yield serializers.serialize(
        object.getReadyAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.leaveAt != null) {
      yield r'leaveAt';
      yield serializers.serialize(
        object.leaveAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.expectedReturnAt != null) {
      yield r'expectedReturnAt';
      yield serializers.serialize(
        object.expectedReturnAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.driverId != null) {
      yield r'driverId';
      yield serializers.serialize(
        object.driverId,
        specifiedType: const FullType(String),
      );
    }
    if (object.attendeeIds != null) {
      yield r'attendeeIds';
      yield serializers.serialize(
        object.attendeeIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.placeId != null) {
      yield r'placeId';
      yield serializers.serialize(
        object.placeId,
        specifiedType: const FullType(String),
      );
    }
    if (object.reason != null) {
      yield r'reason';
      yield serializers.serialize(
        object.reason,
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
    if (object.showToMom != null) {
      yield r'showToMom';
      yield serializers.serialize(
        object.showToMom,
        specifiedType: const FullType(ShowToMom),
      );
    }
    if (object.confirmedBy != null) {
      yield r'confirmedBy';
      yield serializers.serialize(
        object.confirmedBy,
        specifiedType: const FullType(String),
      );
    }
    if (object.confirmedAt != null) {
      yield r'confirmedAt';
      yield serializers.serialize(
        object.confirmedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    yield r'updatedAt';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Event object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EventBuilder result,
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
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(EventSource),
          ) as EventSource;
          result.source_ = valueDes;
          break;
        case r'externalId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.externalId = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(EventStatus),
          ) as EventStatus;
          result.status = valueDes;
          break;
        case r'cancelDisplay':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CancelDisplay),
          ) as CancelDisplay?;
          if (valueDes == null) continue;
          result.cancelDisplay = valueDes;
          break;
        case r'audience':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Audience),
          ) as Audience;
          result.audience = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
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
        case r'getReadyAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.getReadyAt = valueDes;
          break;
        case r'leaveAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.leaveAt = valueDes;
          break;
        case r'expectedReturnAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.expectedReturnAt = valueDes;
          break;
        case r'driverId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.driverId = valueDes;
          break;
        case r'attendeeIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.attendeeIds.replace(valueDes);
          break;
        case r'placeId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.placeId = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reason = valueDes;
          break;
        case r'bring':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.bring.replace(valueDes);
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
        case r'showToMom':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ShowToMom),
          ) as ShowToMom?;
          if (valueDes == null) continue;
          result.showToMom.replace(valueDes);
          break;
        case r'confirmedBy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.confirmedBy = valueDes;
          break;
        case r'confirmedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.confirmedAt = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Event deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = EventBuilder();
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


