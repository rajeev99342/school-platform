// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const StudentPatchStatusEnum _$studentPatchStatusEnum_ACTIVE =
    const StudentPatchStatusEnum._('ACTIVE');
const StudentPatchStatusEnum _$studentPatchStatusEnum_INACTIVE =
    const StudentPatchStatusEnum._('INACTIVE');
const StudentPatchStatusEnum _$studentPatchStatusEnum_TRANSFERRED =
    const StudentPatchStatusEnum._('TRANSFERRED');
const StudentPatchStatusEnum _$studentPatchStatusEnum_ALUMNI =
    const StudentPatchStatusEnum._('ALUMNI');

StudentPatchStatusEnum _$studentPatchStatusEnumValueOf(String name) {
  switch (name) {
    case 'ACTIVE':
      return _$studentPatchStatusEnum_ACTIVE;
    case 'INACTIVE':
      return _$studentPatchStatusEnum_INACTIVE;
    case 'TRANSFERRED':
      return _$studentPatchStatusEnum_TRANSFERRED;
    case 'ALUMNI':
      return _$studentPatchStatusEnum_ALUMNI;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<StudentPatchStatusEnum> _$studentPatchStatusEnumValues =
    BuiltSet<StudentPatchStatusEnum>(const <StudentPatchStatusEnum>[
  _$studentPatchStatusEnum_ACTIVE,
  _$studentPatchStatusEnum_INACTIVE,
  _$studentPatchStatusEnum_TRANSFERRED,
  _$studentPatchStatusEnum_ALUMNI,
]);

Serializer<StudentPatchStatusEnum> _$studentPatchStatusEnumSerializer =
    _$StudentPatchStatusEnumSerializer();

class _$StudentPatchStatusEnumSerializer
    implements PrimitiveSerializer<StudentPatchStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ACTIVE': 'ACTIVE',
    'INACTIVE': 'INACTIVE',
    'TRANSFERRED': 'TRANSFERRED',
    'ALUMNI': 'ALUMNI',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ACTIVE': 'ACTIVE',
    'INACTIVE': 'INACTIVE',
    'TRANSFERRED': 'TRANSFERRED',
    'ALUMNI': 'ALUMNI',
  };

  @override
  final Iterable<Type> types = const <Type>[StudentPatchStatusEnum];
  @override
  final String wireName = 'StudentPatchStatusEnum';

  @override
  Object serialize(Serializers serializers, StudentPatchStatusEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  StudentPatchStatusEnum deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      StudentPatchStatusEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$StudentPatch extends StudentPatch {
  @override
  final String? firstName;
  @override
  final String? middleName;
  @override
  final String? lastName;
  @override
  final Date? dateOfBirth;
  @override
  final StudentPatchStatusEnum? status;

  factory _$StudentPatch([void Function(StudentPatchBuilder)? updates]) =>
      (StudentPatchBuilder()..update(updates))._build();

  _$StudentPatch._(
      {this.firstName,
      this.middleName,
      this.lastName,
      this.dateOfBirth,
      this.status})
      : super._();
  @override
  StudentPatch rebuild(void Function(StudentPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StudentPatchBuilder toBuilder() => StudentPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StudentPatch &&
        firstName == other.firstName &&
        middleName == other.middleName &&
        lastName == other.lastName &&
        dateOfBirth == other.dateOfBirth &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, firstName.hashCode);
    _$hash = $jc(_$hash, middleName.hashCode);
    _$hash = $jc(_$hash, lastName.hashCode);
    _$hash = $jc(_$hash, dateOfBirth.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StudentPatch')
          ..add('firstName', firstName)
          ..add('middleName', middleName)
          ..add('lastName', lastName)
          ..add('dateOfBirth', dateOfBirth)
          ..add('status', status))
        .toString();
  }
}

class StudentPatchBuilder
    implements Builder<StudentPatch, StudentPatchBuilder> {
  _$StudentPatch? _$v;

  String? _firstName;
  String? get firstName => _$this._firstName;
  set firstName(String? firstName) => _$this._firstName = firstName;

  String? _middleName;
  String? get middleName => _$this._middleName;
  set middleName(String? middleName) => _$this._middleName = middleName;

  String? _lastName;
  String? get lastName => _$this._lastName;
  set lastName(String? lastName) => _$this._lastName = lastName;

  Date? _dateOfBirth;
  Date? get dateOfBirth => _$this._dateOfBirth;
  set dateOfBirth(Date? dateOfBirth) => _$this._dateOfBirth = dateOfBirth;

  StudentPatchStatusEnum? _status;
  StudentPatchStatusEnum? get status => _$this._status;
  set status(StudentPatchStatusEnum? status) => _$this._status = status;

  StudentPatchBuilder() {
    StudentPatch._defaults(this);
  }

  StudentPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _firstName = $v.firstName;
      _middleName = $v.middleName;
      _lastName = $v.lastName;
      _dateOfBirth = $v.dateOfBirth;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StudentPatch other) {
    _$v = other as _$StudentPatch;
  }

  @override
  void update(void Function(StudentPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StudentPatch build() => _build();

  _$StudentPatch _build() {
    final _$result = _$v ??
        _$StudentPatch._(
          firstName: firstName,
          middleName: middleName,
          lastName: lastName,
          dateOfBirth: dateOfBirth,
          status: status,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
