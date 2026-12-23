// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform_school_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PlatformSchoolCreate extends PlatformSchoolCreate {
  @override
  final String name;
  @override
  final String shortName;
  @override
  final SchoolBoard? board;
  @override
  final SchoolManagementType? managementType;
  @override
  final String? affiliationNumber;
  @override
  final String? udiseCode;
  @override
  final int? establishedYear;
  @override
  final String? mediumOfInstruction;
  @override
  final String contactPhone;
  @override
  final String? contactEmail;
  @override
  final String? website;
  @override
  final String? timezone;
  @override
  final PostalAddress address;

  factory _$PlatformSchoolCreate(
          [void Function(PlatformSchoolCreateBuilder)? updates]) =>
      (PlatformSchoolCreateBuilder()..update(updates))._build();

  _$PlatformSchoolCreate._(
      {required this.name,
      required this.shortName,
      this.board,
      this.managementType,
      this.affiliationNumber,
      this.udiseCode,
      this.establishedYear,
      this.mediumOfInstruction,
      required this.contactPhone,
      this.contactEmail,
      this.website,
      this.timezone,
      required this.address})
      : super._();
  @override
  PlatformSchoolCreate rebuild(
          void Function(PlatformSchoolCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PlatformSchoolCreateBuilder toBuilder() =>
      PlatformSchoolCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PlatformSchoolCreate &&
        name == other.name &&
        shortName == other.shortName &&
        board == other.board &&
        managementType == other.managementType &&
        affiliationNumber == other.affiliationNumber &&
        udiseCode == other.udiseCode &&
        establishedYear == other.establishedYear &&
        mediumOfInstruction == other.mediumOfInstruction &&
        contactPhone == other.contactPhone &&
        contactEmail == other.contactEmail &&
        website == other.website &&
        timezone == other.timezone &&
        address == other.address;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, shortName.hashCode);
    _$hash = $jc(_$hash, board.hashCode);
    _$hash = $jc(_$hash, managementType.hashCode);
    _$hash = $jc(_$hash, affiliationNumber.hashCode);
    _$hash = $jc(_$hash, udiseCode.hashCode);
    _$hash = $jc(_$hash, establishedYear.hashCode);
    _$hash = $jc(_$hash, mediumOfInstruction.hashCode);
    _$hash = $jc(_$hash, contactPhone.hashCode);
    _$hash = $jc(_$hash, contactEmail.hashCode);
    _$hash = $jc(_$hash, website.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PlatformSchoolCreate')
          ..add('name', name)
          ..add('shortName', shortName)
          ..add('board', board)
          ..add('managementType', managementType)
          ..add('affiliationNumber', affiliationNumber)
          ..add('udiseCode', udiseCode)
          ..add('establishedYear', establishedYear)
          ..add('mediumOfInstruction', mediumOfInstruction)
          ..add('contactPhone', contactPhone)
          ..add('contactEmail', contactEmail)
          ..add('website', website)
          ..add('timezone', timezone)
          ..add('address', address))
        .toString();
  }
}

class PlatformSchoolCreateBuilder
    implements Builder<PlatformSchoolCreate, PlatformSchoolCreateBuilder> {
  _$PlatformSchoolCreate? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _shortName;
  String? get shortName => _$this._shortName;
  set shortName(String? shortName) => _$this._shortName = shortName;

  SchoolBoard? _board;
  SchoolBoard? get board => _$this._board;
  set board(SchoolBoard? board) => _$this._board = board;

  SchoolManagementType? _managementType;
  SchoolManagementType? get managementType => _$this._managementType;
  set managementType(SchoolManagementType? managementType) =>
      _$this._managementType = managementType;

  String? _affiliationNumber;
  String? get affiliationNumber => _$this._affiliationNumber;
  set affiliationNumber(String? affiliationNumber) =>
      _$this._affiliationNumber = affiliationNumber;

  String? _udiseCode;
  String? get udiseCode => _$this._udiseCode;
  set udiseCode(String? udiseCode) => _$this._udiseCode = udiseCode;

  int? _establishedYear;
  int? get establishedYear => _$this._establishedYear;
  set establishedYear(int? establishedYear) =>
      _$this._establishedYear = establishedYear;

  String? _mediumOfInstruction;
  String? get mediumOfInstruction => _$this._mediumOfInstruction;
  set mediumOfInstruction(String? mediumOfInstruction) =>
      _$this._mediumOfInstruction = mediumOfInstruction;

  String? _contactPhone;
  String? get contactPhone => _$this._contactPhone;
  set contactPhone(String? contactPhone) => _$this._contactPhone = contactPhone;

  String? _contactEmail;
  String? get contactEmail => _$this._contactEmail;
  set contactEmail(String? contactEmail) => _$this._contactEmail = contactEmail;

  String? _website;
  String? get website => _$this._website;
  set website(String? website) => _$this._website = website;

  String? _timezone;
  String? get timezone => _$this._timezone;
  set timezone(String? timezone) => _$this._timezone = timezone;

  PostalAddressBuilder? _address;
  PostalAddressBuilder get address =>
      _$this._address ??= PostalAddressBuilder();
  set address(PostalAddressBuilder? address) => _$this._address = address;

  PlatformSchoolCreateBuilder() {
    PlatformSchoolCreate._defaults(this);
  }

  PlatformSchoolCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _shortName = $v.shortName;
      _board = $v.board;
      _managementType = $v.managementType;
      _affiliationNumber = $v.affiliationNumber;
      _udiseCode = $v.udiseCode;
      _establishedYear = $v.establishedYear;
      _mediumOfInstruction = $v.mediumOfInstruction;
      _contactPhone = $v.contactPhone;
      _contactEmail = $v.contactEmail;
      _website = $v.website;
      _timezone = $v.timezone;
      _address = $v.address.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PlatformSchoolCreate other) {
    _$v = other as _$PlatformSchoolCreate;
  }

  @override
  void update(void Function(PlatformSchoolCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PlatformSchoolCreate build() => _build();

  _$PlatformSchoolCreate _build() {
    _$PlatformSchoolCreate _$result;
    try {
      _$result = _$v ??
          _$PlatformSchoolCreate._(
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'PlatformSchoolCreate', 'name'),
            shortName: BuiltValueNullFieldError.checkNotNull(
                shortName, r'PlatformSchoolCreate', 'shortName'),
            board: board,
            managementType: managementType,
            affiliationNumber: affiliationNumber,
            udiseCode: udiseCode,
            establishedYear: establishedYear,
            mediumOfInstruction: mediumOfInstruction,
            contactPhone: BuiltValueNullFieldError.checkNotNull(
                contactPhone, r'PlatformSchoolCreate', 'contactPhone'),
            contactEmail: contactEmail,
            website: website,
            timezone: timezone,
            address: address.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'address';
        address.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PlatformSchoolCreate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
