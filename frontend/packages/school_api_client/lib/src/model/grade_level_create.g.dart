// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade_level_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class GradeLevelCreateBuilder {
  void replace(GradeLevelCreate other);
  void update(void Function(GradeLevelCreateBuilder) updates);
  String? get code;
  set code(String? code);

  String? get name;
  set name(String? name);

  int? get displayOrder;
  set displayOrder(int? displayOrder);
}

class _$$GradeLevelCreate extends $GradeLevelCreate {
  @override
  final String code;
  @override
  final String name;
  @override
  final int displayOrder;

  factory _$$GradeLevelCreate(
          [void Function($GradeLevelCreateBuilder)? updates]) =>
      ($GradeLevelCreateBuilder()..update(updates))._build();

  _$$GradeLevelCreate._(
      {required this.code, required this.name, required this.displayOrder})
      : super._();
  @override
  $GradeLevelCreate rebuild(void Function($GradeLevelCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $GradeLevelCreateBuilder toBuilder() =>
      $GradeLevelCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $GradeLevelCreate &&
        code == other.code &&
        name == other.name &&
        displayOrder == other.displayOrder;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$GradeLevelCreate')
          ..add('code', code)
          ..add('name', name)
          ..add('displayOrder', displayOrder))
        .toString();
  }
}

class $GradeLevelCreateBuilder
    implements
        Builder<$GradeLevelCreate, $GradeLevelCreateBuilder>,
        GradeLevelCreateBuilder {
  _$$GradeLevelCreate? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(covariant String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(covariant String? name) => _$this._name = name;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(covariant int? displayOrder) =>
      _$this._displayOrder = displayOrder;

  $GradeLevelCreateBuilder() {
    $GradeLevelCreate._defaults(this);
  }

  $GradeLevelCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _displayOrder = $v.displayOrder;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $GradeLevelCreate other) {
    _$v = other as _$$GradeLevelCreate;
  }

  @override
  void update(void Function($GradeLevelCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $GradeLevelCreate build() => _build();

  _$$GradeLevelCreate _build() {
    final _$result = _$v ??
        _$$GradeLevelCreate._(
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'$GradeLevelCreate', 'code'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'$GradeLevelCreate', 'name'),
          displayOrder: BuiltValueNullFieldError.checkNotNull(
              displayOrder, r'$GradeLevelCreate', 'displayOrder'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
