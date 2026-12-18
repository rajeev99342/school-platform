// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SectionCreate extends SectionCreate {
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

  factory _$SectionCreate([void Function(SectionCreateBuilder)? updates]) =>
      (SectionCreateBuilder()..update(updates))._build();

  _$SectionCreate._(
      {required this.academicYearId,
      required this.gradeLevelId,
      required this.campusId,
      required this.name,
      this.capacity})
      : super._();
  @override
  SectionCreate rebuild(void Function(SectionCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SectionCreateBuilder toBuilder() => SectionCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SectionCreate &&
        academicYearId == other.academicYearId &&
        gradeLevelId == other.gradeLevelId &&
        campusId == other.campusId &&
        name == other.name &&
        capacity == other.capacity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, academicYearId.hashCode);
    _$hash = $jc(_$hash, gradeLevelId.hashCode);
    _$hash = $jc(_$hash, campusId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, capacity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SectionCreate')
          ..add('academicYearId', academicYearId)
          ..add('gradeLevelId', gradeLevelId)
          ..add('campusId', campusId)
          ..add('name', name)
          ..add('capacity', capacity))
        .toString();
  }
}

class SectionCreateBuilder
    implements Builder<SectionCreate, SectionCreateBuilder> {
  _$SectionCreate? _$v;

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

  SectionCreateBuilder() {
    SectionCreate._defaults(this);
  }

  SectionCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _academicYearId = $v.academicYearId;
      _gradeLevelId = $v.gradeLevelId;
      _campusId = $v.campusId;
      _name = $v.name;
      _capacity = $v.capacity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SectionCreate other) {
    _$v = other as _$SectionCreate;
  }

  @override
  void update(void Function(SectionCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SectionCreate build() => _build();

  _$SectionCreate _build() {
    final _$result = _$v ??
        _$SectionCreate._(
          academicYearId: BuiltValueNullFieldError.checkNotNull(
              academicYearId, r'SectionCreate', 'academicYearId'),
          gradeLevelId: BuiltValueNullFieldError.checkNotNull(
              gradeLevelId, r'SectionCreate', 'gradeLevelId'),
          campusId: BuiltValueNullFieldError.checkNotNull(
              campusId, r'SectionCreate', 'campusId'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'SectionCreate', 'name'),
          capacity: capacity,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
