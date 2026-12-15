// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class StaffCreateBuilder {
  void replace(StaffCreate other);
  void update(void Function(StaffCreateBuilder) updates);
  String? get campusId;
  set campusId(String? campusId);

  String? get employeeNumber;
  set employeeNumber(String? employeeNumber);

  String? get firstName;
  set firstName(String? firstName);

  String? get lastName;
  set lastName(String? lastName);

  String? get designation;
  set designation(String? designation);

  String? get email;
  set email(String? email);

  String? get phone;
  set phone(String? phone);

  bool? get inviteUser;
  set inviteUser(bool? inviteUser);

  ListBuilder<String> get roleCodes;
  set roleCodes(ListBuilder<String>? roleCodes);
}

class _$$StaffCreate extends $StaffCreate {
  @override
  final String campusId;
  @override
  final String employeeNumber;
  @override
  final String firstName;
  @override
  final String? lastName;
  @override
  final String? designation;
  @override
  final String? email;
  @override
  final String? phone;
  @override
  final bool? inviteUser;
  @override
  final BuiltList<String>? roleCodes;

  factory _$$StaffCreate([void Function($StaffCreateBuilder)? updates]) =>
      ($StaffCreateBuilder()..update(updates))._build();

  _$$StaffCreate._(
      {required this.campusId,
      required this.employeeNumber,
      required this.firstName,
      this.lastName,
      this.designation,
      this.email,
      this.phone,
      this.inviteUser,
      this.roleCodes})
      : super._();
  @override
  $StaffCreate rebuild(void Function($StaffCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $StaffCreateBuilder toBuilder() => $StaffCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $StaffCreate &&
        campusId == other.campusId &&
        employeeNumber == other.employeeNumber &&
        firstName == other.firstName &&
        lastName == other.lastName &&
        designation == other.designation &&
        email == other.email &&
        phone == other.phone &&
        inviteUser == other.inviteUser &&
        roleCodes == other.roleCodes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, campusId.hashCode);
    _$hash = $jc(_$hash, employeeNumber.hashCode);
    _$hash = $jc(_$hash, firstName.hashCode);
    _$hash = $jc(_$hash, lastName.hashCode);
    _$hash = $jc(_$hash, designation.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, inviteUser.hashCode);
    _$hash = $jc(_$hash, roleCodes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$StaffCreate')
          ..add('campusId', campusId)
          ..add('employeeNumber', employeeNumber)
          ..add('firstName', firstName)
          ..add('lastName', lastName)
          ..add('designation', designation)
          ..add('email', email)
          ..add('phone', phone)
          ..add('inviteUser', inviteUser)
          ..add('roleCodes', roleCodes))
        .toString();
  }
}

class $StaffCreateBuilder
    implements Builder<$StaffCreate, $StaffCreateBuilder>, StaffCreateBuilder {
  _$$StaffCreate? _$v;

  String? _campusId;
  String? get campusId => _$this._campusId;
  set campusId(covariant String? campusId) => _$this._campusId = campusId;

  String? _employeeNumber;
  String? get employeeNumber => _$this._employeeNumber;
  set employeeNumber(covariant String? employeeNumber) =>
      _$this._employeeNumber = employeeNumber;

  String? _firstName;
  String? get firstName => _$this._firstName;
  set firstName(covariant String? firstName) => _$this._firstName = firstName;

  String? _lastName;
  String? get lastName => _$this._lastName;
  set lastName(covariant String? lastName) => _$this._lastName = lastName;

  String? _designation;
  String? get designation => _$this._designation;
  set designation(covariant String? designation) =>
      _$this._designation = designation;

  String? _email;
  String? get email => _$this._email;
  set email(covariant String? email) => _$this._email = email;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(covariant String? phone) => _$this._phone = phone;

  bool? _inviteUser;
  bool? get inviteUser => _$this._inviteUser;
  set inviteUser(covariant bool? inviteUser) => _$this._inviteUser = inviteUser;

  ListBuilder<String>? _roleCodes;
  ListBuilder<String> get roleCodes =>
      _$this._roleCodes ??= ListBuilder<String>();
  set roleCodes(covariant ListBuilder<String>? roleCodes) =>
      _$this._roleCodes = roleCodes;

  $StaffCreateBuilder() {
    $StaffCreate._defaults(this);
  }

  $StaffCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _campusId = $v.campusId;
      _employeeNumber = $v.employeeNumber;
      _firstName = $v.firstName;
      _lastName = $v.lastName;
      _designation = $v.designation;
      _email = $v.email;
      _phone = $v.phone;
      _inviteUser = $v.inviteUser;
      _roleCodes = $v.roleCodes?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $StaffCreate other) {
    _$v = other as _$$StaffCreate;
  }

  @override
  void update(void Function($StaffCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $StaffCreate build() => _build();

  _$$StaffCreate _build() {
    _$$StaffCreate _$result;
    try {
      _$result = _$v ??
          _$$StaffCreate._(
            campusId: BuiltValueNullFieldError.checkNotNull(
                campusId, r'$StaffCreate', 'campusId'),
            employeeNumber: BuiltValueNullFieldError.checkNotNull(
                employeeNumber, r'$StaffCreate', 'employeeNumber'),
            firstName: BuiltValueNullFieldError.checkNotNull(
                firstName, r'$StaffCreate', 'firstName'),
            lastName: lastName,
            designation: designation,
            email: email,
            phone: phone,
            inviteUser: inviteUser,
            roleCodes: _roleCodes?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'roleCodes';
        _roleCodes?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'$StaffCreate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
