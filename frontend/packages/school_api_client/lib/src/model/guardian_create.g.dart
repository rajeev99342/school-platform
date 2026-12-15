// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guardian_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class GuardianCreateBuilder {
  void replace(GuardianCreate other);
  void update(void Function(GuardianCreateBuilder) updates);
  String? get fullName;
  set fullName(String? fullName);

  String? get email;
  set email(String? email);

  String? get phone;
  set phone(String? phone);

  String? get preferredLanguage;
  set preferredLanguage(String? preferredLanguage);
}

class _$$GuardianCreate extends $GuardianCreate {
  @override
  final String fullName;
  @override
  final String? email;
  @override
  final String? phone;
  @override
  final String? preferredLanguage;

  factory _$$GuardianCreate([void Function($GuardianCreateBuilder)? updates]) =>
      ($GuardianCreateBuilder()..update(updates))._build();

  _$$GuardianCreate._(
      {required this.fullName, this.email, this.phone, this.preferredLanguage})
      : super._();
  @override
  $GuardianCreate rebuild(void Function($GuardianCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $GuardianCreateBuilder toBuilder() => $GuardianCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $GuardianCreate &&
        fullName == other.fullName &&
        email == other.email &&
        phone == other.phone &&
        preferredLanguage == other.preferredLanguage;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fullName.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, preferredLanguage.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$GuardianCreate')
          ..add('fullName', fullName)
          ..add('email', email)
          ..add('phone', phone)
          ..add('preferredLanguage', preferredLanguage))
        .toString();
  }
}

class $GuardianCreateBuilder
    implements
        Builder<$GuardianCreate, $GuardianCreateBuilder>,
        GuardianCreateBuilder {
  _$$GuardianCreate? _$v;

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

  $GuardianCreateBuilder() {
    $GuardianCreate._defaults(this);
  }

  $GuardianCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fullName = $v.fullName;
      _email = $v.email;
      _phone = $v.phone;
      _preferredLanguage = $v.preferredLanguage;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $GuardianCreate other) {
    _$v = other as _$$GuardianCreate;
  }

  @override
  void update(void Function($GuardianCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $GuardianCreate build() => _build();

  _$$GuardianCreate _build() {
    final _$result = _$v ??
        _$$GuardianCreate._(
          fullName: BuiltValueNullFieldError.checkNotNull(
              fullName, r'$GuardianCreate', 'fullName'),
          email: email,
          phone: phone,
          preferredLanguage: preferredLanguage,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
