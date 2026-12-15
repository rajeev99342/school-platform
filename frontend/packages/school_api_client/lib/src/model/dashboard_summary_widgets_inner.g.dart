// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_summary_widgets_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DashboardSummaryWidgetsInner extends DashboardSummaryWidgetsInner {
  @override
  final String? key;
  @override
  final String? label;
  @override
  final DashboardSummaryWidgetsInnerValue? value;
  @override
  final String? trend;

  factory _$DashboardSummaryWidgetsInner(
          [void Function(DashboardSummaryWidgetsInnerBuilder)? updates]) =>
      (DashboardSummaryWidgetsInnerBuilder()..update(updates))._build();

  _$DashboardSummaryWidgetsInner._(
      {this.key, this.label, this.value, this.trend})
      : super._();
  @override
  DashboardSummaryWidgetsInner rebuild(
          void Function(DashboardSummaryWidgetsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DashboardSummaryWidgetsInnerBuilder toBuilder() =>
      DashboardSummaryWidgetsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DashboardSummaryWidgetsInner &&
        key == other.key &&
        label == other.label &&
        value == other.value &&
        trend == other.trend;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, key.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jc(_$hash, trend.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DashboardSummaryWidgetsInner')
          ..add('key', key)
          ..add('label', label)
          ..add('value', value)
          ..add('trend', trend))
        .toString();
  }
}

class DashboardSummaryWidgetsInnerBuilder
    implements
        Builder<DashboardSummaryWidgetsInner,
            DashboardSummaryWidgetsInnerBuilder> {
  _$DashboardSummaryWidgetsInner? _$v;

  String? _key;
  String? get key => _$this._key;
  set key(String? key) => _$this._key = key;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  DashboardSummaryWidgetsInnerValueBuilder? _value;
  DashboardSummaryWidgetsInnerValueBuilder get value =>
      _$this._value ??= DashboardSummaryWidgetsInnerValueBuilder();
  set value(DashboardSummaryWidgetsInnerValueBuilder? value) =>
      _$this._value = value;

  String? _trend;
  String? get trend => _$this._trend;
  set trend(String? trend) => _$this._trend = trend;

  DashboardSummaryWidgetsInnerBuilder() {
    DashboardSummaryWidgetsInner._defaults(this);
  }

  DashboardSummaryWidgetsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _key = $v.key;
      _label = $v.label;
      _value = $v.value?.toBuilder();
      _trend = $v.trend;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DashboardSummaryWidgetsInner other) {
    _$v = other as _$DashboardSummaryWidgetsInner;
  }

  @override
  void update(void Function(DashboardSummaryWidgetsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DashboardSummaryWidgetsInner build() => _build();

  _$DashboardSummaryWidgetsInner _build() {
    _$DashboardSummaryWidgetsInner _$result;
    try {
      _$result = _$v ??
          _$DashboardSummaryWidgetsInner._(
            key: key,
            label: label,
            value: _value?.build(),
            trend: trend,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'value';
        _value?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'DashboardSummaryWidgetsInner', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
