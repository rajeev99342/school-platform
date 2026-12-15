// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teaching_assignment_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TeachingAssignmentCreate extends TeachingAssignmentCreate {
  @override
  final String academicYearId;
  @override
  final String sectionId;
  @override
  final String subjectId;
  @override
  final String staffId;
  @override
  final bool? isClassTeacher;

  factory _$TeachingAssignmentCreate(
          [void Function(TeachingAssignmentCreateBuilder)? updates]) =>
      (TeachingAssignmentCreateBuilder()..update(updates))._build();

  _$TeachingAssignmentCreate._(
      {required this.academicYearId,
      required this.sectionId,
      required this.subjectId,
      required this.staffId,
      this.isClassTeacher})
      : super._();
  @override
  TeachingAssignmentCreate rebuild(
          void Function(TeachingAssignmentCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TeachingAssignmentCreateBuilder toBuilder() =>
      TeachingAssignmentCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TeachingAssignmentCreate &&
        academicYearId == other.academicYearId &&
        sectionId == other.sectionId &&
        subjectId == other.subjectId &&
        staffId == other.staffId &&
        isClassTeacher == other.isClassTeacher;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, academicYearId.hashCode);
    _$hash = $jc(_$hash, sectionId.hashCode);
    _$hash = $jc(_$hash, subjectId.hashCode);
    _$hash = $jc(_$hash, staffId.hashCode);
    _$hash = $jc(_$hash, isClassTeacher.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TeachingAssignmentCreate')
          ..add('academicYearId', academicYearId)
          ..add('sectionId', sectionId)
          ..add('subjectId', subjectId)
          ..add('staffId', staffId)
          ..add('isClassTeacher', isClassTeacher))
        .toString();
  }
}

class TeachingAssignmentCreateBuilder
    implements
        Builder<TeachingAssignmentCreate, TeachingAssignmentCreateBuilder> {
  _$TeachingAssignmentCreate? _$v;

  String? _academicYearId;
  String? get academicYearId => _$this._academicYearId;
  set academicYearId(String? academicYearId) =>
      _$this._academicYearId = academicYearId;

  String? _sectionId;
  String? get sectionId => _$this._sectionId;
  set sectionId(String? sectionId) => _$this._sectionId = sectionId;

  String? _subjectId;
  String? get subjectId => _$this._subjectId;
  set subjectId(String? subjectId) => _$this._subjectId = subjectId;

  String? _staffId;
  String? get staffId => _$this._staffId;
  set staffId(String? staffId) => _$this._staffId = staffId;

  bool? _isClassTeacher;
  bool? get isClassTeacher => _$this._isClassTeacher;
  set isClassTeacher(bool? isClassTeacher) =>
      _$this._isClassTeacher = isClassTeacher;

  TeachingAssignmentCreateBuilder() {
    TeachingAssignmentCreate._defaults(this);
  }

  TeachingAssignmentCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _academicYearId = $v.academicYearId;
      _sectionId = $v.sectionId;
      _subjectId = $v.subjectId;
      _staffId = $v.staffId;
      _isClassTeacher = $v.isClassTeacher;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TeachingAssignmentCreate other) {
    _$v = other as _$TeachingAssignmentCreate;
  }

  @override
  void update(void Function(TeachingAssignmentCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TeachingAssignmentCreate build() => _build();

  _$TeachingAssignmentCreate _build() {
    final _$result = _$v ??
        _$TeachingAssignmentCreate._(
          academicYearId: BuiltValueNullFieldError.checkNotNull(
              academicYearId, r'TeachingAssignmentCreate', 'academicYearId'),
          sectionId: BuiltValueNullFieldError.checkNotNull(
              sectionId, r'TeachingAssignmentCreate', 'sectionId'),
          subjectId: BuiltValueNullFieldError.checkNotNull(
              subjectId, r'TeachingAssignmentCreate', 'subjectId'),
          staffId: BuiltValueNullFieldError.checkNotNull(
              staffId, r'TeachingAssignmentCreate', 'staffId'),
          isClassTeacher: isClassTeacher,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
