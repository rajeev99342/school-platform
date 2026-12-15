// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Subject extends Subject {
  @override
  final String? id;
  @override
  final bool? isActive;
  @override
  final String code;
  @override
  final String name;
  @override
  final String? description;

  factory _$Subject([void Function(SubjectBuilder)? updates]) =>
      (SubjectBuilder()..update(updates))._build();

  _$Subject._(
      {this.id,
      this.isActive,
      required this.code,
      required this.name,
      this.description})
      : super._();
  @override
  Subject rebuild(void Function(SubjectBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SubjectBuilder toBuilder() => SubjectBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Subject &&
        id == other.id &&
        isActive == other.isActive &&
        code == other.code &&
        name == other.name &&
        description == other.description;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isActive.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Subject')
          ..add('id', id)
          ..add('isActive', isActive)
          ..add('code', code)
          ..add('name', name)
          ..add('description', description))
        .toString();
  }
}

class SubjectBuilder
    implements Builder<Subject, SubjectBuilder>, SubjectCreateBuilder {
  _$Subject? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(covariant String? id) => _$this._id = id;

  bool? _isActive;
  bool? get isActive => _$this._isActive;
  set isActive(covariant bool? isActive) => _$this._isActive = isActive;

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

  SubjectBuilder() {
    Subject._defaults(this);
  }

  SubjectBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _isActive = $v.isActive;
      _code = $v.code;
      _name = $v.name;
      _description = $v.description;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(covariant Subject other) {
    _$v = other as _$Subject;
  }

  @override
  void update(void Function(SubjectBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Subject build() => _build();

  _$Subject _build() {
    final _$result = _$v ??
        _$Subject._(
          id: id,
          isActive: isActive,
          code: BuiltValueNullFieldError.checkNotNull(code, r'Subject', 'code'),
          name: BuiltValueNullFieldError.checkNotNull(name, r'Subject', 'name'),
          description: description,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
