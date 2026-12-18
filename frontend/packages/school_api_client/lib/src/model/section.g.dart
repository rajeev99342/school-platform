// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Section extends Section {
  @override
  final int id;
  @override
  final int academicYearId;
  @override
  final int gradeLevelId;
  @override
  final int campusId;
  @override
  final String name;
  @override
  final int? capacity;
  @override
  final SectionStatus status;
  @override
  final int version;

  factory _$Section([void Function(SectionBuilder)? updates]) =>
      (SectionBuilder()..update(updates))._build();

  _$Section._(
      {required this.id,
      required this.academicYearId,
      required this.gradeLevelId,
      required this.campusId,
      required this.name,
      this.capacity,
      required this.status,
      required this.version})
      : super._();
  @override
  Section rebuild(void Function(SectionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SectionBuilder toBuilder() => SectionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Section &&
        id == other.id &&
        academicYearId == other.academicYearId &&
        gradeLevelId == other.gradeLevelId &&
        campusId == other.campusId &&
        name == other.name &&
        capacity == other.capacity &&
        status == other.status &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, academicYearId.hashCode);
    _$hash = $jc(_$hash, gradeLevelId.hashCode);
    _$hash = $jc(_$hash, campusId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, capacity.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Section')
          ..add('id', id)
          ..add('academicYearId', academicYearId)
          ..add('gradeLevelId', gradeLevelId)
          ..add('campusId', campusId)
          ..add('name', name)
          ..add('capacity', capacity)
          ..add('status', status)
          ..add('version', version))
        .toString();
  }
}

class SectionBuilder implements Builder<Section, SectionBuilder> {
  _$Section? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _academicYearId;
  int? get academicYearId => _$this._academicYearId;
  set academicYearId(int? academicYearId) =>
      _$this._academicYearId = academicYearId;

  int? _gradeLevelId;
  int? get gradeLevelId => _$this._gradeLevelId;
  set gradeLevelId(int? gradeLevelId) => _$this._gradeLevelId = gradeLevelId;

  int? _campusId;
  int? get campusId => _$this._campusId;
  set campusId(int? campusId) => _$this._campusId = campusId;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _capacity;
  int? get capacity => _$this._capacity;
  set capacity(int? capacity) => _$this._capacity = capacity;

  SectionStatus? _status;
  SectionStatus? get status => _$this._status;
  set status(SectionStatus? status) => _$this._status = status;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  SectionBuilder() {
    Section._defaults(this);
  }

  SectionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _academicYearId = $v.academicYearId;
      _gradeLevelId = $v.gradeLevelId;
      _campusId = $v.campusId;
      _name = $v.name;
      _capacity = $v.capacity;
      _status = $v.status;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Section other) {
    _$v = other as _$Section;
  }

  @override
  void update(void Function(SectionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Section build() => _build();

  _$Section _build() {
    final _$result = _$v ??
        _$Section._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'Section', 'id'),
          academicYearId: BuiltValueNullFieldError.checkNotNull(
              academicYearId, r'Section', 'academicYearId'),
          gradeLevelId: BuiltValueNullFieldError.checkNotNull(
              gradeLevelId, r'Section', 'gradeLevelId'),
          campusId: BuiltValueNullFieldError.checkNotNull(
              campusId, r'Section', 'campusId'),
          name: BuiltValueNullFieldError.checkNotNull(name, r'Section', 'name'),
          capacity: capacity,
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'Section', 'status'),
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'Section', 'version'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
