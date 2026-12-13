// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'show_to_mom.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ShowToMom extends ShowToMom {
  @override
  final bool? title;
  @override
  final bool? start;
  @override
  final bool? end;
  @override
  final bool? getReadyAt;
  @override
  final bool? leaveAt;
  @override
  final bool? expectedReturnAt;
  @override
  final bool? driverId;
  @override
  final bool? attendeeIds;
  @override
  final bool? placeId;
  @override
  final bool? reason;
  @override
  final bool? bring;
  @override
  final bool? reassurance;
  @override
  final bool? photo;

  factory _$ShowToMom([void Function(ShowToMomBuilder)? updates]) =>
      (ShowToMomBuilder()..update(updates))._build();

  _$ShowToMom._(
      {this.title,
      this.start,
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
      this.photo})
      : super._();
  @override
  ShowToMom rebuild(void Function(ShowToMomBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ShowToMomBuilder toBuilder() => ShowToMomBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ShowToMom &&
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
        photo == other.photo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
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
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ShowToMom')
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
          ..add('photo', photo))
        .toString();
  }
}

class ShowToMomBuilder implements Builder<ShowToMom, ShowToMomBuilder> {
  _$ShowToMom? _$v;

  bool? _title;
  bool? get title => _$this._title;
  set title(bool? title) => _$this._title = title;

  bool? _start;
  bool? get start => _$this._start;
  set start(bool? start) => _$this._start = start;

  bool? _end;
  bool? get end => _$this._end;
  set end(bool? end) => _$this._end = end;

  bool? _getReadyAt;
  bool? get getReadyAt => _$this._getReadyAt;
  set getReadyAt(bool? getReadyAt) => _$this._getReadyAt = getReadyAt;

  bool? _leaveAt;
  bool? get leaveAt => _$this._leaveAt;
  set leaveAt(bool? leaveAt) => _$this._leaveAt = leaveAt;

  bool? _expectedReturnAt;
  bool? get expectedReturnAt => _$this._expectedReturnAt;
  set expectedReturnAt(bool? expectedReturnAt) =>
      _$this._expectedReturnAt = expectedReturnAt;

  bool? _driverId;
  bool? get driverId => _$this._driverId;
  set driverId(bool? driverId) => _$this._driverId = driverId;

  bool? _attendeeIds;
  bool? get attendeeIds => _$this._attendeeIds;
  set attendeeIds(bool? attendeeIds) => _$this._attendeeIds = attendeeIds;

  bool? _placeId;
  bool? get placeId => _$this._placeId;
  set placeId(bool? placeId) => _$this._placeId = placeId;

  bool? _reason;
  bool? get reason => _$this._reason;
  set reason(bool? reason) => _$this._reason = reason;

  bool? _bring;
  bool? get bring => _$this._bring;
  set bring(bool? bring) => _$this._bring = bring;

  bool? _reassurance;
  bool? get reassurance => _$this._reassurance;
  set reassurance(bool? reassurance) => _$this._reassurance = reassurance;

  bool? _photo;
  bool? get photo => _$this._photo;
  set photo(bool? photo) => _$this._photo = photo;

  ShowToMomBuilder() {
    ShowToMom._defaults(this);
  }

  ShowToMomBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _start = $v.start;
      _end = $v.end;
      _getReadyAt = $v.getReadyAt;
      _leaveAt = $v.leaveAt;
      _expectedReturnAt = $v.expectedReturnAt;
      _driverId = $v.driverId;
      _attendeeIds = $v.attendeeIds;
      _placeId = $v.placeId;
      _reason = $v.reason;
      _bring = $v.bring;
      _reassurance = $v.reassurance;
      _photo = $v.photo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ShowToMom other) {
    _$v = other as _$ShowToMom;
  }

  @override
  void update(void Function(ShowToMomBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ShowToMom build() => _build();

  _$ShowToMom _build() {
    final _$result = _$v ??
        _$ShowToMom._(
          title: title,
          start: start,
          end: end,
          getReadyAt: getReadyAt,
          leaveAt: leaveAt,
          expectedReturnAt: expectedReturnAt,
          driverId: driverId,
          attendeeIds: attendeeIds,
          placeId: placeId,
          reason: reason,
          bring: bring,
          reassurance: reassurance,
          photo: photo,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
