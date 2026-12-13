// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_summary.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$EventSummary extends EventSummary {
  @override
  final String id;
  @override
  final String sentence;
  @override
  final EventState state;

  factory _$EventSummary([void Function(EventSummaryBuilder)? updates]) =>
      (EventSummaryBuilder()..update(updates))._build();

  _$EventSummary._(
      {required this.id, required this.sentence, required this.state})
      : super._();
  @override
  EventSummary rebuild(void Function(EventSummaryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EventSummaryBuilder toBuilder() => EventSummaryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EventSummary &&
        id == other.id &&
        sentence == other.sentence &&
        state == other.state;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, sentence.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EventSummary')
          ..add('id', id)
          ..add('sentence', sentence)
          ..add('state', state))
        .toString();
  }
}

class EventSummaryBuilder
    implements Builder<EventSummary, EventSummaryBuilder> {
  _$EventSummary? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _sentence;
  String? get sentence => _$this._sentence;
  set sentence(String? sentence) => _$this._sentence = sentence;

  EventState? _state;
  EventState? get state => _$this._state;
  set state(EventState? state) => _$this._state = state;

  EventSummaryBuilder() {
    EventSummary._defaults(this);
  }

  EventSummaryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _sentence = $v.sentence;
      _state = $v.state;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EventSummary other) {
    _$v = other as _$EventSummary;
  }

  @override
  void update(void Function(EventSummaryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EventSummary build() => _build();

  _$EventSummary _build() {
    final _$result = _$v ??
        _$EventSummary._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'EventSummary', 'id'),
          sentence: BuiltValueNullFieldError.checkNotNull(
              sentence, r'EventSummary', 'sentence'),
          state: BuiltValueNullFieldError.checkNotNull(
              state, r'EventSummary', 'state'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
