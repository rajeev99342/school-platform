// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_registration.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const DeviceRegistrationPlatformEnum _$deviceRegistrationPlatformEnum_ANDROID =
    const DeviceRegistrationPlatformEnum._('ANDROID');
const DeviceRegistrationPlatformEnum _$deviceRegistrationPlatformEnum_IOS =
    const DeviceRegistrationPlatformEnum._('IOS');
const DeviceRegistrationPlatformEnum _$deviceRegistrationPlatformEnum_WEB =
    const DeviceRegistrationPlatformEnum._('WEB');

DeviceRegistrationPlatformEnum _$deviceRegistrationPlatformEnumValueOf(
    String name) {
  switch (name) {
    case 'ANDROID':
      return _$deviceRegistrationPlatformEnum_ANDROID;
    case 'IOS':
      return _$deviceRegistrationPlatformEnum_IOS;
    case 'WEB':
      return _$deviceRegistrationPlatformEnum_WEB;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DeviceRegistrationPlatformEnum>
    _$deviceRegistrationPlatformEnumValues = BuiltSet<
        DeviceRegistrationPlatformEnum>(const <DeviceRegistrationPlatformEnum>[
  _$deviceRegistrationPlatformEnum_ANDROID,
  _$deviceRegistrationPlatformEnum_IOS,
  _$deviceRegistrationPlatformEnum_WEB,
]);

Serializer<DeviceRegistrationPlatformEnum>
    _$deviceRegistrationPlatformEnumSerializer =
    _$DeviceRegistrationPlatformEnumSerializer();

class _$DeviceRegistrationPlatformEnumSerializer
    implements PrimitiveSerializer<DeviceRegistrationPlatformEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ANDROID': 'ANDROID',
    'IOS': 'IOS',
    'WEB': 'WEB',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ANDROID': 'ANDROID',
    'IOS': 'IOS',
    'WEB': 'WEB',
  };

  @override
  final Iterable<Type> types = const <Type>[DeviceRegistrationPlatformEnum];
  @override
  final String wireName = 'DeviceRegistrationPlatformEnum';

  @override
  Object serialize(
          Serializers serializers, DeviceRegistrationPlatformEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  DeviceRegistrationPlatformEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      DeviceRegistrationPlatformEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$DeviceRegistration extends DeviceRegistration {
  @override
  final DeviceRegistrationPlatformEnum platform;
  @override
  final String fcmToken;
  @override
  final String? deviceLabel;

  factory _$DeviceRegistration(
          [void Function(DeviceRegistrationBuilder)? updates]) =>
      (DeviceRegistrationBuilder()..update(updates))._build();

  _$DeviceRegistration._(
      {required this.platform, required this.fcmToken, this.deviceLabel})
      : super._();
  @override
  DeviceRegistration rebuild(
          void Function(DeviceRegistrationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DeviceRegistrationBuilder toBuilder() =>
      DeviceRegistrationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeviceRegistration &&
        platform == other.platform &&
        fcmToken == other.fcmToken &&
        deviceLabel == other.deviceLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, platform.hashCode);
    _$hash = $jc(_$hash, fcmToken.hashCode);
    _$hash = $jc(_$hash, deviceLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeviceRegistration')
          ..add('platform', platform)
          ..add('fcmToken', fcmToken)
          ..add('deviceLabel', deviceLabel))
        .toString();
  }
}

class DeviceRegistrationBuilder
    implements Builder<DeviceRegistration, DeviceRegistrationBuilder> {
  _$DeviceRegistration? _$v;

  DeviceRegistrationPlatformEnum? _platform;
  DeviceRegistrationPlatformEnum? get platform => _$this._platform;
  set platform(DeviceRegistrationPlatformEnum? platform) =>
      _$this._platform = platform;

  String? _fcmToken;
  String? get fcmToken => _$this._fcmToken;
  set fcmToken(String? fcmToken) => _$this._fcmToken = fcmToken;

  String? _deviceLabel;
  String? get deviceLabel => _$this._deviceLabel;
  set deviceLabel(String? deviceLabel) => _$this._deviceLabel = deviceLabel;

  DeviceRegistrationBuilder() {
    DeviceRegistration._defaults(this);
  }

  DeviceRegistrationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _platform = $v.platform;
      _fcmToken = $v.fcmToken;
      _deviceLabel = $v.deviceLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeviceRegistration other) {
    _$v = other as _$DeviceRegistration;
  }

  @override
  void update(void Function(DeviceRegistrationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeviceRegistration build() => _build();

  _$DeviceRegistration _build() {
    final _$result = _$v ??
        _$DeviceRegistration._(
          platform: BuiltValueNullFieldError.checkNotNull(
              platform, r'DeviceRegistration', 'platform'),
          fcmToken: BuiltValueNullFieldError.checkNotNull(
              fcmToken, r'DeviceRegistration', 'fcmToken'),
          deviceLabel: deviceLabel,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
