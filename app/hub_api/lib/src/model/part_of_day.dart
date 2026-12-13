//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'part_of_day.g.dart';

class PartOfDay extends EnumClass {

  @BuiltValueEnumConst(wireName: r'morning')
  static const PartOfDay morning = _$morning;
  @BuiltValueEnumConst(wireName: r'afternoon')
  static const PartOfDay afternoon = _$afternoon;
  @BuiltValueEnumConst(wireName: r'evening')
  static const PartOfDay evening = _$evening;
  @BuiltValueEnumConst(wireName: r'night')
  static const PartOfDay night = _$night;

  static Serializer<PartOfDay> get serializer => _$partOfDaySerializer;

  const PartOfDay._(String name): super(name);

  static BuiltSet<PartOfDay> get values => _$values;
  static PartOfDay valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class PartOfDayMixin = Object with _$PartOfDayMixin;

