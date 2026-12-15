// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_summary.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AttendanceSummaryRiskStatusEnum _$attendanceSummaryRiskStatusEnum_OK =
    const AttendanceSummaryRiskStatusEnum._('OK');
const AttendanceSummaryRiskStatusEnum
    _$attendanceSummaryRiskStatusEnum_WARNING =
    const AttendanceSummaryRiskStatusEnum._('WARNING');
const AttendanceSummaryRiskStatusEnum
    _$attendanceSummaryRiskStatusEnum_CRITICAL =
    const AttendanceSummaryRiskStatusEnum._('CRITICAL');

AttendanceSummaryRiskStatusEnum _$attendanceSummaryRiskStatusEnumValueOf(
    String name) {
  switch (name) {
    case 'OK':
      return _$attendanceSummaryRiskStatusEnum_OK;
    case 'WARNING':
      return _$attendanceSummaryRiskStatusEnum_WARNING;
    case 'CRITICAL':
      return _$attendanceSummaryRiskStatusEnum_CRITICAL;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AttendanceSummaryRiskStatusEnum>
    _$attendanceSummaryRiskStatusEnumValues = BuiltSet<
        AttendanceSummaryRiskStatusEnum>(const <AttendanceSummaryRiskStatusEnum>[
  _$attendanceSummaryRiskStatusEnum_OK,
  _$attendanceSummaryRiskStatusEnum_WARNING,
  _$attendanceSummaryRiskStatusEnum_CRITICAL,
]);

Serializer<AttendanceSummaryRiskStatusEnum>
    _$attendanceSummaryRiskStatusEnumSerializer =
    _$AttendanceSummaryRiskStatusEnumSerializer();

class _$AttendanceSummaryRiskStatusEnumSerializer
    implements PrimitiveSerializer<AttendanceSummaryRiskStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'OK': 'OK',
    'WARNING': 'WARNING',
    'CRITICAL': 'CRITICAL',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'OK': 'OK',
    'WARNING': 'WARNING',
    'CRITICAL': 'CRITICAL',
  };

  @override
  final Iterable<Type> types = const <Type>[AttendanceSummaryRiskStatusEnum];
  @override
  final String wireName = 'AttendanceSummaryRiskStatusEnum';

  @override
  Object serialize(
          Serializers serializers, AttendanceSummaryRiskStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AttendanceSummaryRiskStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AttendanceSummaryRiskStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AttendanceSummary extends AttendanceSummary {
  @override
  final String? studentId;
  @override
  final int? workingDays;
  @override
  final int? presentDays;
  @override
  final int? absentDays;
  @override
  final int? excusedDays;
  @override
  final num? percentage;
  @override
  final num? threshold;
  @override
  final AttendanceSummaryRiskStatusEnum? riskStatus;

  factory _$AttendanceSummary(
          [void Function(AttendanceSummaryBuilder)? updates]) =>
      (AttendanceSummaryBuilder()..update(updates))._build();

  _$AttendanceSummary._(
      {this.studentId,
      this.workingDays,
      this.presentDays,
      this.absentDays,
      this.excusedDays,
      this.percentage,
      this.threshold,
      this.riskStatus})
      : super._();
  @override
  AttendanceSummary rebuild(void Function(AttendanceSummaryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttendanceSummaryBuilder toBuilder() =>
      AttendanceSummaryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttendanceSummary &&
        studentId == other.studentId &&
        workingDays == other.workingDays &&
        presentDays == other.presentDays &&
        absentDays == other.absentDays &&
        excusedDays == other.excusedDays &&
        percentage == other.percentage &&
        threshold == other.threshold &&
        riskStatus == other.riskStatus;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, studentId.hashCode);
    _$hash = $jc(_$hash, workingDays.hashCode);
    _$hash = $jc(_$hash, presentDays.hashCode);
    _$hash = $jc(_$hash, absentDays.hashCode);
    _$hash = $jc(_$hash, excusedDays.hashCode);
    _$hash = $jc(_$hash, percentage.hashCode);
    _$hash = $jc(_$hash, threshold.hashCode);
    _$hash = $jc(_$hash, riskStatus.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AttendanceSummary')
          ..add('studentId', studentId)
          ..add('workingDays', workingDays)
          ..add('presentDays', presentDays)
          ..add('absentDays', absentDays)
          ..add('excusedDays', excusedDays)
          ..add('percentage', percentage)
          ..add('threshold', threshold)
          ..add('riskStatus', riskStatus))
        .toString();
  }
}

class AttendanceSummaryBuilder
    implements Builder<AttendanceSummary, AttendanceSummaryBuilder> {
  _$AttendanceSummary? _$v;

  String? _studentId;
  String? get studentId => _$this._studentId;
  set studentId(String? studentId) => _$this._studentId = studentId;

  int? _workingDays;
  int? get workingDays => _$this._workingDays;
  set workingDays(int? workingDays) => _$this._workingDays = workingDays;

  int? _presentDays;
  int? get presentDays => _$this._presentDays;
  set presentDays(int? presentDays) => _$this._presentDays = presentDays;

  int? _absentDays;
  int? get absentDays => _$this._absentDays;
  set absentDays(int? absentDays) => _$this._absentDays = absentDays;

  int? _excusedDays;
  int? get excusedDays => _$this._excusedDays;
  set excusedDays(int? excusedDays) => _$this._excusedDays = excusedDays;

  num? _percentage;
  num? get percentage => _$this._percentage;
  set percentage(num? percentage) => _$this._percentage = percentage;

  num? _threshold;
  num? get threshold => _$this._threshold;
  set threshold(num? threshold) => _$this._threshold = threshold;

  AttendanceSummaryRiskStatusEnum? _riskStatus;
  AttendanceSummaryRiskStatusEnum? get riskStatus => _$this._riskStatus;
  set riskStatus(AttendanceSummaryRiskStatusEnum? riskStatus) =>
      _$this._riskStatus = riskStatus;

  AttendanceSummaryBuilder() {
    AttendanceSummary._defaults(this);
  }

  AttendanceSummaryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _studentId = $v.studentId;
      _workingDays = $v.workingDays;
      _presentDays = $v.presentDays;
      _absentDays = $v.absentDays;
      _excusedDays = $v.excusedDays;
      _percentage = $v.percentage;
      _threshold = $v.threshold;
      _riskStatus = $v.riskStatus;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AttendanceSummary other) {
    _$v = other as _$AttendanceSummary;
  }

  @override
  void update(void Function(AttendanceSummaryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttendanceSummary build() => _build();

  _$AttendanceSummary _build() {
    final _$result = _$v ??
        _$AttendanceSummary._(
          studentId: studentId,
          workingDays: workingDays,
          presentDays: presentDays,
          absentDays: absentDays,
          excusedDays: excusedDays,
          percentage: percentage,
          threshold: threshold,
          riskStatus: riskStatus,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
