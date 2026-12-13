// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'person.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Person extends Person {
  @override
  final String id;
  @override
  final String displayName;
  @override
  final String? relationToMom;
  @override
  final AssetRef? photo;
  @override
  final Role role;

  factory _$Person([void Function(PersonBuilder)? updates]) =>
      (PersonBuilder()..update(updates))._build();

  _$Person._(
      {required this.id,
      required this.displayName,
      this.relationToMom,
      this.photo,
      required this.role})
      : super._();
  @override
  Person rebuild(void Function(PersonBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PersonBuilder toBuilder() => PersonBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Person &&
        id == other.id &&
        displayName == other.displayName &&
        relationToMom == other.relationToMom &&
        photo == other.photo &&
        role == other.role;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, relationToMom.hashCode);
    _$hash = $jc(_$hash, photo.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Person')
          ..add('id', id)
          ..add('displayName', displayName)
          ..add('relationToMom', relationToMom)
          ..add('photo', photo)
          ..add('role', role))
        .toString();
  }
}

class PersonBuilder implements Builder<Person, PersonBuilder> {
  _$Person? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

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

  PersonBuilder() {
    Person._defaults(this);
  }

  PersonBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _displayName = $v.displayName;
      _relationToMom = $v.relationToMom;
      _photo = $v.photo?.toBuilder();
      _role = $v.role;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Person other) {
    _$v = other as _$Person;
  }

  @override
  void update(void Function(PersonBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Person build() => _build();

  _$Person _build() {
    _$Person _$result;
    try {
      _$result = _$v ??
          _$Person._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Person', 'id'),
            displayName: BuiltValueNullFieldError.checkNotNull(
                displayName, r'Person', 'displayName'),
            relationToMom: relationToMom,
            photo: _photo?.build(),
            role:
                BuiltValueNullFieldError.checkNotNull(role, r'Person', 'role'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'photo';
        _photo?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Person', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
