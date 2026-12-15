// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_session.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AttendanceSessionStatusEnum _$attendanceSessionStatusEnum_DRAFT =
    const AttendanceSessionStatusEnum._('DRAFT');
const AttendanceSessionStatusEnum _$attendanceSessionStatusEnum_FINALIZED =
    const AttendanceSessionStatusEnum._('FINALIZED');
const AttendanceSessionStatusEnum _$attendanceSessionStatusEnum_REOPENED =
    const AttendanceSessionStatusEnum._('REOPENED');

AttendanceSessionStatusEnum _$attendanceSessionStatusEnumValueOf(String name) {
  switch (name) {
    case 'DRAFT':
      return _$attendanceSessionStatusEnum_DRAFT;
    case 'FINALIZED':
      return _$attendanceSessionStatusEnum_FINALIZED;
    case 'REOPENED':
      return _$attendanceSessionStatusEnum_REOPENED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AttendanceSessionStatusEnum>
    _$attendanceSessionStatusEnumValues =
    BuiltSet<AttendanceSessionStatusEnum>(const <AttendanceSessionStatusEnum>[
  _$attendanceSessionStatusEnum_DRAFT,
  _$attendanceSessionStatusEnum_FINALIZED,
  _$attendanceSessionStatusEnum_REOPENED,
]);

Serializer<AttendanceSessionStatusEnum>
    _$attendanceSessionStatusEnumSerializer =
    _$AttendanceSessionStatusEnumSerializer();

class _$AttendanceSessionStatusEnumSerializer
    implements PrimitiveSerializer<AttendanceSessionStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'DRAFT': 'DRAFT',
    'FINALIZED': 'FINALIZED',
    'REOPENED': 'REOPENED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'DRAFT': 'DRAFT',
    'FINALIZED': 'FINALIZED',
    'REOPENED': 'REOPENED',
  };

  @override
  final Iterable<Type> types = const <Type>[AttendanceSessionStatusEnum];
  @override
  final String wireName = 'AttendanceSessionStatusEnum';

  @override
  Object serialize(Serializers serializers, AttendanceSessionStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AttendanceSessionStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AttendanceSessionStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AttendanceSession extends AttendanceSession {
  @override
  final DateTime? finalizedAt;
  @override
  final int? presentCount;
  @override
  final int totalStudents;
  @override
  final String id;
  @override
  final int? absentCount;
  @override
  final AttendanceSessionStatusEnum status;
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

  factory _$AttendanceSession(
          [void Function(AttendanceSessionBuilder)? updates]) =>
      (AttendanceSessionBuilder()..update(updates))._build();

  _$AttendanceSession._(
      {this.finalizedAt,
      this.presentCount,
      required this.totalStudents,
      required this.id,
      this.absentCount,
      required this.status,
      required this.academicYearId,
      required this.sectionId,
      this.teachingAssignmentId,
      required this.attendanceDate,
      required this.periodLabel})
      : super._();
  @override
  AttendanceSession rebuild(void Function(AttendanceSessionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttendanceSessionBuilder toBuilder() =>
      AttendanceSessionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttendanceSession &&
        finalizedAt == other.finalizedAt &&
        presentCount == other.presentCount &&
        totalStudents == other.totalStudents &&
        id == other.id &&
        absentCount == other.absentCount &&
        status == other.status &&
        academicYearId == other.academicYearId &&
        sectionId == other.sectionId &&
        teachingAssignmentId == other.teachingAssignmentId &&
        attendanceDate == other.attendanceDate &&
        periodLabel == other.periodLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, finalizedAt.hashCode);
    _$hash = $jc(_$hash, presentCount.hashCode);
    _$hash = $jc(_$hash, totalStudents.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, absentCount.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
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
    return (newBuiltValueToStringHelper(r'AttendanceSession')
          ..add('finalizedAt', finalizedAt)
          ..add('presentCount', presentCount)
          ..add('totalStudents', totalStudents)
          ..add('id', id)
          ..add('absentCount', absentCount)
          ..add('status', status)
          ..add('academicYearId', academicYearId)
          ..add('sectionId', sectionId)
          ..add('teachingAssignmentId', teachingAssignmentId)
          ..add('attendanceDate', attendanceDate)
          ..add('periodLabel', periodLabel))
        .toString();
  }
}

class AttendanceSessionBuilder
    implements
        Builder<AttendanceSession, AttendanceSessionBuilder>,
        AttendanceSessionCreateBuilder {
  _$AttendanceSession? _$v;

  DateTime? _finalizedAt;
  DateTime? get finalizedAt => _$this._finalizedAt;
  set finalizedAt(covariant DateTime? finalizedAt) =>
      _$this._finalizedAt = finalizedAt;

  int? _presentCount;
  int? get presentCount => _$this._presentCount;
  set presentCount(covariant int? presentCount) =>
      _$this._presentCount = presentCount;

  int? _totalStudents;
  int? get totalStudents => _$this._totalStudents;
  set totalStudents(covariant int? totalStudents) =>
      _$this._totalStudents = totalStudents;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  int? _absentCount;
  int? get absentCount => _$this._absentCount;
  set absentCount(covariant int? absentCount) =>
      _$this._absentCount = absentCount;

  AttendanceSessionStatusEnum? _status;
  AttendanceSessionStatusEnum? get status => _$this._status;
  set status(covariant AttendanceSessionStatusEnum? status) =>
      _$this._status = status;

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

  AttendanceSessionBuilder() {
    AttendanceSession._defaults(this);
  }

  AttendanceSessionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _finalizedAt = $v.finalizedAt;
      _presentCount = $v.presentCount;
      _totalStudents = $v.totalStudents;
      _id = $v.id;
      _absentCount = $v.absentCount;
      _status = $v.status;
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
  void replace(covariant AttendanceSession other) {
    _$v = other as _$AttendanceSession;
  }

  @override
  void update(void Function(AttendanceSessionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttendanceSession build() => _build();

  _$AttendanceSession _build() {
    final _$result = _$v ??
        _$AttendanceSession._(
          finalizedAt: finalizedAt,
          presentCount: presentCount,
          totalStudents: BuiltValueNullFieldError.checkNotNull(
              totalStudents, r'AttendanceSession', 'totalStudents'),
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AttendanceSession', 'id'),
          absentCount: absentCount,
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'AttendanceSession', 'status'),
          academicYearId: BuiltValueNullFieldError.checkNotNull(
              academicYearId, r'AttendanceSession', 'academicYearId'),
          sectionId: BuiltValueNullFieldError.checkNotNull(
              sectionId, r'AttendanceSession', 'sectionId'),
          teachingAssignmentId: teachingAssignmentId,
          attendanceDate: BuiltValueNullFieldError.checkNotNull(
              attendanceDate, r'AttendanceSession', 'attendanceDate'),
          periodLabel: BuiltValueNullFieldError.checkNotNull(
              periodLabel, r'AttendanceSession', 'periodLabel'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
