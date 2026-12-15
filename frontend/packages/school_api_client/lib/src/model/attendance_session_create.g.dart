// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_session_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class AttendanceSessionCreateBuilder {
  void replace(AttendanceSessionCreate other);
  void update(void Function(AttendanceSessionCreateBuilder) updates);
  String? get academicYearId;
  set academicYearId(String? academicYearId);

  String? get sectionId;
  set sectionId(String? sectionId);

  String? get teachingAssignmentId;
  set teachingAssignmentId(String? teachingAssignmentId);

  Date? get attendanceDate;
  set attendanceDate(Date? attendanceDate);

  String? get periodLabel;
  set periodLabel(String? periodLabel);
}

class _$$AttendanceSessionCreate extends $AttendanceSessionCreate {
  @override
  final String academicYearId;
  @override
  final String sectionId;
  @override
  final String? teachingAssignmentId;
  @override
  final Date attendanceDate;
  @override
  final String periodLabel;

  factory _$$AttendanceSessionCreate(
          [void Function($AttendanceSessionCreateBuilder)? updates]) =>
      ($AttendanceSessionCreateBuilder()..update(updates))._build();

  _$$AttendanceSessionCreate._(
      {required this.academicYearId,
      required this.sectionId,
      this.teachingAssignmentId,
      required this.attendanceDate,
      required this.periodLabel})
      : super._();
  @override
  $AttendanceSessionCreate rebuild(
          void Function($AttendanceSessionCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $AttendanceSessionCreateBuilder toBuilder() =>
      $AttendanceSessionCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $AttendanceSessionCreate &&
        academicYearId == other.academicYearId &&
        sectionId == other.sectionId &&
        teachingAssignmentId == other.teachingAssignmentId &&
        attendanceDate == other.attendanceDate &&
        periodLabel == other.periodLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, academicYearId.hashCode);
    _$hash = $jc(_$hash, sectionId.hashCode);
    _$hash = $jc(_$hash, teachingAssignmentId.hashCode);
    _$hash = $jc(_$hash, attendanceDate.hashCode);
    _$hash = $jc(_$hash, periodLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$AttendanceSessionCreate')
          ..add('academicYearId', academicYearId)
          ..add('sectionId', sectionId)
          ..add('teachingAssignmentId', teachingAssignmentId)
          ..add('attendanceDate', attendanceDate)
          ..add('periodLabel', periodLabel))
        .toString();
  }
}

class $AttendanceSessionCreateBuilder
    implements
        Builder<$AttendanceSessionCreate, $AttendanceSessionCreateBuilder>,
        AttendanceSessionCreateBuilder {
  _$$AttendanceSessionCreate? _$v;

  String? _academicYearId;
  String? get academicYearId => _$this._academicYearId;
  set academicYearId(covariant String? academicYearId) =>
      _$this._academicYearId = academicYearId;

  String? _sectionId;
  String? get sectionId => _$this._sectionId;
  set sectionId(covariant String? sectionId) => _$this._sectionId = sectionId;

  String? _teachingAssignmentId;
  String? get teachingAssignmentId => _$this._teachingAssignmentId;
  set teachingAssignmentId(covariant String? teachingAssignmentId) =>
      _$this._teachingAssignmentId = teachingAssignmentId;

  Date? _attendanceDate;
  Date? get attendanceDate => _$this._attendanceDate;
  set attendanceDate(covariant Date? attendanceDate) =>
      _$this._attendanceDate = attendanceDate;

  String? _periodLabel;
  String? get periodLabel => _$this._periodLabel;
  set periodLabel(covariant String? periodLabel) =>
      _$this._periodLabel = periodLabel;

  $AttendanceSessionCreateBuilder() {
    $AttendanceSessionCreate._defaults(this);
  }

  $AttendanceSessionCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _academicYearId = $v.academicYearId;
      _sectionId = $v.sectionId;
      _teachingAssignmentId = $v.teachingAssignmentId;
      _attendanceDate = $v.attendanceDate;
      _periodLabel = $v.periodLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $AttendanceSessionCreate other) {
    _$v = other as _$$AttendanceSessionCreate;
  }

  @override
  void update(void Function($AttendanceSessionCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $AttendanceSessionCreate build() => _build();

  _$$AttendanceSessionCreate _build() {
    final _$result = _$v ??
        _$$AttendanceSessionCreate._(
          academicYearId: BuiltValueNullFieldError.checkNotNull(
              academicYearId, r'$AttendanceSessionCreate', 'academicYearId'),
          sectionId: BuiltValueNullFieldError.checkNotNull(
              sectionId, r'$AttendanceSessionCreate', 'sectionId'),
          teachingAssignmentId: teachingAssignmentId,
          attendanceDate: BuiltValueNullFieldError.checkNotNull(
              attendanceDate, r'$AttendanceSessionCreate', 'attendanceDate'),
          periodLabel: BuiltValueNullFieldError.checkNotNull(
              periodLabel, r'$AttendanceSessionCreate', 'periodLabel'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
