// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_user.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrentUser extends CurrentUser {
  @override
  final int userId;
  @override
  final String? fullName;
  @override
  final bool platformAdmin;
  @override
  final BuiltList<Membership> memberships;

  factory _$CurrentUser([void Function(CurrentUserBuilder)? updates]) =>
      (CurrentUserBuilder()..update(updates))._build();

  _$CurrentUser._(
      {required this.userId,
      this.fullName,
      required this.platformAdmin,
      required this.memberships})
      : super._();
  @override
  CurrentUser rebuild(void Function(CurrentUserBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrentUserBuilder toBuilder() => CurrentUserBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrentUser &&
        userId == other.userId &&
        fullName == other.fullName &&
        platformAdmin == other.platformAdmin &&
        memberships == other.memberships;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jc(_$hash, fullName.hashCode);
    _$hash = $jc(_$hash, platformAdmin.hashCode);
    _$hash = $jc(_$hash, memberships.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrentUser')
          ..add('userId', userId)
          ..add('fullName', fullName)
          ..add('platformAdmin', platformAdmin)
          ..add('memberships', memberships))
        .toString();
  }
}

class CurrentUserBuilder implements Builder<CurrentUser, CurrentUserBuilder> {
  _$CurrentUser? _$v;

  int? _userId;
  int? get userId => _$this._userId;
  set userId(int? userId) => _$this._userId = userId;

  String? _fullName;
  String? get fullName => _$this._fullName;
  set fullName(String? fullName) => _$this._fullName = fullName;

  bool? _platformAdmin;
  bool? get platformAdmin => _$this._platformAdmin;
  set platformAdmin(bool? platformAdmin) =>
      _$this._platformAdmin = platformAdmin;

  ListBuilder<Membership>? _memberships;
  ListBuilder<Membership> get memberships =>
      _$this._memberships ??= ListBuilder<Membership>();
  set memberships(ListBuilder<Membership>? memberships) =>
      _$this._memberships = memberships;

  CurrentUserBuilder() {
    CurrentUser._defaults(this);
  }

  CurrentUserBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _userId = $v.userId;
      _fullName = $v.fullName;
      _platformAdmin = $v.platformAdmin;
      _memberships = $v.memberships.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrentUser other) {
    _$v = other as _$CurrentUser;
  }

  @override
  void update(void Function(CurrentUserBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrentUser build() => _build();

  _$CurrentUser _build() {
    _$CurrentUser _$result;
    try {
      _$result = _$v ??
          _$CurrentUser._(
            userId: BuiltValueNullFieldError.checkNotNull(
                userId, r'CurrentUser', 'userId'),
            fullName: fullName,
            platformAdmin: BuiltValueNullFieldError.checkNotNull(
                platformAdmin, r'CurrentUser', 'platformAdmin'),
            memberships: memberships.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'memberships';
        memberships.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CurrentUser', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
