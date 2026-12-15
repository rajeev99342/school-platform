// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guardian.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Guardian extends Guardian {
  @override
  final String? id;
  @override
  final String? userId;
  @override
  final String fullName;
  @override
  final String? email;
  @override
  final String? phone;
  @override
  final String? preferredLanguage;

  factory _$Guardian([void Function(GuardianBuilder)? updates]) =>
      (GuardianBuilder()..update(updates))._build();

  _$Guardian._(
      {this.id,
      this.userId,
      required this.fullName,
      this.email,
      this.phone,
      this.preferredLanguage})
      : super._();
  @override
  Guardian rebuild(void Function(GuardianBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GuardianBuilder toBuilder() => GuardianBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Guardian &&
        id == other.id &&
        userId == other.userId &&
        fullName == other.fullName &&
        email == other.email &&
        phone == other.phone &&
        preferredLanguage == other.preferredLanguage;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jc(_$hash, fullName.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, preferredLanguage.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Guardian')
          ..add('id', id)
          ..add('userId', userId)
          ..add('fullName', fullName)
          ..add('email', email)
          ..add('phone', phone)
          ..add('preferredLanguage', preferredLanguage))
        .toString();
  }
}

class GuardianBuilder
    implements Builder<Guardian, GuardianBuilder>, GuardianCreateBuilder {
  _$Guardian? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(covariant String? userId) => _$this._userId = userId;

  String? _fullName;
  String? get fullName => _$this._fullName;
  set fullName(covariant String? fullName) => _$this._fullName = fullName;

  String? _email;
  String? get email => _$this._email;
  set email(covariant String? email) => _$this._email = email;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(covariant String? phone) => _$this._phone = phone;

  String? _preferredLanguage;
  String? get preferredLanguage => _$this._preferredLanguage;
  set preferredLanguage(covariant String? preferredLanguage) =>
      _$this._preferredLanguage = preferredLanguage;

  GuardianBuilder() {
    Guardian._defaults(this);
  }

  GuardianBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _userId = $v.userId;
      _fullName = $v.fullName;
      _email = $v.email;
      _phone = $v.phone;
      _preferredLanguage = $v.preferredLanguage;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant Guardian other) {
    _$v = other as _$Guardian;
  }

  @override
  void update(void Function(GuardianBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Guardian build() => _build();

  _$Guardian _build() {
    final _$result = _$v ??
        _$Guardian._(
          id: id,
          userId: userId,
          fullName: BuiltValueNullFieldError.checkNotNull(
              fullName, r'Guardian', 'fullName'),
          email: email,
          phone: phone,
          preferredLanguage: preferredLanguage,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
