// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'academic_year_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AcademicYearPatch extends AcademicYearPatch {
  @override
  final int version;
  @override
  final String? name;
  @override
  final Date? startsOn;
  @override
  final Date? endsOn;

  factory _$AcademicYearPatch(
          [void Function(AcademicYearPatchBuilder)? updates]) =>
      (AcademicYearPatchBuilder()..update(updates))._build();

  _$AcademicYearPatch._(
      {required this.version, this.name, this.startsOn, this.endsOn})
      : super._();
  @override
  AcademicYearPatch rebuild(void Function(AcademicYearPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AcademicYearPatchBuilder toBuilder() =>
      AcademicYearPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AcademicYearPatch &&
        version == other.version &&
        name == other.name &&
        startsOn == other.startsOn &&
        endsOn == other.endsOn;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, startsOn.hashCode);
    _$hash = $jc(_$hash, endsOn.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AcademicYearPatch')
          ..add('version', version)
          ..add('name', name)
          ..add('startsOn', startsOn)
          ..add('endsOn', endsOn))
        .toString();
  }
}

class AcademicYearPatchBuilder
    implements Builder<AcademicYearPatch, AcademicYearPatchBuilder> {
  _$AcademicYearPatch? _$v;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  Date? _startsOn;
  Date? get startsOn => _$this._startsOn;
  set startsOn(Date? startsOn) => _$this._startsOn = startsOn;

  Date? _endsOn;
  Date? get endsOn => _$this._endsOn;
  set endsOn(Date? endsOn) => _$this._endsOn = endsOn;

  AcademicYearPatchBuilder() {
    AcademicYearPatch._defaults(this);
  }

  AcademicYearPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
      _name = $v.name;
      _startsOn = $v.startsOn;
      _endsOn = $v.endsOn;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AcademicYearPatch other) {
    _$v = other as _$AcademicYearPatch;
  }

  @override
  void update(void Function(AcademicYearPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AcademicYearPatch build() => _build();

  _$AcademicYearPatch _build() {
    final _$result = _$v ??
        _$AcademicYearPatch._(
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'AcademicYearPatch', 'version'),
          name: name,
          startsOn: startsOn,
          endsOn: endsOn,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
