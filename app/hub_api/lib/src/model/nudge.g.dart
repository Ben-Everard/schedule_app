// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nudge.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Nudge extends Nudge {
  @override
  final String id;
  @override
  final String targetPersonId;
  @override
  final DateTime at;
  @override
  final String text;
  @override
  final String? relatedEventId;
  @override
  final NudgeStatus status;

  factory _$Nudge([void Function(NudgeBuilder)? updates]) =>
      (NudgeBuilder()..update(updates))._build();

  _$Nudge._(
      {required this.id,
      required this.targetPersonId,
      required this.at,
      required this.text,
      this.relatedEventId,
      required this.status})
      : super._();
  @override
  Nudge rebuild(void Function(NudgeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  NudgeBuilder toBuilder() => NudgeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Nudge &&
        id == other.id &&
        targetPersonId == other.targetPersonId &&
        at == other.at &&
        text == other.text &&
        relatedEventId == other.relatedEventId &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, targetPersonId.hashCode);
    _$hash = $jc(_$hash, at.hashCode);
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jc(_$hash, relatedEventId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Nudge')
          ..add('id', id)
          ..add('targetPersonId', targetPersonId)
          ..add('at', at)
          ..add('text', text)
          ..add('relatedEventId', relatedEventId)
          ..add('status', status))
        .toString();
  }
}

class NudgeBuilder implements Builder<Nudge, NudgeBuilder> {
  _$Nudge? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _targetPersonId;
  String? get targetPersonId => _$this._targetPersonId;
  set targetPersonId(String? targetPersonId) =>
      _$this._targetPersonId = targetPersonId;

  DateTime? _at;
  DateTime? get at => _$this._at;
  set at(DateTime? at) => _$this._at = at;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  String? _relatedEventId;
  String? get relatedEventId => _$this._relatedEventId;
  set relatedEventId(String? relatedEventId) =>
      _$this._relatedEventId = relatedEventId;

  NudgeStatus? _status;
  NudgeStatus? get status => _$this._status;
  set status(NudgeStatus? status) => _$this._status = status;

  NudgeBuilder() {
    Nudge._defaults(this);
  }

  NudgeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _targetPersonId = $v.targetPersonId;
      _at = $v.at;
      _text = $v.text;
      _relatedEventId = $v.relatedEventId;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Nudge other) {
    _$v = other as _$Nudge;
  }

  @override
  void update(void Function(NudgeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Nudge build() => _build();

  _$Nudge _build() {
    final _$result = _$v ??
        _$Nudge._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'Nudge', 'id'),
          targetPersonId: BuiltValueNullFieldError.checkNotNull(
              targetPersonId, r'Nudge', 'targetPersonId'),
          at: BuiltValueNullFieldError.checkNotNull(at, r'Nudge', 'at'),
          text: BuiltValueNullFieldError.checkNotNull(text, r'Nudge', 'text'),
          relatedEventId: relatedEventId,
          status:
              BuiltValueNullFieldError.checkNotNull(status, r'Nudge', 'status'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
