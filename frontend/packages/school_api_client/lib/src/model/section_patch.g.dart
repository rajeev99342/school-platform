// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SectionPatch extends SectionPatch {
  @override
  final int version;
  @override
  final String? name;
  @override
  final int? capacity;
  @override
  final int? campusId;

  factory _$SectionPatch([void Function(SectionPatchBuilder)? updates]) =>
      (SectionPatchBuilder()..update(updates))._build();

  _$SectionPatch._(
      {required this.version, this.name, this.capacity, this.campusId})
      : super._();
  @override
  SectionPatch rebuild(void Function(SectionPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SectionPatchBuilder toBuilder() => SectionPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SectionPatch &&
        version == other.version &&
        name == other.name &&
        capacity == other.capacity &&
        campusId == other.campusId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, capacity.hashCode);
    _$hash = $jc(_$hash, campusId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SectionPatch')
          ..add('version', version)
          ..add('name', name)
          ..add('capacity', capacity)
          ..add('campusId', campusId))
        .toString();
  }
}

class SectionPatchBuilder
    implements Builder<SectionPatch, SectionPatchBuilder> {
  _$SectionPatch? _$v;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _capacity;
  int? get capacity => _$this._capacity;
  set capacity(int? capacity) => _$this._capacity = capacity;

  int? _campusId;
  int? get campusId => _$this._campusId;
  set campusId(int? campusId) => _$this._campusId = campusId;

  SectionPatchBuilder() {
    SectionPatch._defaults(this);
  }

  SectionPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
      _name = $v.name;
      _capacity = $v.capacity;
      _campusId = $v.campusId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SectionPatch other) {
    _$v = other as _$SectionPatch;
  }

  @override
  void update(void Function(SectionPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SectionPatch build() => _build();

  _$SectionPatch _build() {
    final _$result = _$v ??
        _$SectionPatch._(
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'SectionPatch', 'version'),
          name: name,
          capacity: capacity,
          campusId: campusId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
