// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_bulk_upsert_records_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AttendanceBulkUpsertRecordsInnerStatusEnum
    _$attendanceBulkUpsertRecordsInnerStatusEnum_PRESENT =
    const AttendanceBulkUpsertRecordsInnerStatusEnum._('PRESENT');
const AttendanceBulkUpsertRecordsInnerStatusEnum
    _$attendanceBulkUpsertRecordsInnerStatusEnum_ABSENT =
    const AttendanceBulkUpsertRecordsInnerStatusEnum._('ABSENT');
const AttendanceBulkUpsertRecordsInnerStatusEnum
    _$attendanceBulkUpsertRecordsInnerStatusEnum_LATE =
    const AttendanceBulkUpsertRecordsInnerStatusEnum._('LATE');
const AttendanceBulkUpsertRecordsInnerStatusEnum
    _$attendanceBulkUpsertRecordsInnerStatusEnum_EXCUSED =
    const AttendanceBulkUpsertRecordsInnerStatusEnum._('EXCUSED');

AttendanceBulkUpsertRecordsInnerStatusEnum
    _$attendanceBulkUpsertRecordsInnerStatusEnumValueOf(String name) {
  switch (name) {
    case 'PRESENT':
      return _$attendanceBulkUpsertRecordsInnerStatusEnum_PRESENT;
    case 'ABSENT':
      return _$attendanceBulkUpsertRecordsInnerStatusEnum_ABSENT;
    case 'LATE':
      return _$attendanceBulkUpsertRecordsInnerStatusEnum_LATE;
    case 'EXCUSED':
      return _$attendanceBulkUpsertRecordsInnerStatusEnum_EXCUSED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AttendanceBulkUpsertRecordsInnerStatusEnum>
    _$attendanceBulkUpsertRecordsInnerStatusEnumValues = BuiltSet<
        AttendanceBulkUpsertRecordsInnerStatusEnum>(const <AttendanceBulkUpsertRecordsInnerStatusEnum>[
  _$attendanceBulkUpsertRecordsInnerStatusEnum_PRESENT,
  _$attendanceBulkUpsertRecordsInnerStatusEnum_ABSENT,
  _$attendanceBulkUpsertRecordsInnerStatusEnum_LATE,
  _$attendanceBulkUpsertRecordsInnerStatusEnum_EXCUSED,
]);

Serializer<AttendanceBulkUpsertRecordsInnerStatusEnum>
    _$attendanceBulkUpsertRecordsInnerStatusEnumSerializer =
    _$AttendanceBulkUpsertRecordsInnerStatusEnumSerializer();

class _$AttendanceBulkUpsertRecordsInnerStatusEnumSerializer
    implements PrimitiveSerializer<AttendanceBulkUpsertRecordsInnerStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PRESENT': 'PRESENT',
    'ABSENT': 'ABSENT',
    'LATE': 'LATE',
    'EXCUSED': 'EXCUSED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PRESENT': 'PRESENT',
    'ABSENT': 'ABSENT',
    'LATE': 'LATE',
    'EXCUSED': 'EXCUSED',
  };

  @override
  final Iterable<Type> types = const <Type>[
    AttendanceBulkUpsertRecordsInnerStatusEnum
  ];
  @override
  final String wireName = 'AttendanceBulkUpsertRecordsInnerStatusEnum';

  @override
  Object serialize(Serializers serializers,
          AttendanceBulkUpsertRecordsInnerStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AttendanceBulkUpsertRecordsInnerStatusEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AttendanceBulkUpsertRecordsInnerStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AttendanceBulkUpsertRecordsInner
    extends AttendanceBulkUpsertRecordsInner {
  @override
  final String studentId;
  @override
  final AttendanceBulkUpsertRecordsInnerStatusEnum status;
  @override
  final String? note;

  factory _$AttendanceBulkUpsertRecordsInner(
          [void Function(AttendanceBulkUpsertRecordsInnerBuilder)? updates]) =>
      (AttendanceBulkUpsertRecordsInnerBuilder()..update(updates))._build();

  _$AttendanceBulkUpsertRecordsInner._(
      {required this.studentId, required this.status, this.note})
      : super._();
  @override
  AttendanceBulkUpsertRecordsInner rebuild(
          void Function(AttendanceBulkUpsertRecordsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttendanceBulkUpsertRecordsInnerBuilder toBuilder() =>
      AttendanceBulkUpsertRecordsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttendanceBulkUpsertRecordsInner &&
        studentId == other.studentId &&
        status == other.status &&
        note == other.note;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, studentId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AttendanceBulkUpsertRecordsInner')
          ..add('studentId', studentId)
          ..add('status', status)
          ..add('note', note))
        .toString();
  }
}

class AttendanceBulkUpsertRecordsInnerBuilder
    implements
        Builder<AttendanceBulkUpsertRecordsInner,
            AttendanceBulkUpsertRecordsInnerBuilder> {
  _$AttendanceBulkUpsertRecordsInner? _$v;

  String? _studentId;
  String? get studentId => _$this._studentId;
  set studentId(String? studentId) => _$this._studentId = studentId;

  AttendanceBulkUpsertRecordsInnerStatusEnum? _status;
  AttendanceBulkUpsertRecordsInnerStatusEnum? get status => _$this._status;
  set status(AttendanceBulkUpsertRecordsInnerStatusEnum? status) =>
      _$this._status = status;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  AttendanceBulkUpsertRecordsInnerBuilder() {
    AttendanceBulkUpsertRecordsInner._defaults(this);
  }

  AttendanceBulkUpsertRecordsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _studentId = $v.studentId;
      _status = $v.status;
      _note = $v.note;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AttendanceBulkUpsertRecordsInner other) {
    _$v = other as _$AttendanceBulkUpsertRecordsInner;
  }

  @override
  void update(void Function(AttendanceBulkUpsertRecordsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttendanceBulkUpsertRecordsInner build() => _build();

  _$AttendanceBulkUpsertRecordsInner _build() {
    final _$result = _$v ??
        _$AttendanceBulkUpsertRecordsInner._(
          studentId: BuiltValueNullFieldError.checkNotNull(
              studentId, r'AttendanceBulkUpsertRecordsInner', 'studentId'),
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'AttendanceBulkUpsertRecordsInner', 'status'),
          note: note,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
