// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campus_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class CampusCreateBuilder {
  void replace(CampusCreate other);
  void update(void Function(CampusCreateBuilder) updates);
  String? get code;
  set code(String? code);

  String? get name;
  set name(String? name);

  MapBuilder<String, JsonObject?> get address;
  set address(MapBuilder<String, JsonObject?>? address);

  bool? get isDefault;
  set isDefault(bool? isDefault);
}

class _$$CampusCreate extends $CampusCreate {
  @override
  final String code;
  @override
  final String name;
  @override
  final BuiltMap<String, JsonObject?>? address;
  @override
  final bool? isDefault;

  factory _$$CampusCreate([void Function($CampusCreateBuilder)? updates]) =>
      ($CampusCreateBuilder()..update(updates))._build();

  _$$CampusCreate._(
      {required this.code, required this.name, this.address, this.isDefault})
      : super._();
  @override
  $CampusCreate rebuild(void Function($CampusCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $CampusCreateBuilder toBuilder() => $CampusCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $CampusCreate &&
        code == other.code &&
        name == other.name &&
        address == other.address &&
        isDefault == other.isDefault;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, isDefault.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$CampusCreate')
          ..add('code', code)
          ..add('name', name)
          ..add('address', address)
          ..add('isDefault', isDefault))
        .toString();
  }
}

class $CampusCreateBuilder
    implements
        Builder<$CampusCreate, $CampusCreateBuilder>,
        CampusCreateBuilder {
  _$$CampusCreate? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(covariant String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(covariant String? name) => _$this._name = name;

  MapBuilder<String, JsonObject?>? _address;
  MapBuilder<String, JsonObject?> get address =>
      _$this._address ??= MapBuilder<String, JsonObject?>();
  set address(covariant MapBuilder<String, JsonObject?>? address) =>
      _$this._address = address;

  bool? _isDefault;
  bool? get isDefault => _$this._isDefault;
  set isDefault(covariant bool? isDefault) => _$this._isDefault = isDefault;

  $CampusCreateBuilder() {
    $CampusCreate._defaults(this);
  }

  $CampusCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _address = $v.address?.toBuilder();
      _isDefault = $v.isDefault;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $CampusCreate other) {
    _$v = other as _$$CampusCreate;
  }

  @override
  void update(void Function($CampusCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $CampusCreate build() => _build();

  _$$CampusCreate _build() {
    _$$CampusCreate _$result;
    try {
      _$result = _$v ??
          _$$CampusCreate._(
            code: BuiltValueNullFieldError.checkNotNull(
                code, r'$CampusCreate', 'code'),
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'$CampusCreate', 'name'),
            address: _address?.build(),
            isDefault: isDefault,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'address';
        _address?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'$CampusCreate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
