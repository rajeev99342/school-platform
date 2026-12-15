// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enrollment.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Enrollment extends Enrollment {
  @override
  final String? id;
  @override
  final String? status;
  @override
  final String studentId;
  @override
  final String academicYearId;
  @override
  final String sectionId;
  @override
  final String? rollNumber;
  @override
  final Date startsOn;

  factory _$Enrollment([void Function(EnrollmentBuilder)? updates]) =>
      (EnrollmentBuilder()..update(updates))._build();

  _$Enrollment._(
      {this.id,
      this.status,
      required this.studentId,
      required this.academicYearId,
      required this.sectionId,
      this.rollNumber,
      required this.startsOn})
      : super._();
  @override
  Enrollment rebuild(void Function(EnrollmentBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EnrollmentBuilder toBuilder() => EnrollmentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Enrollment &&
        id == other.id &&
        status == other.status &&
        studentId == other.studentId &&
        academicYearId == other.academicYearId &&
        sectionId == other.sectionId &&
        rollNumber == other.rollNumber &&
        startsOn == other.startsOn;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, studentId.hashCode);
    _$hash = $jc(_$hash, academicYearId.hashCode);
    _$hash = $jc(_$hash, sectionId.hashCode);
    _$hash = $jc(_$hash, rollNumber.hashCode);
    _$hash = $jc(_$hash, startsOn.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Enrollment')
          ..add('id', id)
          ..add('status', status)
          ..add('studentId', studentId)
          ..add('academicYearId', academicYearId)
          ..add('sectionId', sectionId)
          ..add('rollNumber', rollNumber)
          ..add('startsOn', startsOn))
        .toString();
  }
}

class EnrollmentBuilder
    implements Builder<Enrollment, EnrollmentBuilder>, EnrollmentCreateBuilder {
  _$Enrollment? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  String? _status;
  String? get status => _$this._status;
  set status(covariant String? status) => _$this._status = status;

  String? _studentId;
  String? get studentId => _$this._studentId;
  set studentId(covariant String? studentId) => _$this._studentId = studentId;

  String? _academicYearId;
  String? get academicYearId => _$this._academicYearId;
  set academicYearId(covariant String? academicYearId) =>
      _$this._academicYearId = academicYearId;

  String? _sectionId;
  String? get sectionId => _$this._sectionId;
  set sectionId(covariant String? sectionId) => _$this._sectionId = sectionId;

  String? _rollNumber;
  String? get rollNumber => _$this._rollNumber;
  set rollNumber(covariant String? rollNumber) =>
      _$this._rollNumber = rollNumber;

  Date? _startsOn;
  Date? get startsOn => _$this._startsOn;
  set startsOn(covariant Date? startsOn) => _$this._startsOn = startsOn;

  EnrollmentBuilder() {
    Enrollment._defaults(this);
  }

  EnrollmentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _status = $v.status;
      _studentId = $v.studentId;
      _academicYearId = $v.academicYearId;
      _sectionId = $v.sectionId;
      _rollNumber = $v.rollNumber;
      _startsOn = $v.startsOn;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant Enrollment other) {
    _$v = other as _$Enrollment;
  }

  @override
  void update(void Function(EnrollmentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Enrollment build() => _build();

  _$Enrollment _build() {
    final _$result = _$v ??
        _$Enrollment._(
          id: id,
          status: status,
          studentId: BuiltValueNullFieldError.checkNotNull(
              studentId, r'Enrollment', 'studentId'),
          academicYearId: BuiltValueNullFieldError.checkNotNull(
              academicYearId, r'Enrollment', 'academicYearId'),
          sectionId: BuiltValueNullFieldError.checkNotNull(
              sectionId, r'Enrollment', 'sectionId'),
          rollNumber: rollNumber,
          startsOn: BuiltValueNullFieldError.checkNotNull(
              startsOn, r'Enrollment', 'startsOn'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
