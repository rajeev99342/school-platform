// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_progress.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StudentProgress extends StudentProgress {
  @override
  final String? studentId;
  @override
  final String? academicYearId;
  @override
  final BuiltList<StudentProgressSubjectsInner>? subjects;

  factory _$StudentProgress([void Function(StudentProgressBuilder)? updates]) =>
      (StudentProgressBuilder()..update(updates))._build();

  _$StudentProgress._({this.studentId, this.academicYearId, this.subjects})
      : super._();
  @override
  StudentProgress rebuild(void Function(StudentProgressBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StudentProgressBuilder toBuilder() => StudentProgressBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StudentProgress &&
        studentId == other.studentId &&
        academicYearId == other.academicYearId &&
        subjects == other.subjects;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, studentId.hashCode);
    _$hash = $jc(_$hash, academicYearId.hashCode);
    _$hash = $jc(_$hash, subjects.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StudentProgress')
          ..add('studentId', studentId)
          ..add('academicYearId', academicYearId)
          ..add('subjects', subjects))
        .toString();
  }
}

class StudentProgressBuilder
    implements Builder<StudentProgress, StudentProgressBuilder> {
  _$StudentProgress? _$v;

  String? _studentId;
  String? get studentId => _$this._studentId;
  set studentId(String? studentId) => _$this._studentId = studentId;

  String? _academicYearId;
  String? get academicYearId => _$this._academicYearId;
  set academicYearId(String? academicYearId) =>
      _$this._academicYearId = academicYearId;

  ListBuilder<StudentProgressSubjectsInner>? _subjects;
  ListBuilder<StudentProgressSubjectsInner> get subjects =>
      _$this._subjects ??= ListBuilder<StudentProgressSubjectsInner>();
  set subjects(ListBuilder<StudentProgressSubjectsInner>? subjects) =>
      _$this._subjects = subjects;

  StudentProgressBuilder() {
    StudentProgress._defaults(this);
  }

  StudentProgressBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _studentId = $v.studentId;
      _academicYearId = $v.academicYearId;
      _subjects = $v.subjects?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StudentProgress other) {
    _$v = other as _$StudentProgress;
  }

  @override
  void update(void Function(StudentProgressBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StudentProgress build() => _build();

  _$StudentProgress _build() {
    _$StudentProgress _$result;
    try {
      _$result = _$v ??
          _$StudentProgress._(
            studentId: studentId,
            academicYearId: academicYearId,
            subjects: _subjects?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'subjects';
        _subjects?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'StudentProgress', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
