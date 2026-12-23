// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade_level_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GradeLevelPatch extends GradeLevelPatch {
  @override
  final int version;
  @override
  final String? name;
  @override
  final int? displayOrder;
  @override
  final GradeLevelStatus? status;

  factory _$GradeLevelPatch([void Function(GradeLevelPatchBuilder)? updates]) =>
      (GradeLevelPatchBuilder()..update(updates))._build();

  _$GradeLevelPatch._(
      {required this.version, this.name, this.displayOrder, this.status})
      : super._();
  @override
  GradeLevelPatch rebuild(void Function(GradeLevelPatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GradeLevelPatchBuilder toBuilder() => GradeLevelPatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GradeLevelPatch &&
        version == other.version &&
        name == other.name &&
        displayOrder == other.displayOrder &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GradeLevelPatch')
          ..add('version', version)
          ..add('name', name)
          ..add('displayOrder', displayOrder)
          ..add('status', status))
        .toString();
  }
}

class GradeLevelPatchBuilder
    implements Builder<GradeLevelPatch, GradeLevelPatchBuilder> {
  _$GradeLevelPatch? _$v;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(int? displayOrder) => _$this._displayOrder = displayOrder;

  GradeLevelStatus? _status;
  GradeLevelStatus? get status => _$this._status;
  set status(GradeLevelStatus? status) => _$this._status = status;

  GradeLevelPatchBuilder() {
    GradeLevelPatch._defaults(this);
  }

  GradeLevelPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
      _name = $v.name;
      _displayOrder = $v.displayOrder;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GradeLevelPatch other) {
    _$v = other as _$GradeLevelPatch;
  }

  @override
  void update(void Function(GradeLevelPatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GradeLevelPatch build() => _build();

  _$GradeLevelPatch _build() {
    final _$result = _$v ??
        _$GradeLevelPatch._(
          version: BuiltValueNullFieldError.checkNotNull(
              version, r'GradeLevelPatch', 'version'),
          name: name,
          displayOrder: displayOrder,
          status: status,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
