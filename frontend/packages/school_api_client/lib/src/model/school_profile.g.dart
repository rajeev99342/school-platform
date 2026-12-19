// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'school_profile.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SchoolProfile extends SchoolProfile {
  @override
  final int id;
  @override
  final String code;
  @override
  final DateTime? codeFinalizedAt;
  @override
  final String name;
  @override
  final String? shortName;
  @override
  final SchoolBoard board;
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
  final String? contactPhone;
  @override
  final String? contactEmail;
  @override
  final String? website;
  @override
  final String timezone;
  @override
  final String defaultLanguage;
  @override
  final SchoolStatus status;
  @override
  final int version;

  factory _$SchoolProfile([void Function(SchoolProfileBuilder)? updates]) =>
      (SchoolProfileBuilder()..update(updates))._build();

  _$SchoolProfile._(
      {required this.id,
      required this.code,
      this.codeFinalizedAt,
      required this.name,
      this.shortName,
      required this.board,
      this.managementType,
      this.affiliationNumber,
      this.udiseCode,
      this.establishedYear,
      this.mediumOfInstruction,
      this.contactPhone,
      this.contactEmail,
      this.website,
      required this.timezone,
      required this.defaultLanguage,
      required this.status,
      required this.version})
      : super._();
  @override
  SchoolProfile rebuild(void Function(SchoolProfileBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SchoolProfileBuilder toBuilder() => SchoolProfileBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SchoolProfile &&
        id == other.id &&
        code == other.code &&
        codeFinalizedAt == other.codeFinalizedAt &&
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
        defaultLanguage == other.defaultLanguage &&
        status == other.status &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, codeFinalizedAt.hashCode);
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
    _$hash = $jc(_$hash, defaultLanguage.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SchoolProfile')
          ..add('id', id)
          ..add('code', code)
          ..add('codeFinalizedAt', codeFinalizedAt)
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
          ..add('defaultLanguage', defaultLanguage)
          ..add('status', status)
          ..add('version', version))
        .toString();
  }
}

class SchoolProfileBuilder
    implements Builder<SchoolProfile, SchoolProfileBuilder> {
  _$SchoolProfile? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  DateTime? _codeFinalizedAt;
  DateTime? get codeFinalizedAt => _$this._codeFinalizedAt;
  set codeFinalizedAt(DateTime? codeFinalizedAt) =>
      _$this._codeFinalizedAt = codeFinalizedAt;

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

  String? _defaultLanguage;
  String? get defaultLanguage => _$this._defaultLanguage;
  set defaultLanguage(String? defaultLanguage) =>
      _$this._defaultLanguage = defaultLanguage;

  SchoolStatus? _status;
  SchoolStatus? get status => _$this._status;
  set status(SchoolStatus? status) => _$this._status = status;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  SchoolProfileBuilder() {
    SchoolProfile._defaults(this);
  }

  SchoolProfileBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _code = $v.code;
      _codeFinalizedAt = $v.codeFinalizedAt;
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
      _defaultLanguage = $v.defaultLanguage;
      _status = $v.status;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SchoolProfile other) {
    _$v = other as _$SchoolProfile;
  }

  @override
  void update(void Function(SchoolProfileBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SchoolProfile build() => _build();

  _$SchoolProfile _build() {
    final _$result = _$v ??
        _$SchoolProfile._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'SchoolProfile', 'id'),
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'SchoolProfile', 'code'),
          codeFinalizedAt: codeFinalizedAt,
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'SchoolProfile', 'name'),
          shortName: shortName,
          board: BuiltValueNullFieldError.checkNotNull(
              board, r'SchoolProfile', 'board'),
          managementType: managementType,
          affiliationNumber: affiliationNumber,
          udiseCode: udiseCode,
          establishedYear: establishedYear,
          mediumOfInstruction: mediumOfInstruction,
          contactPhone: contactPhone,
          contactEmail: contactEmail,
          website: website,
          timezone: BuiltValueNullFieldError.checkNotNull(
              timezone, r'SchoolProfile', 'timezone'),
          defaultLanguage: BuiltValueNullFieldError.checkNotNull(
              defaultLanguage, r'SchoolProfile', 'defaultLanguage'),
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'SchoolProfile', 'status'),
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'SchoolProfile', 'version'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
