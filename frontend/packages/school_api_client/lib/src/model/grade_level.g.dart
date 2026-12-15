// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade_level.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GradeLevel extends GradeLevel {
  @override
  final String? id;
  @override
  final String code;
  @override
  final String name;
  @override
  final int displayOrder;

  factory _$GradeLevel([void Function(GradeLevelBuilder)? updates]) =>
      (GradeLevelBuilder()..update(updates))._build();

  _$GradeLevel._(
      {this.id,
      required this.code,
      required this.name,
      required this.displayOrder})
      : super._();
  @override
  GradeLevel rebuild(void Function(GradeLevelBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GradeLevelBuilder toBuilder() => GradeLevelBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GradeLevel &&
        id == other.id &&
        code == other.code &&
        name == other.name &&
        displayOrder == other.displayOrder;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GradeLevel')
          ..add('id', id)
          ..add('code', code)
          ..add('name', name)
          ..add('displayOrder', displayOrder))
        .toString();
  }
}

class GradeLevelBuilder
    implements Builder<GradeLevel, GradeLevelBuilder>, GradeLevelCreateBuilder {
  _$GradeLevel? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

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

  GradeLevelBuilder() {
    GradeLevel._defaults(this);
  }

  GradeLevelBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _code = $v.code;
      _name = $v.name;
      _displayOrder = $v.displayOrder;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant GradeLevel other) {
    _$v = other as _$GradeLevel;
  }

  @override
  void update(void Function(GradeLevelBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GradeLevel build() => _build();

  _$GradeLevel _build() {
    final _$result = _$v ??
        _$GradeLevel._(
          id: id,
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'GradeLevel', 'code'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'GradeLevel', 'name'),
          displayOrder: BuiltValueNullFieldError.checkNotNull(
              displayOrder, r'GradeLevel', 'displayOrder'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
