// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clients_ack_post_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ClientsAckPostRequest extends ClientsAckPostRequest {
  @override
  final String date;
  @override
  final int version;

  factory _$ClientsAckPostRequest(
          [void Function(ClientsAckPostRequestBuilder)? updates]) =>
      (ClientsAckPostRequestBuilder()..update(updates))._build();

  _$ClientsAckPostRequest._({required this.date, required this.version})
      : super._();
  @override
  ClientsAckPostRequest rebuild(
          void Function(ClientsAckPostRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ClientsAckPostRequestBuilder toBuilder() =>
      ClientsAckPostRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ClientsAckPostRequest &&
        date == other.date &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ClientsAckPostRequest')
          ..add('date', date)
          ..add('version', version))
        .toString();
  }
}

class ClientsAckPostRequestBuilder
    implements Builder<ClientsAckPostRequest, ClientsAckPostRequestBuilder> {
  _$ClientsAckPostRequest? _$v;

  String? _date;
  String? get date => _$this._date;
  set date(String? date) => _$this._date = date;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  ClientsAckPostRequestBuilder() {
    ClientsAckPostRequest._defaults(this);
  }

  ClientsAckPostRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _date = $v.date;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ClientsAckPostRequest other) {
    _$v = other as _$ClientsAckPostRequest;
  }

  @override
  void update(void Function(ClientsAckPostRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ClientsAckPostRequest build() => _build();

  _$ClientsAckPostRequest _build() {
    final _$result = _$v ??
        _$ClientsAckPostRequest._(
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'ClientsAckPostRequest', 'date'),
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'ClientsAckPostRequest', 'version'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
