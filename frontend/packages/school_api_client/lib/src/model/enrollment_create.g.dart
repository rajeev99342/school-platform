// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enrollment_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class EnrollmentCreateBuilder {
  void replace(EnrollmentCreate other);
  void update(void Function(EnrollmentCreateBuilder) updates);
  int? get studentId;
  set studentId(int? studentId);

  int? get academicYearId;
  set academicYearId(int? academicYearId);

  int? get sectionId;
  set sectionId(int? sectionId);

  String? get rollNumber;
  set rollNumber(String? rollNumber);

  Date? get startsOn;
  set startsOn(Date? startsOn);
}

class _$$EnrollmentCreate extends $EnrollmentCreate {
  @override
  final int studentId;
  @override
  final int academicYearId;
  @override
  final int sectionId;
  @override
  final String? rollNumber;
  @override
  final Date startsOn;

  factory _$$EnrollmentCreate(
          [void Function($EnrollmentCreateBuilder)? updates]) =>
      ($EnrollmentCreateBuilder()..update(updates))._build();

  _$$EnrollmentCreate._(
      {required this.studentId,
      required this.academicYearId,
      required this.sectionId,
      this.rollNumber,
      required this.startsOn})
      : super._();
  @override
  $EnrollmentCreate rebuild(void Function($EnrollmentCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $EnrollmentCreateBuilder toBuilder() =>
      $EnrollmentCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $EnrollmentCreate &&
        studentId == other.studentId &&
        academicYearId == other.academicYearId &&
        sectionId == other.sectionId &&
        rollNumber == other.rollNumber &&
        startsOn == other.startsOn;
  }

  @override
  int get hashCode {
    var _$hash = 0;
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
    return (newBuiltValueToStringHelper(r'$EnrollmentCreate')
          ..add('studentId', studentId)
          ..add('academicYearId', academicYearId)
          ..add('sectionId', sectionId)
          ..add('rollNumber', rollNumber)
          ..add('startsOn', startsOn))
        .toString();
  }
}

class $EnrollmentCreateBuilder
    implements
        Builder<$EnrollmentCreate, $EnrollmentCreateBuilder>,
        EnrollmentCreateBuilder {
  _$$EnrollmentCreate? _$v;

  int? _studentId;
  int? get studentId => _$this._studentId;
  set studentId(covariant int? studentId) => _$this._studentId = studentId;

  int? _academicYearId;
  int? get academicYearId => _$this._academicYearId;
  set academicYearId(covariant int? academicYearId) =>
      _$this._academicYearId = academicYearId;

  int? _sectionId;
  int? get sectionId => _$this._sectionId;
  set sectionId(covariant int? sectionId) => _$this._sectionId = sectionId;

  String? _rollNumber;
  String? get rollNumber => _$this._rollNumber;
  set rollNumber(covariant String? rollNumber) =>
      _$this._rollNumber = rollNumber;

  Date? _startsOn;
  Date? get startsOn => _$this._startsOn;
  set startsOn(covariant Date? startsOn) => _$this._startsOn = startsOn;

  $EnrollmentCreateBuilder() {
    $EnrollmentCreate._defaults(this);
  }

  $EnrollmentCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
  void replace(covariant $EnrollmentCreate other) {
    _$v = other as _$$EnrollmentCreate;
  }

  @override
  void update(void Function($EnrollmentCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $EnrollmentCreate build() => _build();

  _$$EnrollmentCreate _build() {
    final _$result = _$v ??
        _$$EnrollmentCreate._(
          studentId: BuiltValueNullFieldError.checkNotNull(
              studentId, r'$EnrollmentCreate', 'studentId'),
          academicYearId: BuiltValueNullFieldError.checkNotNull(
              academicYearId, r'$EnrollmentCreate', 'academicYearId'),
          sectionId: BuiltValueNullFieldError.checkNotNull(
              sectionId, r'$EnrollmentCreate', 'sectionId'),
          rollNumber: rollNumber,
          startsOn: BuiltValueNullFieldError.checkNotNull(
              startsOn, r'$EnrollmentCreate', 'startsOn'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
