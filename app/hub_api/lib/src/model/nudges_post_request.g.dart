// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nudges_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$NudgesPostRequest extends NudgesPostRequest {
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

  factory _$NudgesPostRequest(
          [void Function(NudgesPostRequestBuilder)? updates]) =>
      (NudgesPostRequestBuilder()..update(updates))._build();

  _$NudgesPostRequest._(
      {required this.targetPersonId,
      required this.at,
      required this.text,
      this.relatedEventId,
      required this.status})
      : super._();
  @override
  NudgesPostRequest rebuild(void Function(NudgesPostRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  NudgesPostRequestBuilder toBuilder() =>
      NudgesPostRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NudgesPostRequest &&
        targetPersonId == other.targetPersonId &&
        at == other.at &&
        text == other.text &&
        relatedEventId == other.relatedEventId &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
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
    return (newBuiltValueToStringHelper(r'NudgesPostRequest')
          ..add('targetPersonId', targetPersonId)
          ..add('at', at)
          ..add('text', text)
          ..add('relatedEventId', relatedEventId)
          ..add('status', status))
        .toString();
  }
}

class NudgesPostRequestBuilder
    implements Builder<NudgesPostRequest, NudgesPostRequestBuilder> {
  _$NudgesPostRequest? _$v;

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

  NudgesPostRequestBuilder() {
    NudgesPostRequest._defaults(this);
  }

  NudgesPostRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
  void replace(NudgesPostRequest other) {
    _$v = other as _$NudgesPostRequest;
  }

  @override
  void update(void Function(NudgesPostRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  NudgesPostRequest build() => _build();

  _$NudgesPostRequest _build() {
    final _$result = _$v ??
        _$NudgesPostRequest._(
          targetPersonId: BuiltValueNullFieldError.checkNotNull(
              targetPersonId, r'NudgesPostRequest', 'targetPersonId'),
          at: BuiltValueNullFieldError.checkNotNull(
              at, r'NudgesPostRequest', 'at'),
          text: BuiltValueNullFieldError.checkNotNull(
              text, r'NudgesPostRequest', 'text'),
          relatedEventId: relatedEventId,
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'NudgesPostRequest', 'status'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
