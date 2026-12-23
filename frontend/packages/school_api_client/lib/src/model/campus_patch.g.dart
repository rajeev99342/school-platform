// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campus_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CampusPatch extends CampusPatch {
  @override
  final int version;
  @override
  final String? name;
  @override
  final PostalAddressPatch? address;
  @override
  final bool? isDefault;
  @override
  final CampusStatus? status;

  factory _$CampusPatch([void Function(CampusPatchBuilder)? updates]) =>
      (CampusPatchBuilder()..update(updates))._build();

  _$CampusPatch._(
      {required this.version,
      this.name,
      this.address,
      this.isDefault,
      this.status})
      : super._();
  @override
  CampusPatch rebuild(void Function(CampusPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CampusPatchBuilder toBuilder() => CampusPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CampusPatch &&
        version == other.version &&
        name == other.name &&
        address == other.address &&
        isDefault == other.isDefault &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, isDefault.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CampusPatch')
          ..add('version', version)
          ..add('name', name)
          ..add('address', address)
          ..add('isDefault', isDefault)
          ..add('status', status))
        .toString();
  }
}

class CampusPatchBuilder implements Builder<CampusPatch, CampusPatchBuilder> {
  _$CampusPatch? _$v;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  PostalAddressPatchBuilder? _address;
  PostalAddressPatchBuilder get address =>
      _$this._address ??= PostalAddressPatchBuilder();
  set address(PostalAddressPatchBuilder? address) => _$this._address = address;

  bool? _isDefault;
  bool? get isDefault => _$this._isDefault;
  set isDefault(bool? isDefault) => _$this._isDefault = isDefault;

  CampusStatus? _status;
  CampusStatus? get status => _$this._status;
  set status(CampusStatus? status) => _$this._status = status;

  CampusPatchBuilder() {
    CampusPatch._defaults(this);
  }

  CampusPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
      _name = $v.name;
      _address = $v.address?.toBuilder();
      _isDefault = $v.isDefault;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CampusPatch other) {
    _$v = other as _$CampusPatch;
  }

  @override
  void update(void Function(CampusPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CampusPatch build() => _build();

  _$CampusPatch _build() {
    _$CampusPatch _$result;
    try {
      _$result = _$v ??
          _$CampusPatch._(
            version: BuiltValueNullFieldError.checkNotNull(
                version, r'CampusPatch', 'version'),
            name: name,
            address: _address?.build(),
            isDefault: isDefault,
            status: status,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'address';
        _address?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CampusPatch', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
