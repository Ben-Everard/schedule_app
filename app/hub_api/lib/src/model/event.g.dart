// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Event extends Event {
  @override
  final String id;
  @override
  final EventSource source_;
  @override
  final String? externalId;
  @override
  final EventStatus status;
  @override
  final CancelDisplay? cancelDisplay;
  @override
  final Audience audience;
  @override
  final String title;
  @override
  final DateTime start;
  @override
  final DateTime? end;
  @override
  final DateTime? getReadyAt;
  @override
  final DateTime? leaveAt;
  @override
  final DateTime? expectedReturnAt;
  @override
  final String? driverId;
  @override
  final BuiltList<String>? attendeeIds;
  @override
  final String? placeId;
  @override
  final String? reason;
  @override
  final BuiltList<String>? bring;
  @override
  final String? reassurance;
  @override
  final AssetRef? photo;
  @override
  final ShowToMom? showToMom;
  @override
  final String? confirmedBy;
  @override
  final DateTime? confirmedAt;
  @override
  final DateTime updatedAt;

  factory _$Event([void Function(EventBuilder)? updates]) =>
      (EventBuilder()..update(updates))._build();

  _$Event._(
      {required this.id,
      required this.source_,
      this.externalId,
      required this.status,
      this.cancelDisplay,
      required this.audience,
      required this.title,
      required this.start,
      this.end,
      this.getReadyAt,
      this.leaveAt,
      this.expectedReturnAt,
      this.driverId,
      this.attendeeIds,
      this.placeId,
      this.reason,
      this.bring,
      this.reassurance,
      this.photo,
      this.showToMom,
      this.confirmedBy,
      this.confirmedAt,
      required this.updatedAt})
      : super._();
  @override
  Event rebuild(void Function(EventBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EventBuilder toBuilder() => EventBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Event &&
        id == other.id &&
        source_ == other.source_ &&
        externalId == other.externalId &&
        status == other.status &&
        cancelDisplay == other.cancelDisplay &&
        audience == other.audience &&
        title == other.title &&
        start == other.start &&
        end == other.end &&
        getReadyAt == other.getReadyAt &&
        leaveAt == other.leaveAt &&
        expectedReturnAt == other.expectedReturnAt &&
        driverId == other.driverId &&
        attendeeIds == other.attendeeIds &&
        placeId == other.placeId &&
        reason == other.reason &&
        bring == other.bring &&
        reassurance == other.reassurance &&
        photo == other.photo &&
        showToMom == other.showToMom &&
        confirmedBy == other.confirmedBy &&
        confirmedAt == other.confirmedAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jc(_$hash, externalId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, cancelDisplay.hashCode);
    _$hash = $jc(_$hash, audience.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, start.hashCode);
    _$hash = $jc(_$hash, end.hashCode);
    _$hash = $jc(_$hash, getReadyAt.hashCode);
    _$hash = $jc(_$hash, leaveAt.hashCode);
    _$hash = $jc(_$hash, expectedReturnAt.hashCode);
    _$hash = $jc(_$hash, driverId.hashCode);
    _$hash = $jc(_$hash, attendeeIds.hashCode);
    _$hash = $jc(_$hash, placeId.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, bring.hashCode);
    _$hash = $jc(_$hash, reassurance.hashCode);
    _$hash = $jc(_$hash, photo.hashCode);
    _$hash = $jc(_$hash, showToMom.hashCode);
    _$hash = $jc(_$hash, confirmedBy.hashCode);
    _$hash = $jc(_$hash, confirmedAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Event')
          ..add('id', id)
          ..add('source_', source_)
          ..add('externalId', externalId)
          ..add('status', status)
          ..add('cancelDisplay', cancelDisplay)
          ..add('audience', audience)
          ..add('title', title)
          ..add('start', start)
          ..add('end', end)
          ..add('getReadyAt', getReadyAt)
          ..add('leaveAt', leaveAt)
          ..add('expectedReturnAt', expectedReturnAt)
          ..add('driverId', driverId)
          ..add('attendeeIds', attendeeIds)
          ..add('placeId', placeId)
          ..add('reason', reason)
          ..add('bring', bring)
          ..add('reassurance', reassurance)
          ..add('photo', photo)
          ..add('showToMom', showToMom)
          ..add('confirmedBy', confirmedBy)
          ..add('confirmedAt', confirmedAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class EventBuilder implements Builder<Event, EventBuilder> {
  _$Event? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  EventSource? _source_;
  EventSource? get source_ => _$this._source_;
  set source_(EventSource? source_) => _$this._source_ = source_;

  String? _externalId;
  String? get externalId => _$this._externalId;
  set externalId(String? externalId) => _$this._externalId = externalId;

  EventStatus? _status;
  EventStatus? get status => _$this._status;
  set status(EventStatus? status) => _$this._status = status;

  CancelDisplay? _cancelDisplay;
  CancelDisplay? get cancelDisplay => _$this._cancelDisplay;
  set cancelDisplay(CancelDisplay? cancelDisplay) =>
      _$this._cancelDisplay = cancelDisplay;

  Audience? _audience;
  Audience? get audience => _$this._audience;
  set audience(Audience? audience) => _$this._audience = audience;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  DateTime? _start;
  DateTime? get start => _$this._start;
  set start(DateTime? start) => _$this._start = start;

  DateTime? _end;
  DateTime? get end => _$this._end;
  set end(DateTime? end) => _$this._end = end;

  DateTime? _getReadyAt;
  DateTime? get getReadyAt => _$this._getReadyAt;
  set getReadyAt(DateTime? getReadyAt) => _$this._getReadyAt = getReadyAt;

  DateTime? _leaveAt;
  DateTime? get leaveAt => _$this._leaveAt;
  set leaveAt(DateTime? leaveAt) => _$this._leaveAt = leaveAt;

  DateTime? _expectedReturnAt;
  DateTime? get expectedReturnAt => _$this._expectedReturnAt;
  set expectedReturnAt(DateTime? expectedReturnAt) =>
      _$this._expectedReturnAt = expectedReturnAt;

  String? _driverId;
  String? get driverId => _$this._driverId;
  set driverId(String? driverId) => _$this._driverId = driverId;

  ListBuilder<String>? _attendeeIds;
  ListBuilder<String> get attendeeIds =>
      _$this._attendeeIds ??= ListBuilder<String>();
  set attendeeIds(ListBuilder<String>? attendeeIds) =>
      _$this._attendeeIds = attendeeIds;

  String? _placeId;
  String? get placeId => _$this._placeId;
  set placeId(String? placeId) => _$this._placeId = placeId;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  ListBuilder<String>? _bring;
  ListBuilder<String> get bring => _$this._bring ??= ListBuilder<String>();
  set bring(ListBuilder<String>? bring) => _$this._bring = bring;

  String? _reassurance;
  String? get reassurance => _$this._reassurance;
  set reassurance(String? reassurance) => _$this._reassurance = reassurance;

  AssetRefBuilder? _photo;
  AssetRefBuilder get photo => _$this._photo ??= AssetRefBuilder();
  set photo(AssetRefBuilder? photo) => _$this._photo = photo;

  ShowToMomBuilder? _showToMom;
  ShowToMomBuilder get showToMom => _$this._showToMom ??= ShowToMomBuilder();
  set showToMom(ShowToMomBuilder? showToMom) => _$this._showToMom = showToMom;

  String? _confirmedBy;
  String? get confirmedBy => _$this._confirmedBy;
  set confirmedBy(String? confirmedBy) => _$this._confirmedBy = confirmedBy;

  DateTime? _confirmedAt;
  DateTime? get confirmedAt => _$this._confirmedAt;
  set confirmedAt(DateTime? confirmedAt) => _$this._confirmedAt = confirmedAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  EventBuilder() {
    Event._defaults(this);
  }

  EventBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _source_ = $v.source_;
      _externalId = $v.externalId;
      _status = $v.status;
      _cancelDisplay = $v.cancelDisplay;
      _audience = $v.audience;
      _title = $v.title;
      _start = $v.start;
      _end = $v.end;
      _getReadyAt = $v.getReadyAt;
      _leaveAt = $v.leaveAt;
      _expectedReturnAt = $v.expectedReturnAt;
      _driverId = $v.driverId;
      _attendeeIds = $v.attendeeIds?.toBuilder();
      _placeId = $v.placeId;
      _reason = $v.reason;
      _bring = $v.bring?.toBuilder();
      _reassurance = $v.reassurance;
      _photo = $v.photo?.toBuilder();
      _showToMom = $v.showToMom?.toBuilder();
      _confirmedBy = $v.confirmedBy;
      _confirmedAt = $v.confirmedAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Event other) {
    _$v = other as _$Event;
  }

  @override
  void update(void Function(EventBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Event build() => _build();

  _$Event _build() {
    _$Event _$result;
    try {
      _$result = _$v ??
          _$Event._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Event', 'id'),
            source_: BuiltValueNullFieldError.checkNotNull(
                source_, r'Event', 'source_'),
            externalId: externalId,
            status: BuiltValueNullFieldError.checkNotNull(
                status, r'Event', 'status'),
            cancelDisplay: cancelDisplay,
            audience: BuiltValueNullFieldError.checkNotNull(
                audience, r'Event', 'audience'),
            title:
                BuiltValueNullFieldError.checkNotNull(title, r'Event', 'title'),
            start:
                BuiltValueNullFieldError.checkNotNull(start, r'Event', 'start'),
            end: end,
            getReadyAt: getReadyAt,
            leaveAt: leaveAt,
            expectedReturnAt: expectedReturnAt,
            driverId: driverId,
            attendeeIds: _attendeeIds?.build(),
            placeId: placeId,
            reason: reason,
            bring: _bring?.build(),
            reassurance: reassurance,
            photo: _photo?.build(),
            showToMom: _showToMom?.build(),
            confirmedBy: confirmedBy,
            confirmedAt: confirmedAt,
            updatedAt: BuiltValueNullFieldError.checkNotNull(
                updatedAt, r'Event', 'updatedAt'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attendeeIds';
        _attendeeIds?.build();

        _$failedField = 'bring';
        _bring?.build();

        _$failedField = 'photo';
        _photo?.build();
        _$failedField = 'showToMom';
        _showToMom?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Event', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
