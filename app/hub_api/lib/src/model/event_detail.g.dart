// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_detail.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$EventDetail extends EventDetail {
  @override
  final String id;
  @override
  final String title;
  @override
  final String? when_;
  @override
  final String? place;
  @override
  final String? placeDescription;
  @override
  final BuiltList<String>? people;
  @override
  final String? driver;
  @override
  final String? getReady;
  @override
  final String? leave;
  @override
  final String? expectedReturn;
  @override
  final BuiltList<String>? bring;
  @override
  final String? reason;
  @override
  final String? reassurance;
  @override
  final AssetRef? photo;

  factory _$EventDetail([void Function(EventDetailBuilder)? updates]) =>
      (EventDetailBuilder()..update(updates))._build();

  _$EventDetail._(
      {required this.id,
      required this.title,
      this.when_,
      this.place,
      this.placeDescription,
      this.people,
      this.driver,
      this.getReady,
      this.leave,
      this.expectedReturn,
      this.bring,
      this.reason,
      this.reassurance,
      this.photo})
      : super._();
  @override
  EventDetail rebuild(void Function(EventDetailBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EventDetailBuilder toBuilder() => EventDetailBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EventDetail &&
        id == other.id &&
        title == other.title &&
        when_ == other.when_ &&
        place == other.place &&
        placeDescription == other.placeDescription &&
        people == other.people &&
        driver == other.driver &&
        getReady == other.getReady &&
        leave == other.leave &&
        expectedReturn == other.expectedReturn &&
        bring == other.bring &&
        reason == other.reason &&
        reassurance == other.reassurance &&
        photo == other.photo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, when_.hashCode);
    _$hash = $jc(_$hash, place.hashCode);
    _$hash = $jc(_$hash, placeDescription.hashCode);
    _$hash = $jc(_$hash, people.hashCode);
    _$hash = $jc(_$hash, driver.hashCode);
    _$hash = $jc(_$hash, getReady.hashCode);
    _$hash = $jc(_$hash, leave.hashCode);
    _$hash = $jc(_$hash, expectedReturn.hashCode);
    _$hash = $jc(_$hash, bring.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, reassurance.hashCode);
    _$hash = $jc(_$hash, photo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EventDetail')
          ..add('id', id)
          ..add('title', title)
          ..add('when_', when_)
          ..add('place', place)
          ..add('placeDescription', placeDescription)
          ..add('people', people)
          ..add('driver', driver)
          ..add('getReady', getReady)
          ..add('leave', leave)
          ..add('expectedReturn', expectedReturn)
          ..add('bring', bring)
          ..add('reason', reason)
          ..add('reassurance', reassurance)
          ..add('photo', photo))
        .toString();
  }
}

class EventDetailBuilder implements Builder<EventDetail, EventDetailBuilder> {
  _$EventDetail? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _when_;
  String? get when_ => _$this._when_;
  set when_(String? when_) => _$this._when_ = when_;

  String? _place;
  String? get place => _$this._place;
  set place(String? place) => _$this._place = place;

  String? _placeDescription;
  String? get placeDescription => _$this._placeDescription;
  set placeDescription(String? placeDescription) =>
      _$this._placeDescription = placeDescription;

  ListBuilder<String>? _people;
  ListBuilder<String> get people => _$this._people ??= ListBuilder<String>();
  set people(ListBuilder<String>? people) => _$this._people = people;

  String? _driver;
  String? get driver => _$this._driver;
  set driver(String? driver) => _$this._driver = driver;

  String? _getReady;
  String? get getReady => _$this._getReady;
  set getReady(String? getReady) => _$this._getReady = getReady;

  String? _leave;
  String? get leave => _$this._leave;
  set leave(String? leave) => _$this._leave = leave;

  String? _expectedReturn;
  String? get expectedReturn => _$this._expectedReturn;
  set expectedReturn(String? expectedReturn) =>
      _$this._expectedReturn = expectedReturn;

  ListBuilder<String>? _bring;
  ListBuilder<String> get bring => _$this._bring ??= ListBuilder<String>();
  set bring(ListBuilder<String>? bring) => _$this._bring = bring;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _reassurance;
  String? get reassurance => _$this._reassurance;
  set reassurance(String? reassurance) => _$this._reassurance = reassurance;

  AssetRefBuilder? _photo;
  AssetRefBuilder get photo => _$this._photo ??= AssetRefBuilder();
  set photo(AssetRefBuilder? photo) => _$this._photo = photo;

  EventDetailBuilder() {
    EventDetail._defaults(this);
  }

  EventDetailBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _title = $v.title;
      _when_ = $v.when_;
      _place = $v.place;
      _placeDescription = $v.placeDescription;
      _people = $v.people?.toBuilder();
      _driver = $v.driver;
      _getReady = $v.getReady;
      _leave = $v.leave;
      _expectedReturn = $v.expectedReturn;
      _bring = $v.bring?.toBuilder();
      _reason = $v.reason;
      _reassurance = $v.reassurance;
      _photo = $v.photo?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EventDetail other) {
    _$v = other as _$EventDetail;
  }

  @override
  void update(void Function(EventDetailBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EventDetail build() => _build();

  _$EventDetail _build() {
    _$EventDetail _$result;
    try {
      _$result = _$v ??
          _$EventDetail._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'EventDetail', 'id'),
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'EventDetail', 'title'),
            when_: when_,
            place: place,
            placeDescription: placeDescription,
            people: _people?.build(),
            driver: driver,
            getReady: getReady,
            leave: leave,
            expectedReturn: expectedReturn,
            bring: _bring?.build(),
            reason: reason,
            reassurance: reassurance,
            photo: _photo?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'people';
        _people?.build();

        _$failedField = 'bring';
        _bring?.build();

        _$failedField = 'photo';
        _photo?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'EventDetail', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
