// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'move_input.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoveInput extends MoveInput {
  @override
  final DateTime start;
  @override
  final DateTime? end;

  factory _$MoveInput([void Function(MoveInputBuilder)? updates]) =>
      (MoveInputBuilder()..update(updates))._build();

  _$MoveInput._({required this.start, this.end}) : super._();
  @override
  MoveInput rebuild(void Function(MoveInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MoveInputBuilder toBuilder() => MoveInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoveInput && start == other.start && end == other.end;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, start.hashCode);
    _$hash = $jc(_$hash, end.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MoveInput')
          ..add('start', start)
          ..add('end', end))
        .toString();
  }
}

class MoveInputBuilder implements Builder<MoveInput, MoveInputBuilder> {
  _$MoveInput? _$v;

  DateTime? _start;
  DateTime? get start => _$this._start;
  set start(DateTime? start) => _$this._start = start;

  DateTime? _end;
  DateTime? get end => _$this._end;
  set end(DateTime? end) => _$this._end = end;

  MoveInputBuilder() {
    MoveInput._defaults(this);
  }

  MoveInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _start = $v.start;
      _end = $v.end;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoveInput other) {
    _$v = other as _$MoveInput;
  }

  @override
  void update(void Function(MoveInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoveInput build() => _build();

  _$MoveInput _build() {
    final _$result = _$v ??
        _$MoveInput._(
          start: BuiltValueNullFieldError.checkNotNull(
              start, r'MoveInput', 'start'),
          end: end,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
