// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'school_code_finalization.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SchoolCodeFinalization extends SchoolCodeFinalization {
  @override
  final String code;
  @override
  final int version;

  factory _$SchoolCodeFinalization(
          [void Function(SchoolCodeFinalizationBuilder)? updates]) =>
      (SchoolCodeFinalizationBuilder()..update(updates))._build();

  _$SchoolCodeFinalization._({required this.code, required this.version})
      : super._();
  @override
  SchoolCodeFinalization rebuild(
          void Function(SchoolCodeFinalizationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SchoolCodeFinalizationBuilder toBuilder() =>
      SchoolCodeFinalizationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SchoolCodeFinalization &&
        code == other.code &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SchoolCodeFinalization')
          ..add('code', code)
          ..add('version', version))
        .toString();
  }
}

class SchoolCodeFinalizationBuilder
    implements Builder<SchoolCodeFinalization, SchoolCodeFinalizationBuilder> {
  _$SchoolCodeFinalization? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  SchoolCodeFinalizationBuilder() {
    SchoolCodeFinalization._defaults(this);
  }

  SchoolCodeFinalizationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SchoolCodeFinalization other) {
    _$v = other as _$SchoolCodeFinalization;
  }

  @override
  void update(void Function(SchoolCodeFinalizationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SchoolCodeFinalization build() => _build();

  _$SchoolCodeFinalization _build() {
    final _$result = _$v ??
        _$SchoolCodeFinalization._(
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'SchoolCodeFinalization', 'code'),
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'SchoolCodeFinalization', 'version'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
