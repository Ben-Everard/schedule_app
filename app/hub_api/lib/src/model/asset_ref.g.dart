// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_ref.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AssetRef extends AssetRef {
  @override
  final String id;
  @override
  final String? url;
  @override
  final String? alt;

  factory _$AssetRef([void Function(AssetRefBuilder)? updates]) =>
      (AssetRefBuilder()..update(updates))._build();

  _$AssetRef._({required this.id, this.url, this.alt}) : super._();
  @override
  AssetRef rebuild(void Function(AssetRefBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssetRefBuilder toBuilder() => AssetRefBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssetRef &&
        id == other.id &&
        url == other.url &&
        alt == other.alt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jc(_$hash, alt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssetRef')
          ..add('id', id)
          ..add('url', url)
          ..add('alt', alt))
        .toString();
  }
}

class AssetRefBuilder implements Builder<AssetRef, AssetRefBuilder> {
  _$AssetRef? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  String? _alt;
  String? get alt => _$this._alt;
  set alt(String? alt) => _$this._alt = alt;

  AssetRefBuilder() {
    AssetRef._defaults(this);
  }

  AssetRefBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _url = $v.url;
      _alt = $v.alt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssetRef other) {
    _$v = other as _$AssetRef;
  }

  @override
  void update(void Function(AssetRefBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssetRef build() => _build();

  _$AssetRef _build() {
    final _$result = _$v ??
        _$AssetRef._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'AssetRef', 'id'),
          url: url,
          alt: alt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
