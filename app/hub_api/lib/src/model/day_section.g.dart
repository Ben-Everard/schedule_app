// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_section.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DaySection extends DaySection {
  @override
  final PartOfDay partOfDay;
  @override
  final BuiltList<EventSummary> items;

  factory _$DaySection([void Function(DaySectionBuilder)? updates]) =>
      (DaySectionBuilder()..update(updates))._build();

  _$DaySection._({required this.partOfDay, required this.items}) : super._();
  @override
  DaySection rebuild(void Function(DaySectionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DaySectionBuilder toBuilder() => DaySectionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DaySection &&
        partOfDay == other.partOfDay &&
        items == other.items;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, partOfDay.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DaySection')
          ..add('partOfDay', partOfDay)
          ..add('items', items))
        .toString();
  }
}

class DaySectionBuilder implements Builder<DaySection, DaySectionBuilder> {
  _$DaySection? _$v;

  PartOfDay? _partOfDay;
  PartOfDay? get partOfDay => _$this._partOfDay;
  set partOfDay(PartOfDay? partOfDay) => _$this._partOfDay = partOfDay;

  ListBuilder<EventSummary>? _items;
  ListBuilder<EventSummary> get items =>
      _$this._items ??= ListBuilder<EventSummary>();
  set items(ListBuilder<EventSummary>? items) => _$this._items = items;

  DaySectionBuilder() {
    DaySection._defaults(this);
  }

  DaySectionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _partOfDay = $v.partOfDay;
      _items = $v.items.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DaySection other) {
    _$v = other as _$DaySection;
  }

  @override
  void update(void Function(DaySectionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DaySection build() => _build();

  _$DaySection _build() {
    _$DaySection _$result;
    try {
      _$result = _$v ??
          _$DaySection._(
            partOfDay: BuiltValueNullFieldError.checkNotNull(
                partOfDay, r'DaySection', 'partOfDay'),
            items: items.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'DaySection', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
