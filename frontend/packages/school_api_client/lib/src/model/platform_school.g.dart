// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform_school.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PlatformSchool extends PlatformSchool {
  @override
  final SchoolProfile profile;
  @override
  final Campus? defaultCampus;
  @override
  final DateTime createdAt;

  factory _$PlatformSchool([void Function(PlatformSchoolBuilder)? updates]) =>
      (PlatformSchoolBuilder()..update(updates))._build();

  _$PlatformSchool._(
      {required this.profile, this.defaultCampus, required this.createdAt})
      : super._();
  @override
  PlatformSchool rebuild(void Function(PlatformSchoolBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PlatformSchoolBuilder toBuilder() => PlatformSchoolBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PlatformSchool &&
        profile == other.profile &&
        defaultCampus == other.defaultCampus &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, profile.hashCode);
    _$hash = $jc(_$hash, defaultCampus.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PlatformSchool')
          ..add('profile', profile)
          ..add('defaultCampus', defaultCampus)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class PlatformSchoolBuilder
    implements Builder<PlatformSchool, PlatformSchoolBuilder> {
  _$PlatformSchool? _$v;

  SchoolProfileBuilder? _profile;
  SchoolProfileBuilder get profile =>
      _$this._profile ??= SchoolProfileBuilder();
  set profile(SchoolProfileBuilder? profile) => _$this._profile = profile;

  CampusBuilder? _defaultCampus;
  CampusBuilder get defaultCampus => _$this._defaultCampus ??= CampusBuilder();
  set defaultCampus(CampusBuilder? defaultCampus) =>
      _$this._defaultCampus = defaultCampus;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  PlatformSchoolBuilder() {
    PlatformSchool._defaults(this);
  }

  PlatformSchoolBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _profile = $v.profile.toBuilder();
      _defaultCampus = $v.defaultCampus?.toBuilder();
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PlatformSchool other) {
    _$v = other as _$PlatformSchool;
  }

  @override
  void update(void Function(PlatformSchoolBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PlatformSchool build() => _build();

  _$PlatformSchool _build() {
    _$PlatformSchool _$result;
    try {
      _$result = _$v ??
          _$PlatformSchool._(
            profile: profile.build(),
            defaultCampus: _defaultCampus?.build(),
            createdAt: BuiltValueNullFieldError.checkNotNull(
                createdAt, r'PlatformSchool', 'createdAt'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'profile';
        profile.build();
        _$failedField = 'defaultCampus';
        _defaultCampus?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PlatformSchool', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
