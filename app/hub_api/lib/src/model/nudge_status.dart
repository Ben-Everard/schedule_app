//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'nudge_status.g.dart';

class NudgeStatus extends EnumClass {

  @BuiltValueEnumConst(wireName: r'scheduled')
  static const NudgeStatus scheduled = _$scheduled;
  @BuiltValueEnumConst(wireName: r'sent')
  static const NudgeStatus sent = _$sent;
  @BuiltValueEnumConst(wireName: r'done')
  static const NudgeStatus done = _$done;
  @BuiltValueEnumConst(wireName: r'snoozed')
  static const NudgeStatus snoozed = _$snoozed;
  @BuiltValueEnumConst(wireName: r'dismissed')
  static const NudgeStatus dismissed = _$dismissed;

  static Serializer<NudgeStatus> get serializer => _$nudgeStatusSerializer;

  const NudgeStatus._(String name): super(name);

  static BuiltSet<NudgeStatus> get values => _$values;
  static NudgeStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class NudgeStatusMixin = Object with _$NudgeStatusMixin;

