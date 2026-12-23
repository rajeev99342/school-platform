// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform_campus_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PlatformCampusPatch extends PlatformCampusPatch {
  @override
  final int version;
  @override
  final String? name;
  @override
  final PostalAddressPatch? address;

  factory _$PlatformCampusPatch(
          [void Function(PlatformCampusPatchBuilder)? updates]) =>
      (PlatformCampusPatchBuilder()..update(updates))._build();

  _$PlatformCampusPatch._({required this.version, this.name, this.address})
      : super._();
  @override
  PlatformCampusPatch rebuild(
          void Function(PlatformCampusPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PlatformCampusPatchBuilder toBuilder() =>
      PlatformCampusPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PlatformCampusPatch &&
        version == other.version &&
        name == other.name &&
        address == other.address;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PlatformCampusPatch')
          ..add('version', version)
          ..add('name', name)
          ..add('address', address))
        .toString();
  }
}

class PlatformCampusPatchBuilder
    implements Builder<PlatformCampusPatch, PlatformCampusPatchBuilder> {
  _$PlatformCampusPatch? _$v;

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

  PlatformCampusPatchBuilder() {
    PlatformCampusPatch._defaults(this);
  }

  PlatformCampusPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
      _name = $v.name;
      _address = $v.address?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PlatformCampusPatch other) {
    _$v = other as _$PlatformCampusPatch;
  }

  @override
  void update(void Function(PlatformCampusPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PlatformCampusPatch build() => _build();

  _$PlatformCampusPatch _build() {
    _$PlatformCampusPatch _$result;
    try {
      _$result = _$v ??
          _$PlatformCampusPatch._(
            version: BuiltValueNullFieldError.checkNotNull(
                version, r'PlatformCampusPatch', 'version'),
            name: name,
            address: _address?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'address';
        _address?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PlatformCampusPatch', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
