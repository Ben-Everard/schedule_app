// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Place extends Place {
  @override
  final String id;
  @override
  final String name;
  @override
  final String? locationDescription;
  @override
  final AssetRef? photo;
  @override
  final DateTime? photoUpdatedAt;

  factory _$Place([void Function(PlaceBuilder)? updates]) =>
      (PlaceBuilder()..update(updates))._build();

  _$Place._(
      {required this.id,
      required this.name,
      this.locationDescription,
      this.photo,
      this.photoUpdatedAt})
      : super._();
  @override
  Place rebuild(void Function(PlaceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PlaceBuilder toBuilder() => PlaceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Place &&
        id == other.id &&
        name == other.name &&
        locationDescription == other.locationDescription &&
        photo == other.photo &&
        photoUpdatedAt == other.photoUpdatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, locationDescription.hashCode);
    _$hash = $jc(_$hash, photo.hashCode);
    _$hash = $jc(_$hash, photoUpdatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Place')
          ..add('id', id)
          ..add('name', name)
          ..add('locationDescription', locationDescription)
          ..add('photo', photo)
          ..add('photoUpdatedAt', photoUpdatedAt))
        .toString();
  }
}

class PlaceBuilder implements Builder<Place, PlaceBuilder> {
  _$Place? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _locationDescription;
  String? get locationDescription => _$this._locationDescription;
  set locationDescription(String? locationDescription) =>
      _$this._locationDescription = locationDescription;

  AssetRefBuilder? _photo;
  AssetRefBuilder get photo => _$this._photo ??= AssetRefBuilder();
  set photo(AssetRefBuilder? photo) => _$this._photo = photo;

  DateTime? _photoUpdatedAt;
  DateTime? get photoUpdatedAt => _$this._photoUpdatedAt;
  set photoUpdatedAt(DateTime? photoUpdatedAt) =>
      _$this._photoUpdatedAt = photoUpdatedAt;

  PlaceBuilder() {
    Place._defaults(this);
  }

  PlaceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _locationDescription = $v.locationDescription;
      _photo = $v.photo?.toBuilder();
      _photoUpdatedAt = $v.photoUpdatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Place other) {
    _$v = other as _$Place;
  }

  @override
  void update(void Function(PlaceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Place build() => _build();

  _$Place _build() {
    _$Place _$result;
    try {
      _$result = _$v ??
          _$Place._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Place', 'id'),
            name: BuiltValueNullFieldError.checkNotNull(name, r'Place', 'name'),
            locationDescription: locationDescription,
            photo: _photo?.build(),
            photoUpdatedAt: photoUpdatedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'photo';
        _photo?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Place', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
