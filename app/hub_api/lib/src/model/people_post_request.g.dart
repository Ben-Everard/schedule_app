// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'people_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PeoplePostRequest extends PeoplePostRequest {
  @override
  final String displayName;
  @override
  final String? relationToMom;
  @override
  final AssetRef? photo;
  @override
  final Role role;

  factory _$PeoplePostRequest(
          [void Function(PeoplePostRequestBuilder)? updates]) =>
      (PeoplePostRequestBuilder()..update(updates))._build();

  _$PeoplePostRequest._(
      {required this.displayName,
      this.relationToMom,
      this.photo,
      required this.role})
      : super._();
  @override
  PeoplePostRequest rebuild(void Function(PeoplePostRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PeoplePostRequestBuilder toBuilder() =>
      PeoplePostRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PeoplePostRequest &&
        displayName == other.displayName &&
        relationToMom == other.relationToMom &&
        photo == other.photo &&
        role == other.role;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, relationToMom.hashCode);
    _$hash = $jc(_$hash, photo.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PeoplePostRequest')
          ..add('displayName', displayName)
          ..add('relationToMom', relationToMom)
          ..add('photo', photo)
          ..add('role', role))
        .toString();
  }
}

class PeoplePostRequestBuilder
    implements Builder<PeoplePostRequest, PeoplePostRequestBuilder> {
  _$PeoplePostRequest? _$v;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _relationToMom;
  String? get relationToMom => _$this._relationToMom;
  set relationToMom(String? relationToMom) =>
      _$this._relationToMom = relationToMom;

  AssetRefBuilder? _photo;
  AssetRefBuilder get photo => _$this._photo ??= AssetRefBuilder();
  set photo(AssetRefBuilder? photo) => _$this._photo = photo;

  Role? _role;
  Role? get role => _$this._role;
  set role(Role? role) => _$this._role = role;

  PeoplePostRequestBuilder() {
    PeoplePostRequest._defaults(this);
  }

  PeoplePostRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _displayName = $v.displayName;
      _relationToMom = $v.relationToMom;
      _photo = $v.photo?.toBuilder();
      _role = $v.role;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PeoplePostRequest other) {
    _$v = other as _$PeoplePostRequest;
  }

  @override
  void update(void Function(PeoplePostRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PeoplePostRequest build() => _build();

  _$PeoplePostRequest _build() {
    _$PeoplePostRequest _$result;
    try {
      _$result = _$v ??
          _$PeoplePostRequest._(
            displayName: BuiltValueNullFieldError.checkNotNull(
                displayName, r'PeoplePostRequest', 'displayName'),
            relationToMom: relationToMom,
            photo: _photo?.build(),
            role: BuiltValueNullFieldError.checkNotNull(
                role, r'PeoplePostRequest', 'role'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'photo';
        _photo?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PeoplePostRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
