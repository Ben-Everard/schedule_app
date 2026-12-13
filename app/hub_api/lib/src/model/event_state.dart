//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'event_state.g.dart';

class EventState extends EnumClass {

  @BuiltValueEnumConst(wireName: r'done')
  static const EventState done = _$done;
  @BuiltValueEnumConst(wireName: r'now')
  static const EventState now = _$now;
  @BuiltValueEnumConst(wireName: r'upcoming')
  static const EventState upcoming = _$upcoming;
  @BuiltValueEnumConst(wireName: r'moved')
  static const EventState moved = _$moved;

  static Serializer<EventState> get serializer => _$eventStateSerializer;

  const EventState._(String name): super(name);

  static BuiltSet<EventState> get values => _$values;
  static EventState valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class EventStateMixin = Object with _$EventStateMixin;

