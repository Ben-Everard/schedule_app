// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_input.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CancelInput extends CancelInput {
  @override
  final CancelDisplay cancelDisplay;

  factory _$CancelInput([void Function(CancelInputBuilder)? updates]) =>
      (CancelInputBuilder()..update(updates))._build();

  _$CancelInput._({required this.cancelDisplay}) : super._();
  @override
  CancelInput rebuild(void Function(CancelInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CancelInputBuilder toBuilder() => CancelInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CancelInput && cancelDisplay == other.cancelDisplay;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cancelDisplay.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CancelInput')
          ..add('cancelDisplay', cancelDisplay))
        .toString();
  }
}

class CancelInputBuilder implements Builder<CancelInput, CancelInputBuilder> {
  _$CancelInput? _$v;

  CancelDisplay? _cancelDisplay;
  CancelDisplay? get cancelDisplay => _$this._cancelDisplay;
  set cancelDisplay(CancelDisplay? cancelDisplay) =>
      _$this._cancelDisplay = cancelDisplay;

  CancelInputBuilder() {
    CancelInput._defaults(this);
  }

  CancelInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cancelDisplay = $v.cancelDisplay;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CancelInput other) {
    _$v = other as _$CancelInput;
  }

  @override
  void update(void Function(CancelInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CancelInput build() => _build();

  _$CancelInput _build() {
    final _$result = _$v ??
        _$CancelInput._(
          cancelDisplay: BuiltValueNullFieldError.checkNotNull(
              cancelDisplay, r'CancelInput', 'cancelDisplay'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
