// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_user_memberships_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrentUserMembershipsInner extends CurrentUserMembershipsInner {
  @override
  final String schoolId;
  @override
  final String schoolName;
  @override
  final BuiltList<String> roles;
  @override
  final String status;

  factory _$CurrentUserMembershipsInner(
          [void Function(CurrentUserMembershipsInnerBuilder)? updates]) =>
      (CurrentUserMembershipsInnerBuilder()..update(updates))._build();

  _$CurrentUserMembershipsInner._(
      {required this.schoolId,
      required this.schoolName,
      required this.roles,
      required this.status})
      : super._();
  @override
  CurrentUserMembershipsInner rebuild(
          void Function(CurrentUserMembershipsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrentUserMembershipsInnerBuilder toBuilder() =>
      CurrentUserMembershipsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrentUserMembershipsInner &&
        schoolId == other.schoolId &&
        schoolName == other.schoolName &&
        roles == other.roles &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, schoolId.hashCode);
    _$hash = $jc(_$hash, schoolName.hashCode);
    _$hash = $jc(_$hash, roles.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrentUserMembershipsInner')
          ..add('schoolId', schoolId)
          ..add('schoolName', schoolName)
          ..add('roles', roles)
          ..add('status', status))
        .toString();
  }
}

class CurrentUserMembershipsInnerBuilder
    implements
        Builder<CurrentUserMembershipsInner,
            CurrentUserMembershipsInnerBuilder> {
  _$CurrentUserMembershipsInner? _$v;

  String? _schoolId;
  String? get schoolId => _$this._schoolId;
  set schoolId(String? schoolId) => _$this._schoolId = schoolId;

  String? _schoolName;
  String? get schoolName => _$this._schoolName;
  set schoolName(String? schoolName) => _$this._schoolName = schoolName;

  ListBuilder<String>? _roles;
  ListBuilder<String> get roles => _$this._roles ??= ListBuilder<String>();
  set roles(ListBuilder<String>? roles) => _$this._roles = roles;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  CurrentUserMembershipsInnerBuilder() {
    CurrentUserMembershipsInner._defaults(this);
  }

  CurrentUserMembershipsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _schoolId = $v.schoolId;
      _schoolName = $v.schoolName;
      _roles = $v.roles.toBuilder();
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrentUserMembershipsInner other) {
    _$v = other as _$CurrentUserMembershipsInner;
  }

  @override
  void update(void Function(CurrentUserMembershipsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrentUserMembershipsInner build() => _build();

  _$CurrentUserMembershipsInner _build() {
    _$CurrentUserMembershipsInner _$result;
    try {
      _$result = _$v ??
          _$CurrentUserMembershipsInner._(
            schoolId: BuiltValueNullFieldError.checkNotNull(
                schoolId, r'CurrentUserMembershipsInner', 'schoolId'),
            schoolName: BuiltValueNullFieldError.checkNotNull(
                schoolName, r'CurrentUserMembershipsInner', 'schoolName'),
            roles: roles.build(),
            status: BuiltValueNullFieldError.checkNotNull(
                status, r'CurrentUserMembershipsInner', 'status'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'roles';
        roles.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CurrentUserMembershipsInner', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
