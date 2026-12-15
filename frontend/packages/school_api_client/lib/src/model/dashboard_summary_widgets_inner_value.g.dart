// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_summary_widgets_inner_value.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DashboardSummaryWidgetsInnerValue
    extends DashboardSummaryWidgetsInnerValue {
  @override
  final OneOf oneOf;

  factory _$DashboardSummaryWidgetsInnerValue(
          [void Function(DashboardSummaryWidgetsInnerValueBuilder)? updates]) =>
      (DashboardSummaryWidgetsInnerValueBuilder()..update(updates))._build();

  _$DashboardSummaryWidgetsInnerValue._({required this.oneOf}) : super._();
  @override
  DashboardSummaryWidgetsInnerValue rebuild(
          void Function(DashboardSummaryWidgetsInnerValueBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DashboardSummaryWidgetsInnerValueBuilder toBuilder() =>
      DashboardSummaryWidgetsInnerValueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DashboardSummaryWidgetsInnerValue && oneOf == other.oneOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, oneOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DashboardSummaryWidgetsInnerValue')
          ..add('oneOf', oneOf))
        .toString();
  }
}

class DashboardSummaryWidgetsInnerValueBuilder
    implements
        Builder<DashboardSummaryWidgetsInnerValue,
            DashboardSummaryWidgetsInnerValueBuilder> {
  _$DashboardSummaryWidgetsInnerValue? _$v;

  OneOf? _oneOf;
  OneOf? get oneOf => _$this._oneOf;
  set oneOf(OneOf? oneOf) => _$this._oneOf = oneOf;

  DashboardSummaryWidgetsInnerValueBuilder() {
    DashboardSummaryWidgetsInnerValue._defaults(this);
  }

  DashboardSummaryWidgetsInnerValueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _oneOf = $v.oneOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DashboardSummaryWidgetsInnerValue other) {
    _$v = other as _$DashboardSummaryWidgetsInnerValue;
  }

  @override
  void update(
      void Function(DashboardSummaryWidgetsInnerValueBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DashboardSummaryWidgetsInnerValue build() => _build();

  _$DashboardSummaryWidgetsInnerValue _build() {
    final _$result = _$v ??
        _$DashboardSummaryWidgetsInnerValue._(
          oneOf: BuiltValueNullFieldError.checkNotNull(
              oneOf, r'DashboardSummaryWidgetsInnerValue', 'oneOf'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
