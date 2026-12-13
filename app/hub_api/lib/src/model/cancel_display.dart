//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cancel_display.g.dart';

/// How a cancelled/moved event is shown to Mom, chosen by Dad.
class CancelDisplay extends EnumClass {

  @BuiltValueEnumConst(wireName: r'hide')
  static const CancelDisplay hide_ = _$hide_;
  @BuiltValueEnumConst(wireName: r'show_as_moved')
  static const CancelDisplay showAsMoved = _$showAsMoved;

  static Serializer<CancelDisplay> get serializer => _$cancelDisplaySerializer;

  const CancelDisplay._(String name): super(name);

  static BuiltSet<CancelDisplay> get values => _$values;
  static CancelDisplay valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class CancelDisplayMixin = Object with _$CancelDisplayMixin;

