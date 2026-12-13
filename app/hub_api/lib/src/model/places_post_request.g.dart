// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'places_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PlacesPostRequest extends PlacesPostRequest {
  @override
  final String name;
  @override
  final String? locationDescription;
  @override
  final AssetRef? photo;
  @override
  final DateTime? photoUpdatedAt;

  factory _$PlacesPostRequest(
          [void Function(PlacesPostRequestBuilder)? updates]) =>
      (PlacesPostRequestBuilder()..update(updates))._build();

  _$PlacesPostRequest._(
      {required this.name,
      this.locationDescription,
      this.photo,
      this.photoUpdatedAt})
      : super._();
  @override
  PlacesPostRequest rebuild(void Function(PlacesPostRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PlacesPostRequestBuilder toBuilder() =>
      PlacesPostRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PlacesPostRequest &&
        name == other.name &&
        locationDescription == other.locationDescription &&
        photo == other.photo &&
        photoUpdatedAt == other.photoUpdatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, locationDescription.hashCode);
    _$hash = $jc(_$hash, photo.hashCode);
    _$hash = $jc(_$hash, photoUpdatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PlacesPostRequest')
          ..add('name', name)
          ..add('locationDescription', locationDescription)
          ..add('photo', photo)
          ..add('photoUpdatedAt', photoUpdatedAt))
        .toString();
  }
}

class PlacesPostRequestBuilder
    implements Builder<PlacesPostRequest, PlacesPostRequestBuilder> {
  _$PlacesPostRequest? _$v;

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

  PlacesPostRequestBuilder() {
    PlacesPostRequest._defaults(this);
  }

  PlacesPostRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _locationDescription = $v.locationDescription;
      _photo = $v.photo?.toBuilder();
      _photoUpdatedAt = $v.photoUpdatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PlacesPostRequest other) {
    _$v = other as _$PlacesPostRequest;
  }

  @override
  void update(void Function(PlacesPostRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PlacesPostRequest build() => _build();

  _$PlacesPostRequest _build() {
    _$PlacesPostRequest _$result;
    try {
      _$result = _$v ??
          _$PlacesPostRequest._(
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'PlacesPostRequest', 'name'),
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
        throw BuiltValueNestedFieldError(
            r'PlacesPostRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
