// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Subject extends Subject {
  @override
  final int id;
  @override
  final String code;
  @override
  final String name;
  @override
  final String? description;
  @override
  final SubjectStatus status;
  @override
  final bool isActive;
  @override
  final int version;

  factory _$Subject([void Function(SubjectBuilder)? updates]) =>
      (SubjectBuilder()..update(updates))._build();

  _$Subject._(
      {required this.id,
      required this.code,
      required this.name,
      this.description,
      required this.status,
      required this.isActive,
      required this.version})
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
        code == other.code &&
        name == other.name &&
        description == other.description &&
        status == other.status &&
        isActive == other.isActive &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, isActive.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Subject')
          ..add('id', id)
          ..add('code', code)
          ..add('name', name)
          ..add('description', description)
          ..add('status', status)
          ..add('isActive', isActive)
          ..add('version', version))
        .toString();
  }
}

class SubjectBuilder implements Builder<Subject, SubjectBuilder> {
  _$Subject? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  SubjectStatus? _status;
  SubjectStatus? get status => _$this._status;
  set status(SubjectStatus? status) => _$this._status = status;

  bool? _isActive;
  bool? get isActive => _$this._isActive;
  set isActive(bool? isActive) => _$this._isActive = isActive;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  SubjectBuilder() {
    Subject._defaults(this);
  }

  SubjectBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _code = $v.code;
      _name = $v.name;
      _description = $v.description;
      _status = $v.status;
      _isActive = $v.isActive;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Subject other) {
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
          id: BuiltValueNullFieldError.checkNotNull(id, r'Subject', 'id'),
          code: BuiltValueNullFieldError.checkNotNull(code, r'Subject', 'code'),
          name: BuiltValueNullFieldError.checkNotNull(name, r'Subject', 'name'),
          description: description,
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'Subject', 'status'),
          isActive: BuiltValueNullFieldError.checkNotNull(
              isActive, r'Subject', 'isActive'),
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'Subject', 'version'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
