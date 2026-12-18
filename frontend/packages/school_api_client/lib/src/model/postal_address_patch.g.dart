// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'postal_address_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PostalAddressPatch extends PostalAddressPatch {
  @override
  final String? line1;
  @override
  final String? line2;
  @override
  final String? city;
  @override
  final String? district;
  @override
  final String? state;
  @override
  final String? pinCode;
  @override
  final String? mapUrl;

  factory _$PostalAddressPatch(
          [void Function(PostalAddressPatchBuilder)? updates]) =>
      (PostalAddressPatchBuilder()..update(updates))._build();

  _$PostalAddressPatch._(
      {this.line1,
      this.line2,
      this.city,
      this.district,
      this.state,
      this.pinCode,
      this.mapUrl})
      : super._();
  @override
  PostalAddressPatch rebuild(
          void Function(PostalAddressPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PostalAddressPatchBuilder toBuilder() =>
      PostalAddressPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PostalAddressPatch &&
        line1 == other.line1 &&
        line2 == other.line2 &&
        city == other.city &&
        district == other.district &&
        state == other.state &&
        pinCode == other.pinCode &&
        mapUrl == other.mapUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, line1.hashCode);
    _$hash = $jc(_$hash, line2.hashCode);
    _$hash = $jc(_$hash, city.hashCode);
    _$hash = $jc(_$hash, district.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jc(_$hash, pinCode.hashCode);
    _$hash = $jc(_$hash, mapUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PostalAddressPatch')
          ..add('line1', line1)
          ..add('line2', line2)
          ..add('city', city)
          ..add('district', district)
          ..add('state', state)
          ..add('pinCode', pinCode)
          ..add('mapUrl', mapUrl))
        .toString();
  }
}

class PostalAddressPatchBuilder
    implements Builder<PostalAddressPatch, PostalAddressPatchBuilder> {
  _$PostalAddressPatch? _$v;

  String? _line1;
  String? get line1 => _$this._line1;
  set line1(String? line1) => _$this._line1 = line1;

  String? _line2;
  String? get line2 => _$this._line2;
  set line2(String? line2) => _$this._line2 = line2;

  String? _city;
  String? get city => _$this._city;
  set city(String? city) => _$this._city = city;

  String? _district;
  String? get district => _$this._district;
  set district(String? district) => _$this._district = district;

  String? _state;
  String? get state => _$this._state;
  set state(String? state) => _$this._state = state;

  String? _pinCode;
  String? get pinCode => _$this._pinCode;
  set pinCode(String? pinCode) => _$this._pinCode = pinCode;

  String? _mapUrl;
  String? get mapUrl => _$this._mapUrl;
  set mapUrl(String? mapUrl) => _$this._mapUrl = mapUrl;

  PostalAddressPatchBuilder() {
    PostalAddressPatch._defaults(this);
  }

  PostalAddressPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _line1 = $v.line1;
      _line2 = $v.line2;
      _city = $v.city;
      _district = $v.district;
      _state = $v.state;
      _pinCode = $v.pinCode;
      _mapUrl = $v.mapUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PostalAddressPatch other) {
    _$v = other as _$PostalAddressPatch;
  }

  @override
  void update(void Function(PostalAddressPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PostalAddressPatch build() => _build();

  _$PostalAddressPatch _build() {
    final _$result = _$v ??
        _$PostalAddressPatch._(
          line1: line1,
          line2: line2,
          city: city,
          district: district,
          state: state,
          pinCode: pinCode,
          mapUrl: mapUrl,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
