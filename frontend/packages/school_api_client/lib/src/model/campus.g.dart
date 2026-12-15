// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campus.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Campus extends Campus {
  @override
  final String? id;
  @override
  final String? status;
  @override
  final String code;
  @override
  final String name;
  @override
  final BuiltMap<String, JsonObject?>? address;
  @override
  final bool? isDefault;

  factory _$Campus([void Function(CampusBuilder)? updates]) =>
      (CampusBuilder()..update(updates))._build();

  _$Campus._(
      {this.id,
      this.status,
      required this.code,
      required this.name,
      this.address,
      this.isDefault})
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
        status == other.status &&
        code == other.code &&
        name == other.name &&
        address == other.address &&
        isDefault == other.isDefault;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, isDefault.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Campus')
          ..add('id', id)
          ..add('status', status)
          ..add('code', code)
          ..add('name', name)
          ..add('address', address)
          ..add('isDefault', isDefault))
        .toString();
  }
}

class CampusBuilder
    implements Builder<Campus, CampusBuilder>, CampusCreateBuilder {
  _$Campus? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  String? _status;
  String? get status => _$this._status;
  set status(covariant String? status) => _$this._status = status;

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

  CampusBuilder() {
    Campus._defaults(this);
  }

  CampusBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _status = $v.status;
      _code = $v.code;
      _name = $v.name;
      _address = $v.address?.toBuilder();
      _isDefault = $v.isDefault;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant Campus other) {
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
            id: id,
            status: status,
            code:
                BuiltValueNullFieldError.checkNotNull(code, r'Campus', 'code'),
            name:
                BuiltValueNullFieldError.checkNotNull(name, r'Campus', 'name'),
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
            r'Campus', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
