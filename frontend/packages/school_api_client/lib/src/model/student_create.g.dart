// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class StudentCreateBuilder {
  void replace(StudentCreate other);
  void update(void Function(StudentCreateBuilder) updates);
  String? get campusId;
  set campusId(String? campusId);

  String? get admissionNumber;
  set admissionNumber(String? admissionNumber);

  String? get firstName;
  set firstName(String? firstName);

  String? get middleName;
  set middleName(String? middleName);

  String? get lastName;
  set lastName(String? lastName);

  Date? get dateOfBirth;
  set dateOfBirth(Date? dateOfBirth);

  String? get gender;
  set gender(String? gender);

  Date? get admissionDate;
  set admissionDate(Date? admissionDate);

  String? get sectionId;
  set sectionId(String? sectionId);

  String? get academicYearId;
  set academicYearId(String? academicYearId);

  ListBuilder<String> get guardianIds;
  set guardianIds(ListBuilder<String>? guardianIds);
}

class _$$StudentCreate extends $StudentCreate {
  @override
  final String campusId;
  @override
  final String admissionNumber;
  @override
  final String firstName;
  @override
  final String? middleName;
  @override
  final String? lastName;
  @override
  final Date? dateOfBirth;
  @override
  final String? gender;
  @override
  final Date admissionDate;
  @override
  final String? sectionId;
  @override
  final String? academicYearId;
  @override
  final BuiltList<String>? guardianIds;

  factory _$$StudentCreate([void Function($StudentCreateBuilder)? updates]) =>
      ($StudentCreateBuilder()..update(updates))._build();

  _$$StudentCreate._(
      {required this.campusId,
      required this.admissionNumber,
      required this.firstName,
      this.middleName,
      this.lastName,
      this.dateOfBirth,
      this.gender,
      required this.admissionDate,
      this.sectionId,
      this.academicYearId,
      this.guardianIds})
      : super._();
  @override
  $StudentCreate rebuild(void Function($StudentCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $StudentCreateBuilder toBuilder() => $StudentCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $StudentCreate &&
        campusId == other.campusId &&
        admissionNumber == other.admissionNumber &&
        firstName == other.firstName &&
        middleName == other.middleName &&
        lastName == other.lastName &&
        dateOfBirth == other.dateOfBirth &&
        gender == other.gender &&
        admissionDate == other.admissionDate &&
        sectionId == other.sectionId &&
        academicYearId == other.academicYearId &&
        guardianIds == other.guardianIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, campusId.hashCode);
    _$hash = $jc(_$hash, admissionNumber.hashCode);
    _$hash = $jc(_$hash, firstName.hashCode);
    _$hash = $jc(_$hash, middleName.hashCode);
    _$hash = $jc(_$hash, lastName.hashCode);
    _$hash = $jc(_$hash, dateOfBirth.hashCode);
    _$hash = $jc(_$hash, gender.hashCode);
    _$hash = $jc(_$hash, admissionDate.hashCode);
    _$hash = $jc(_$hash, sectionId.hashCode);
    _$hash = $jc(_$hash, academicYearId.hashCode);
    _$hash = $jc(_$hash, guardianIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$StudentCreate')
          ..add('campusId', campusId)
          ..add('admissionNumber', admissionNumber)
          ..add('firstName', firstName)
          ..add('middleName', middleName)
          ..add('lastName', lastName)
          ..add('dateOfBirth', dateOfBirth)
          ..add('gender', gender)
          ..add('admissionDate', admissionDate)
          ..add('sectionId', sectionId)
          ..add('academicYearId', academicYearId)
          ..add('guardianIds', guardianIds))
        .toString();
  }
}

class $StudentCreateBuilder
    implements
        Builder<$StudentCreate, $StudentCreateBuilder>,
        StudentCreateBuilder {
  _$$StudentCreate? _$v;

  String? _campusId;
  String? get campusId => _$this._campusId;
  set campusId(covariant String? campusId) => _$this._campusId = campusId;

  String? _admissionNumber;
  String? get admissionNumber => _$this._admissionNumber;
  set admissionNumber(covariant String? admissionNumber) =>
      _$this._admissionNumber = admissionNumber;

  String? _firstName;
  String? get firstName => _$this._firstName;
  set firstName(covariant String? firstName) => _$this._firstName = firstName;

  String? _middleName;
  String? get middleName => _$this._middleName;
  set middleName(covariant String? middleName) =>
      _$this._middleName = middleName;

  String? _lastName;
  String? get lastName => _$this._lastName;
  set lastName(covariant String? lastName) => _$this._lastName = lastName;

  Date? _dateOfBirth;
  Date? get dateOfBirth => _$this._dateOfBirth;
  set dateOfBirth(covariant Date? dateOfBirth) =>
      _$this._dateOfBirth = dateOfBirth;

  String? _gender;
  String? get gender => _$this._gender;
  set gender(covariant String? gender) => _$this._gender = gender;

  Date? _admissionDate;
  Date? get admissionDate => _$this._admissionDate;
  set admissionDate(covariant Date? admissionDate) =>
      _$this._admissionDate = admissionDate;

  String? _sectionId;
  String? get sectionId => _$this._sectionId;
  set sectionId(covariant String? sectionId) => _$this._sectionId = sectionId;

  String? _academicYearId;
  String? get academicYearId => _$this._academicYearId;
  set academicYearId(covariant String? academicYearId) =>
      _$this._academicYearId = academicYearId;

  ListBuilder<String>? _guardianIds;
  ListBuilder<String> get guardianIds =>
      _$this._guardianIds ??= ListBuilder<String>();
  set guardianIds(covariant ListBuilder<String>? guardianIds) =>
      _$this._guardianIds = guardianIds;

  $StudentCreateBuilder() {
    $StudentCreate._defaults(this);
  }

  $StudentCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _campusId = $v.campusId;
      _admissionNumber = $v.admissionNumber;
      _firstName = $v.firstName;
      _middleName = $v.middleName;
      _lastName = $v.lastName;
      _dateOfBirth = $v.dateOfBirth;
      _gender = $v.gender;
      _admissionDate = $v.admissionDate;
      _sectionId = $v.sectionId;
      _academicYearId = $v.academicYearId;
      _guardianIds = $v.guardianIds?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $StudentCreate other) {
    _$v = other as _$$StudentCreate;
  }

  @override
  void update(void Function($StudentCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $StudentCreate build() => _build();

  _$$StudentCreate _build() {
    _$$StudentCreate _$result;
    try {
      _$result = _$v ??
          _$$StudentCreate._(
            campusId: BuiltValueNullFieldError.checkNotNull(
                campusId, r'$StudentCreate', 'campusId'),
            admissionNumber: BuiltValueNullFieldError.checkNotNull(
                admissionNumber, r'$StudentCreate', 'admissionNumber'),
            firstName: BuiltValueNullFieldError.checkNotNull(
                firstName, r'$StudentCreate', 'firstName'),
            middleName: middleName,
            lastName: lastName,
            dateOfBirth: dateOfBirth,
            gender: gender,
            admissionDate: BuiltValueNullFieldError.checkNotNull(
                admissionDate, r'$StudentCreate', 'admissionDate'),
            sectionId: sectionId,
            academicYearId: academicYearId,
            guardianIds: _guardianIds?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'guardianIds';
        _guardianIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'$StudentCreate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
