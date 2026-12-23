// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campus.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Campus extends Campus {
  @override
  final int id;
  @override
  final String code;
  @override
  final String name;
  @override
  final PostalAddress address;
  @override
  final bool isDefault;
  @override
  final CampusStatus status;
  @override
  final int version;

  factory _$Campus([void Function(CampusBuilder)? updates]) =>
      (CampusBuilder()..update(updates))._build();

  _$Campus._(
      {required this.id,
      required this.code,
      required this.name,
      required this.address,
      required this.isDefault,
      required this.status,
      required this.version})
      : super._();
  @override
  Campus rebuild(void Function(CampusBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CampusBuilder toBuilder() => CampusBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Campus &&
        id == other.id &&
        code == other.code &&
        name == other.name &&
        address == other.address &&
        isDefault == other.isDefault &&
        status == other.status &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, isDefault.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Campus')
          ..add('id', id)
          ..add('code', code)
          ..add('name', name)
          ..add('address', address)
          ..add('isDefault', isDefault)
          ..add('status', status)
          ..add('version', version))
        .toString();
  }
}

class CampusBuilder implements Builder<Campus, CampusBuilder> {
  _$Campus? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  PostalAddressBuilder? _address;
  PostalAddressBuilder get address =>
      _$this._address ??= PostalAddressBuilder();
  set address(PostalAddressBuilder? address) => _$this._address = address;

  bool? _isDefault;
  bool? get isDefault => _$this._isDefault;
  set isDefault(bool? isDefault) => _$this._isDefault = isDefault;

  CampusStatus? _status;
  CampusStatus? get status => _$this._status;
  set status(CampusStatus? status) => _$this._status = status;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  CampusBuilder() {
    Campus._defaults(this);
  }

  CampusBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _code = $v.code;
      _name = $v.name;
      _address = $v.address.toBuilder();
      _isDefault = $v.isDefault;
      _status = $v.status;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Campus other) {
    _$v = other as _$Campus;
  }

  @override
  void update(void Function(CampusBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Campus build() => _build();

  _$Campus _build() {
    _$Campus _$result;
    try {
      _$result = _$v ??
          _$Campus._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Campus', 'id'),
            code:
                BuiltValueNullFieldError.checkNotNull(code, r'Campus', 'code'),
            name:
                BuiltValueNullFieldError.checkNotNull(name, r'Campus', 'name'),
            address: address.build(),
            isDefault: BuiltValueNullFieldError.checkNotNull(
                isDefault, r'Campus', 'isDefault'),
            status: BuiltValueNullFieldError.checkNotNull(
                status, r'Campus', 'status'),
            version: BuiltValueNullFieldError.checkNotNull(
                version, r'Campus', 'version'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'address';
        address.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Campus', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
