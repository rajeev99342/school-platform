// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teaching_assignment.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TeachingAssignment extends TeachingAssignment {
  @override
  final String id;
  @override
  final String academicYearId;
  @override
  final String sectionId;
  @override
  final String sectionName;
  @override
  final String subjectId;
  @override
  final String subjectName;
  @override
  final bool? isClassTeacher;

  factory _$TeachingAssignment(
          [void Function(TeachingAssignmentBuilder)? updates]) =>
      (TeachingAssignmentBuilder()..update(updates))._build();

  _$TeachingAssignment._(
      {required this.id,
      required this.academicYearId,
      required this.sectionId,
      required this.sectionName,
      required this.subjectId,
      required this.subjectName,
      this.isClassTeacher})
      : super._();
  @override
  TeachingAssignment rebuild(
          void Function(TeachingAssignmentBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TeachingAssignmentBuilder toBuilder() =>
      TeachingAssignmentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TeachingAssignment &&
        id == other.id &&
        academicYearId == other.academicYearId &&
        sectionId == other.sectionId &&
        sectionName == other.sectionName &&
        subjectId == other.subjectId &&
        subjectName == other.subjectName &&
        isClassTeacher == other.isClassTeacher;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, academicYearId.hashCode);
    _$hash = $jc(_$hash, sectionId.hashCode);
    _$hash = $jc(_$hash, sectionName.hashCode);
    _$hash = $jc(_$hash, subjectId.hashCode);
    _$hash = $jc(_$hash, subjectName.hashCode);
    _$hash = $jc(_$hash, isClassTeacher.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TeachingAssignment')
          ..add('id', id)
          ..add('academicYearId', academicYearId)
          ..add('sectionId', sectionId)
          ..add('sectionName', sectionName)
          ..add('subjectId', subjectId)
          ..add('subjectName', subjectName)
          ..add('isClassTeacher', isClassTeacher))
        .toString();
  }
}

class TeachingAssignmentBuilder
    implements Builder<TeachingAssignment, TeachingAssignmentBuilder> {
  _$TeachingAssignment? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _academicYearId;
  String? get academicYearId => _$this._academicYearId;
  set academicYearId(String? academicYearId) =>
      _$this._academicYearId = academicYearId;

  String? _sectionId;
  String? get sectionId => _$this._sectionId;
  set sectionId(String? sectionId) => _$this._sectionId = sectionId;

  String? _sectionName;
  String? get sectionName => _$this._sectionName;
  set sectionName(String? sectionName) => _$this._sectionName = sectionName;

  String? _subjectId;
  String? get subjectId => _$this._subjectId;
  set subjectId(String? subjectId) => _$this._subjectId = subjectId;

  String? _subjectName;
  String? get subjectName => _$this._subjectName;
  set subjectName(String? subjectName) => _$this._subjectName = subjectName;

  bool? _isClassTeacher;
  bool? get isClassTeacher => _$this._isClassTeacher;
  set isClassTeacher(bool? isClassTeacher) =>
      _$this._isClassTeacher = isClassTeacher;

  TeachingAssignmentBuilder() {
    TeachingAssignment._defaults(this);
  }

  TeachingAssignmentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _academicYearId = $v.academicYearId;
      _sectionId = $v.sectionId;
      _sectionName = $v.sectionName;
      _subjectId = $v.subjectId;
      _subjectName = $v.subjectName;
      _isClassTeacher = $v.isClassTeacher;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TeachingAssignment other) {
    _$v = other as _$TeachingAssignment;
  }

  @override
  void update(void Function(TeachingAssignmentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TeachingAssignment build() => _build();

  _$TeachingAssignment _build() {
    final _$result = _$v ??
        _$TeachingAssignment._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'TeachingAssignment', 'id'),
          academicYearId: BuiltValueNullFieldError.checkNotNull(
              academicYearId, r'TeachingAssignment', 'academicYearId'),
          sectionId: BuiltValueNullFieldError.checkNotNull(
              sectionId, r'TeachingAssignment', 'sectionId'),
          sectionName: BuiltValueNullFieldError.checkNotNull(
              sectionName, r'TeachingAssignment', 'sectionName'),
          subjectId: BuiltValueNullFieldError.checkNotNull(
              subjectId, r'TeachingAssignment', 'subjectId'),
          subjectName: BuiltValueNullFieldError.checkNotNull(
              subjectName, r'TeachingAssignment', 'subjectName'),
          isClassTeacher: isClassTeacher,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
