// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

abstract class SubjectCreateBuilder {
  void replace(SubjectCreate other);
  void update(void Function(SubjectCreateBuilder) updates);
  String? get code;
  set code(String? code);

  String? get name;
  set name(String? name);

  String? get description;
  set description(String? description);
}

class _$$SubjectCreate extends $SubjectCreate {
  @override
  final String code;
  @override
  final String name;
  @override
  final String? description;

  factory _$$SubjectCreate([void Function($SubjectCreateBuilder)? updates]) =>
      ($SubjectCreateBuilder()..update(updates))._build();

  _$$SubjectCreate._({required this.code, required this.name, this.description})
      : super._();
  @override
  $SubjectCreate rebuild(void Function($SubjectCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  $SubjectCreateBuilder toBuilder() => $SubjectCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is $SubjectCreate &&
        code == other.code &&
        name == other.name &&
        description == other.description;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'$SubjectCreate')
          ..add('code', code)
          ..add('name', name)
          ..add('description', description))
        .toString();
  }
}

class $SubjectCreateBuilder
    implements
        Builder<$SubjectCreate, $SubjectCreateBuilder>,
        SubjectCreateBuilder {
  _$$SubjectCreate? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(covariant String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(covariant String? name) => _$this._name = name;

  String? _description;
  String? get description => _$this._description;
  set description(covariant String? description) =>
      _$this._description = description;

  $SubjectCreateBuilder() {
    $SubjectCreate._defaults(this);
  }

  $SubjectCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _description = $v.description;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant $SubjectCreate other) {
    _$v = other as _$$SubjectCreate;
  }

  @override
  void update(void Function($SubjectCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  $SubjectCreate build() => _build();

  _$$SubjectCreate _build() {
    final _$result = _$v ??
        _$$SubjectCreate._(
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'$SubjectCreate', 'code'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'$SubjectCreate', 'name'),
          description: description,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
