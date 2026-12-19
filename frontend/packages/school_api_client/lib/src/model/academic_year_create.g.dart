// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'academic_year_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AcademicYearCreate extends AcademicYearCreate {
  @override
  final String name;
  @override
  final Date startsOn;
  @override
  final Date endsOn;

  factory _$AcademicYearCreate(
          [void Function(AcademicYearCreateBuilder)? updates]) =>
      (AcademicYearCreateBuilder()..update(updates))._build();

  _$AcademicYearCreate._(
      {required this.name, required this.startsOn, required this.endsOn})
      : super._();
  @override
  AcademicYearCreate rebuild(
          void Function(AcademicYearCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AcademicYearCreateBuilder toBuilder() =>
      AcademicYearCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AcademicYearCreate &&
        name == other.name &&
        startsOn == other.startsOn &&
        endsOn == other.endsOn;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, startsOn.hashCode);
    _$hash = $jc(_$hash, endsOn.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AcademicYearCreate')
          ..add('name', name)
          ..add('startsOn', startsOn)
          ..add('endsOn', endsOn))
        .toString();
  }
}

class AcademicYearCreateBuilder
    implements Builder<AcademicYearCreate, AcademicYearCreateBuilder> {
  _$AcademicYearCreate? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  Date? _startsOn;
  Date? get startsOn => _$this._startsOn;
  set startsOn(Date? startsOn) => _$this._startsOn = startsOn;

  Date? _endsOn;
  Date? get endsOn => _$this._endsOn;
  set endsOn(Date? endsOn) => _$this._endsOn = endsOn;

  AcademicYearCreateBuilder() {
    AcademicYearCreate._defaults(this);
  }

  AcademicYearCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _startsOn = $v.startsOn;
      _endsOn = $v.endsOn;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AcademicYearCreate other) {
    _$v = other as _$AcademicYearCreate;
  }

  @override
  void update(void Function(AcademicYearCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AcademicYearCreate build() => _build();

  _$AcademicYearCreate _build() {
    final _$result = _$v ??
        _$AcademicYearCreate._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AcademicYearCreate', 'name'),
          startsOn: BuiltValueNullFieldError.checkNotNull(
              startsOn, r'AcademicYearCreate', 'startsOn'),
          endsOn: BuiltValueNullFieldError.checkNotNull(
              endsOn, r'AcademicYearCreate', 'endsOn'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
