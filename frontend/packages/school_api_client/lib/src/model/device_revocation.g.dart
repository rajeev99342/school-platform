// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_revocation.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeviceRevocation extends DeviceRevocation {
  @override
  final String fcmToken;

  factory _$DeviceRevocation(
          [void Function(DeviceRevocationBuilder)? updates]) =>
      (DeviceRevocationBuilder()..update(updates))._build();

  _$DeviceRevocation._({required this.fcmToken}) : super._();
  @override
  DeviceRevocation rebuild(void Function(DeviceRevocationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DeviceRevocationBuilder toBuilder() =>
      DeviceRevocationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeviceRevocation && fcmToken == other.fcmToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fcmToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeviceRevocation')
          ..add('fcmToken', fcmToken))
        .toString();
  }
}

class DeviceRevocationBuilder
    implements Builder<DeviceRevocation, DeviceRevocationBuilder> {
  _$DeviceRevocation? _$v;

  String? _fcmToken;
  String? get fcmToken => _$this._fcmToken;
  set fcmToken(String? fcmToken) => _$this._fcmToken = fcmToken;

  DeviceRevocationBuilder() {
    DeviceRevocation._defaults(this);
  }

  DeviceRevocationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fcmToken = $v.fcmToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeviceRevocation other) {
    _$v = other as _$DeviceRevocation;
  }

  @override
  void update(void Function(DeviceRevocationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeviceRevocation build() => _build();

  _$DeviceRevocation _build() {
    final _$result = _$v ??
        _$DeviceRevocation._(
          fcmToken: BuiltValueNullFieldError.checkNotNull(
              fcmToken, r'DeviceRevocation', 'fcmToken'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
