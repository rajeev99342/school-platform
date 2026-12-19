// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'academic_year.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AcademicYear extends AcademicYear {
  @override
  final int id;
  @override
  final String name;
  @override
  final Date startsOn;
  @override
  final Date endsOn;
  @override
  final bool isCurrent;
  @override
  final AcademicYearStatus status;
  @override
  final int version;

  factory _$AcademicYear([void Function(AcademicYearBuilder)? updates]) =>
      (AcademicYearBuilder()..update(updates))._build();

  _$AcademicYear._(
      {required this.id,
      required this.name,
      required this.startsOn,
      required this.endsOn,
      required this.isCurrent,
      required this.status,
      required this.version})
      : super._();
  @override
  AcademicYear rebuild(void Function(AcademicYearBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AcademicYearBuilder toBuilder() => AcademicYearBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AcademicYear &&
        id == other.id &&
        name == other.name &&
        startsOn == other.startsOn &&
        endsOn == other.endsOn &&
        isCurrent == other.isCurrent &&
        status == other.status &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, startsOn.hashCode);
    _$hash = $jc(_$hash, endsOn.hashCode);
    _$hash = $jc(_$hash, isCurrent.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AcademicYear')
          ..add('id', id)
          ..add('name', name)
          ..add('startsOn', startsOn)
          ..add('endsOn', endsOn)
          ..add('isCurrent', isCurrent)
          ..add('status', status)
          ..add('version', version))
        .toString();
  }
}

class AcademicYearBuilder
    implements Builder<AcademicYear, AcademicYearBuilder> {
  _$AcademicYear? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  Date? _startsOn;
  Date? get startsOn => _$this._startsOn;
  set startsOn(Date? startsOn) => _$this._startsOn = startsOn;

  Date? _endsOn;
  Date? get endsOn => _$this._endsOn;
  set endsOn(Date? endsOn) => _$this._endsOn = endsOn;

  bool? _isCurrent;
  bool? get isCurrent => _$this._isCurrent;
  set isCurrent(bool? isCurrent) => _$this._isCurrent = isCurrent;

  AcademicYearStatus? _status;
  AcademicYearStatus? get status => _$this._status;
  set status(AcademicYearStatus? status) => _$this._status = status;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  AcademicYearBuilder() {
    AcademicYear._defaults(this);
  }

  AcademicYearBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _startsOn = $v.startsOn;
      _endsOn = $v.endsOn;
      _isCurrent = $v.isCurrent;
      _status = $v.status;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AcademicYear other) {
    _$v = other as _$AcademicYear;
  }

  @override
  void update(void Function(AcademicYearBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AcademicYear build() => _build();

  _$AcademicYear _build() {
    final _$result = _$v ??
        _$AcademicYear._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'AcademicYear', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AcademicYear', 'name'),
          startsOn: BuiltValueNullFieldError.checkNotNull(
              startsOn, r'AcademicYear', 'startsOn'),
          endsOn: BuiltValueNullFieldError.checkNotNull(
              endsOn, r'AcademicYear', 'endsOn'),
          isCurrent: BuiltValueNullFieldError.checkNotNull(
              isCurrent, r'AcademicYear', 'isCurrent'),
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'AcademicYear', 'status'),
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'AcademicYear', 'version'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
