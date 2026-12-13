//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'event_status.g.dart';

class EventStatus extends EnumClass {

  @BuiltValueEnumConst(wireName: r'pending_confirmation')
  static const EventStatus pendingConfirmation = _$pendingConfirmation;
  @BuiltValueEnumConst(wireName: r'confirmed')
  static const EventStatus confirmed = _$confirmed;
  @BuiltValueEnumConst(wireName: r'cancelled')
  static const EventStatus cancelled = _$cancelled;
  @BuiltValueEnumConst(wireName: r'moved')
  static const EventStatus moved = _$moved;

  static Serializer<EventStatus> get serializer => _$eventStatusSerializer;

  const EventStatus._(String name): super(name);

  static BuiltSet<EventStatus> get values => _$values;
  static EventStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class EventStatusMixin = Object with _$EventStatusMixin;

