// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SubjectPatch extends SubjectPatch {
  @override
  final int version;
  @override
  final String? name;
  @override
  final String? description;
  @override
  final SubjectStatus? status;

  factory _$SubjectPatch([void Function(SubjectPatchBuilder)? updates]) =>
      (SubjectPatchBuilder()..update(updates))._build();

  _$SubjectPatch._(
      {required this.version, this.name, this.description, this.status})
      : super._();
  @override
  SubjectPatch rebuild(void Function(SubjectPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SubjectPatchBuilder toBuilder() => SubjectPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SubjectPatch &&
        version == other.version &&
        name == other.name &&
        description == other.description &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SubjectPatch')
          ..add('version', version)
          ..add('name', name)
          ..add('description', description)
          ..add('status', status))
        .toString();
  }
}

class SubjectPatchBuilder
    implements Builder<SubjectPatch, SubjectPatchBuilder> {
  _$SubjectPatch? _$v;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  SubjectStatus? _status;
  SubjectStatus? get status => _$this._status;
  set status(SubjectStatus? status) => _$this._status = status;

  SubjectPatchBuilder() {
    SubjectPatch._defaults(this);
  }

  SubjectPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
      _name = $v.name;
      _description = $v.description;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SubjectPatch other) {
    _$v = other as _$SubjectPatch;
  }

  @override
  void update(void Function(SubjectPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SubjectPatch build() => _build();

  _$SubjectPatch _build() {
    final _$result = _$v ??
        _$SubjectPatch._(
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'SubjectPatch', 'version'),
          name: name,
          description: description,
          status: status,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
