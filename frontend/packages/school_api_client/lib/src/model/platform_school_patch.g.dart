// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform_school_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PlatformSchoolPatch extends PlatformSchoolPatch {
  @override
  final int version;
  @override
  final String? name;
  @override
  final String? shortName;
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
  final String? contactPhone;
  @override
  final String? contactEmail;
  @override
  final String? website;
  @override
  final String? timezone;
  @override
  final SchoolStatus? status;
  @override
  final String? statusReason;

  factory _$PlatformSchoolPatch(
          [void Function(PlatformSchoolPatchBuilder)? updates]) =>
      (PlatformSchoolPatchBuilder()..update(updates))._build();

  _$PlatformSchoolPatch._(
      {required this.version,
      this.name,
      this.shortName,
      this.board,
      this.managementType,
      this.affiliationNumber,
      this.udiseCode,
      this.establishedYear,
      this.mediumOfInstruction,
      this.contactPhone,
      this.contactEmail,
      this.website,
      this.timezone,
      this.status,
      this.statusReason})
      : super._();
  @override
  PlatformSchoolPatch rebuild(
          void Function(PlatformSchoolPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PlatformSchoolPatchBuilder toBuilder() =>
      PlatformSchoolPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PlatformSchoolPatch &&
        version == other.version &&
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
        status == other.status &&
        statusReason == other.statusReason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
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
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, statusReason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PlatformSchoolPatch')
          ..add('version', version)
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
          ..add('status', status)
          ..add('statusReason', statusReason))
        .toString();
  }
}

class PlatformSchoolPatchBuilder
    implements Builder<PlatformSchoolPatch, PlatformSchoolPatchBuilder> {
  _$PlatformSchoolPatch? _$v;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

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

  SchoolStatus? _status;
  SchoolStatus? get status => _$this._status;
  set status(SchoolStatus? status) => _$this._status = status;

  String? _statusReason;
  String? get statusReason => _$this._statusReason;
  set statusReason(String? statusReason) => _$this._statusReason = statusReason;

  PlatformSchoolPatchBuilder() {
    PlatformSchoolPatch._defaults(this);
  }

  PlatformSchoolPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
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
      _status = $v.status;
      _statusReason = $v.statusReason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PlatformSchoolPatch other) {
    _$v = other as _$PlatformSchoolPatch;
  }

  @override
  void update(void Function(PlatformSchoolPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PlatformSchoolPatch build() => _build();

  _$PlatformSchoolPatch _build() {
    final _$result = _$v ??
        _$PlatformSchoolPatch._(
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'PlatformSchoolPatch', 'version'),
          name: name,
          shortName: shortName,
          board: board,
          managementType: managementType,
          affiliationNumber: affiliationNumber,
          udiseCode: udiseCode,
          establishedYear: establishedYear,
          mediumOfInstruction: mediumOfInstruction,
          contactPhone: contactPhone,
          contactEmail: contactEmail,
          website: website,
          timezone: timezone,
          status: status,
          statusReason: statusReason,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
