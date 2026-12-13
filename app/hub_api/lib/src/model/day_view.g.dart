// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DayView extends DayView {
  @override
  final String date;
  @override
  final int version;
  @override
  final DateTime generatedAt;
  @override
  final String dayName;
  @override
  final String dateLabel;
  @override
  final PartOfDay partOfDay;
  @override
  final EventSummary? now;
  @override
  final EventSummary? next;
  @override
  final BuiltList<DaySection> sections;
  @override
  final BuiltMap<String, EventDetail> details;

  factory _$DayView([void Function(DayViewBuilder)? updates]) =>
      (DayViewBuilder()..update(updates))._build();

  _$DayView._(
      {required this.date,
      required this.version,
      required this.generatedAt,
      required this.dayName,
      required this.dateLabel,
      required this.partOfDay,
      this.now,
      this.next,
      required this.sections,
      required this.details})
      : super._();
  @override
  DayView rebuild(void Function(DayViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DayViewBuilder toBuilder() => DayViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DayView &&
        date == other.date &&
        version == other.version &&
        generatedAt == other.generatedAt &&
        dayName == other.dayName &&
        dateLabel == other.dateLabel &&
        partOfDay == other.partOfDay &&
        now == other.now &&
        next == other.next &&
        sections == other.sections &&
        details == other.details;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, generatedAt.hashCode);
    _$hash = $jc(_$hash, dayName.hashCode);
    _$hash = $jc(_$hash, dateLabel.hashCode);
    _$hash = $jc(_$hash, partOfDay.hashCode);
    _$hash = $jc(_$hash, now.hashCode);
    _$hash = $jc(_$hash, next.hashCode);
    _$hash = $jc(_$hash, sections.hashCode);
    _$hash = $jc(_$hash, details.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DayView')
          ..add('date', date)
          ..add('version', version)
          ..add('generatedAt', generatedAt)
          ..add('dayName', dayName)
          ..add('dateLabel', dateLabel)
          ..add('partOfDay', partOfDay)
          ..add('now', now)
          ..add('next', next)
          ..add('sections', sections)
          ..add('details', details))
        .toString();
  }
}

class DayViewBuilder implements Builder<DayView, DayViewBuilder> {
  _$DayView? _$v;

  String? _date;
  String? get date => _$this._date;
  set date(String? date) => _$this._date = date;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  DateTime? _generatedAt;
  DateTime? get generatedAt => _$this._generatedAt;
  set generatedAt(DateTime? generatedAt) => _$this._generatedAt = generatedAt;

  String? _dayName;
  String? get dayName => _$this._dayName;
  set dayName(String? dayName) => _$this._dayName = dayName;

  String? _dateLabel;
  String? get dateLabel => _$this._dateLabel;
  set dateLabel(String? dateLabel) => _$this._dateLabel = dateLabel;

  PartOfDay? _partOfDay;
  PartOfDay? get partOfDay => _$this._partOfDay;
  set partOfDay(PartOfDay? partOfDay) => _$this._partOfDay = partOfDay;

  EventSummaryBuilder? _now;
  EventSummaryBuilder get now => _$this._now ??= EventSummaryBuilder();
  set now(EventSummaryBuilder? now) => _$this._now = now;

  EventSummaryBuilder? _next;
  EventSummaryBuilder get next => _$this._next ??= EventSummaryBuilder();
  set next(EventSummaryBuilder? next) => _$this._next = next;

  ListBuilder<DaySection>? _sections;
  ListBuilder<DaySection> get sections =>
      _$this._sections ??= ListBuilder<DaySection>();
  set sections(ListBuilder<DaySection>? sections) =>
      _$this._sections = sections;

  MapBuilder<String, EventDetail>? _details;
  MapBuilder<String, EventDetail> get details =>
      _$this._details ??= MapBuilder<String, EventDetail>();
  set details(MapBuilder<String, EventDetail>? details) =>
      _$this._details = details;

  DayViewBuilder() {
    DayView._defaults(this);
  }

  DayViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _date = $v.date;
      _version = $v.version;
      _generatedAt = $v.generatedAt;
      _dayName = $v.dayName;
      _dateLabel = $v.dateLabel;
      _partOfDay = $v.partOfDay;
      _now = $v.now?.toBuilder();
      _next = $v.next?.toBuilder();
      _sections = $v.sections.toBuilder();
      _details = $v.details.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DayView other) {
    _$v = other as _$DayView;
  }

  @override
  void update(void Function(DayViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DayView build() => _build();

  _$DayView _build() {
    _$DayView _$result;
    try {
      _$result = _$v ??
          _$DayView._(
            date:
                BuiltValueNullFieldError.checkNotNull(date, r'DayView', 'date'),
            version: BuiltValueNullFieldError.checkNotNull(
                version, r'DayView', 'version'),
            generatedAt: BuiltValueNullFieldError.checkNotNull(
                generatedAt, r'DayView', 'generatedAt'),
            dayName: BuiltValueNullFieldError.checkNotNull(
                dayName, r'DayView', 'dayName'),
            dateLabel: BuiltValueNullFieldError.checkNotNull(
                dateLabel, r'DayView', 'dateLabel'),
            partOfDay: BuiltValueNullFieldError.checkNotNull(
                partOfDay, r'DayView', 'partOfDay'),
            now: _now?.build(),
            next: _next?.build(),
            sections: sections.build(),
            details: details.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'now';
        _now?.build();
        _$failedField = 'next';
        _next?.build();
        _$failedField = 'sections';
        sections.build();
        _$failedField = 'details';
        details.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'DayView', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
